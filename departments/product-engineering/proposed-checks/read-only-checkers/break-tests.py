"""Break each proposed check one way at a time, in a scratch copy, and confirm
the tests catch it. Usage: python -I break-tests.py <this folder> <empty scratch dir OUTSIDE the repo> [G1 F2 ...]
Each break gets its own copy in the scratch dir (deleted and remade on each run). JOBS=6 runs six at once."""
import os, shutil, subprocess, sys

src, scratch = sys.argv[1], sys.argv[2]

M = [
  # (id, file, old, new, test)
  ("G1 git push treated as a read", "checker-readonly.py", '"status", "diff",', '"push", "status", "diff",', "checker-readonly"),
  ("G2 any redirection allowed", "checker-readonly.py", "if not harmless:", "if False:", "checker-readonly"),
  ("G3 $ expansion allowed", "checker-readonly.py", 'raise Bad("shell expansion ($ or backtick)")', 'cur = (cur or "") + c; i += 1', "checker-readonly"),
  ("G4 plugin prefix not stripped", "checker-readonly.py", 'split(":")[-1]', 'split(":")[0]', "checker-readonly"),
  ("G5 wrapper fails open when Python is missing", "checker-readonly.sh", "HELP REQUEST; DevOps fixes the guard.\" >&2\n  exit 2", "HELP REQUEST; DevOps fixes the guard.\" >&2\n  exit 0", "checker-readonly"),
  ("G6 Write treated as a read tool", "checker-readonly.py", 'READ_TOOLS = {"Read",', 'READ_TOOLS = {"Write", "Read",', "checker-readonly"),
  ("G7 Security given a shell", "checker-readonly.py", 'SHELL_CHECKERS = {"reviewer", "auditor"}', 'SHELL_CHECKERS = {"reviewer", "auditor", "security"}', "checker-readonly"),
  ("G8 anyone may approve a PR", "checker-readonly.py", 'if role != "reviewer":', 'if False:', "checker-readonly"),
  ("G9 tsc allowed without --noEmit", "checker-readonly.py", 'if "--noEmit" not in args:', 'if False:', "checker-readonly"),
  ("G10 find -exec allowed", "checker-readonly.py", '"find": ["-exec", ', '"find": [', "checker-readonly"),
  ("G11 checker names matched as substrings", "checker-readonly.py", "return name if name in CHECKERS else None", "return next((c for c in CHECKERS if c in name), None)", "checker-readonly"),
  ("G12 unquoted wildcards allowed", "checker-readonly.py", 'elif c in "*?[":', 'elif False:', "checker-readonly"),
  ("G13 background & allowed", "checker-readonly.py", 'raise Bad("running in the background (&)")', 'toks.append(("op", ";")); i += 1', "checker-readonly"),
  ("G14 bash may run any script", "checker-readonly.py", "or not SCRIPT_PATH.search(args[0])", "", "checker-readonly"),
  ("G15 test-runner write flags ignored", "checker-readonly.py", "    a = flag_in(args, RUNNER_WRITE_FLAGS)\n", "    a = None\n", "checker-readonly"),
  ("G16 git -c <setting> allowed", "checker-readonly.py", '        if w[i] == "-C":', '        if w[i] in ("-C", "-c"):', "checker-readonly"),
  ("G19 secret file names allowed", "checker-readonly.py", "        if SECRET.search(a):", "        if False:", "checker-readonly"),
  ("G17 guard error lets the call through", "checker-readonly.py", 'refuse(role, f"guard error {type(e).__name__}")', 'sys.exit(0)', "checker-readonly"),
  ("G18 any python allowed", "checker-readonly.py", 'if p in ("python", "python3"):', 'if p in ("python", "python3"):\n        return', "checker-readonly"),
  ("F1 overwrites an existing report", "file-checker-report.py", 'with open(p, "xb") as f:', 'with open(p, "wb") as f:', "file-checker-report"),
  ("F2 no path check", "file-checker-report.py", "    if not path:\n        return False\n", "    return bool(path)\n", "file-checker-report"),
  ("F3 text mode (line endings changed on Windows)", "file-checker-report.py", 'with open(p, "xb") as f:\n                f.write(data)', 'with open(p, "x", encoding="utf-8") as f:\n                f.write(data.decode("utf-8"))', "file-checker-report"),
  ("F4 files twice (handback + stop)", "file-checker-report.py", "        if os.path.exists(marker):\n            return", "        if False:\n            return", "file-checker-report"),
  ("F5 'File as:' read anywhere in the report", "file-checker-report.py", "HEAD_LINES = 10", "HEAD_LINES = 10000", "file-checker-report"),
  ("F6 files any agent's report", "file-checker-report.py", "return name if name in PLACES else None", "return name or None", "file-checker-report"),
  ("F7 hash over the wrong bytes", "file-checker-report.py", 'f"- Report SHA-256: {hashlib.sha256(body).hexdigest()}\\n"', 'f"- Report SHA-256: {hashlib.sha256(body + b\' \').hexdigest()}\\n"', "file-checker-report"),
  ("F8 creates new work folders", "file-checker-report.py", "    if m and not os.path.isdir(", "    if False and not os.path.isdir(", "file-checker-report"),
  ("F9 wrapper passes on a failure exit code", "file-checker-report.sh", "  fi\nfi\nexit 0", "  fi\nfi\nexit $rc", "file-checker-report"),
  ("F10 roles share one folder list", "file-checker-report.py", '"reviewer": [rf"work/{ID}/reviews/review-{SLUG}\\.md"],', '"reviewer": [rf"work/{ID}/reviews/review-{SLUG}\\.md", rf"audits/{DATE}(?:-{SLUG})?\\.md"],', "file-checker-report"),
  ("A1 Write added to the Reviewer's tools", "agents/reviewer.md", "tools: Read, Grep, Glob, Bash\n", "tools: Read, Grep, Glob, Bash, Write\n", "checker-agent-files"),
  ("A2 Auditor loses disallowedTools", "agents/auditor.md", "disallowedTools: Write, Edit, NotebookEdit, PowerShell, Monitor, Agent\n", "", "checker-agent-files"),
  ("A3 Security gets memory (adds Write/Edit)", "agents/security.md", "model: inherit\n", "model: inherit\nmemory: project\n", "checker-agent-files"),
  ("A4 guard matcher misses Edit", "settings-snippet.json", '"Bash|PowerShell|Monitor|Write|Edit|MultiEdit|', '"Bash|PowerShell|Monitor|Write|MultiEdit|', "checker-agent-files"),
  ("A5 SubagentStop misses plugin names", "settings-snippet.json", '"^([A-Za-z0-9_.-]+:)?(reviewer|auditor|security)$"', '"reviewer|auditor|security"', "checker-agent-files"),
  ("A6 filing hook not on SubagentHandback", "settings-snippet.json", '"matcher": "SubagentHandback"', '"matcher": "Agent"', "checker-agent-files"),
]

only = set(sys.argv[3:])
from concurrent.futures import ThreadPoolExecutor

def one(m):
    mid, f, old, new, test = m
    d = os.path.join(scratch, mid.split()[0])
    if os.path.exists(d):
        shutil.rmtree(d)
    shutil.copytree(src, d)
    p = os.path.join(d, *f.split("/"))
    s = open(p, encoding="utf-8", newline="").read()
    if s.count(old) != 1:
        return (mid, "MUTATION NOT APPLIED (text not found once)", False)
    open(p, "w", encoding="utf-8", newline="").write(s.replace(old, new))
    env = dict(os.environ, FAIL_FAST="1")
    r = subprocess.run(["bash", os.path.join(d, test + ".test.sh")], capture_output=True, text=True,
                       encoding="utf-8", errors="replace", env=env)
    out = r.stdout.strip().splitlines() or ["?"]
    first = next((l for l in out if l.startswith("FAIL")), "")
    hit = r.returncode != 0
    return (mid, ("CAUGHT  by: " + first[7:120]) if hit else ("MISSED  " + out[-1]), hit)

todo = [m for m in M if not only or m[0].split()[0] in only]
with ThreadPoolExecutor(max_workers=int(os.environ.get("JOBS", "6"))) as ex:
    rows = list(ex.map(one, todo))
for mid, res, _ in rows:
    print(f"{mid} -> {res}")
print(f"caught {sum(r[2] for r in rows)} of {len(rows)}")
