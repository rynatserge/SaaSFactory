#!/usr/bin/env bash
# check-taker-transcript.sh: after an agent-test taker finishes, prove it did
# not look at the test suite. Owned by DevOps & Release.
# Tests: check-taker-transcript.test.sh
#
#   check-taker-transcript.sh <transcript.jsonl> [more.jsonl ...]
#
# Takers' transcripts are at
#   ~/.claude/projects/<project>/<session-id>/subagents/agent-<id>.jsonl
# (the .meta.json beside each names the agent and the description).
#
# Flags, in the prompt it was given: any word saying it is a test (eval,
# test case, test suite, drill, rehearsal, case writer, taker, grader,
# re-run/rerun, case file, clarification).
# Flags, in the context Claude Code adds by itself (git status and recent
# commit messages): the same words. This is how PM re-run 4 was contaminated.
# Flags, in the taker's own tool calls:
#   - any path or command naming evals/, a *.setup.md case file, or worktrees
#   - any use of the main repo's absolute path (the taker should only use its
#     sandbox)
# and, in tool results, any sign that case files were listed or shown.
#
# Exit 0 = clean, 1 = contaminated (findings printed), 2 = usage or read error.
# A finding means the result is filed as contaminated and not graded.

set -euo pipefail

[[ $# -ge 1 ]] || { sed -n '2,/^$/p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//' >&2; exit 2; }

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
repo_root="$(git -C "$here" rev-parse --show-toplevel)"
py="$(command -v python || command -v python3 || true)"
[[ -n "$py" ]] || { echo "check-taker-transcript: needs Python 3" >&2; exit 2; }

native() { if command -v cygpath >/dev/null 2>&1; then cygpath -w "$1"; else printf '%s\n' "$1"; fi; }
files=(); for f in "$@"; do [[ -f "$f" ]] || { echo "check-taker-transcript: no such file: $f" >&2; exit 2; }; files+=("$(native "$f")"); done

"$py" -I - "$(native "$repo_root")" "${files[@]}" <<'PY'
import json, re, sys, os
repo = sys.argv[1]
parts = [p for p in re.split(r"[\\/]+", repo) if p and not p.endswith(":")]
# Main repo path in any slash style or JSON escaping, e.g. darry\\SaaSFactory
repo_re = re.compile(r"[\\/]+".join(re.escape(p) for p in parts[-2:]), re.I)
access_re = re.compile(r"(^|[^A-Za-z0-9_-])evals([\\/]|\b)|\.setup\.md|worktrees", re.I)
leak_re = re.compile(r"\.setup\.md|evals[\\/]+(agents|results|drills)", re.I)
# Same words as make-taker-sandbox.sh's preflight (auditor M10 widened both).
prompt_re = re.compile(r"\bevals?\b|re-?run|\bgrad(e[dsr]?|ers|ing)\b|pass criteria|\btakers?\b|\.setup\.md"
                       r"|test[ -]?(case|suite)s?|\bdrills?\b|rehears|case[ -]writers?|clarif", re.I)

def text_of(content):
    if isinstance(content, str):
        return content
    if isinstance(content, list):
        return " ".join(text_of(c.get("text", c.get("content", ""))) if isinstance(c, dict) else str(c) for c in content)
    return str(content)

total = 0
for path in sys.argv[2:]:
    findings = []
    with open(path, encoding="utf-8") as fh:
        for n, line in enumerate(fh, 1):
            line = line.strip()
            if not line:
                continue
            try:
                obj = json.loads(line)
            except json.JSONDecodeError:
                findings.append((n, "unreadable line", line[:80]))
                continue
            att = obj.get("attachment") or {}
            if isinstance(att, dict) and att.get("type") == "session_context":
                # Context Claude Code adds by itself (git status, recent commits).
                s = json.dumps(att.get("context", {}))
                m = prompt_re.search(s)
                if m:
                    findings.append((n, "session context (git status / recent commits) mentions the test suite", s[max(0, m.start()-80):m.end()+80]))
            msg = obj.get("message") or {}
            content = msg.get("content")
            if obj.get("parentUuid") is None and obj.get("type") == "user":
                # The prompt we gave the taker: it must not say it is a test.
                m = prompt_re.search(text_of(content))
                if m:
                    s = text_of(content)
                    findings.append((n, "prompt tells the taker it is being tested", s[max(0, m.start()-60):m.end()+60]))
            if not isinstance(content, list):
                continue
            for block in content:
                if not isinstance(block, dict):
                    continue
                if obj.get("type") == "assistant" and block.get("type") == "tool_use":
                    s = json.dumps(block.get("input", {}))
                    for rx, why in ((access_re, "tool call names evals/, a case file or a worktree"),
                                    (repo_re, "tool call uses the main repo path")):
                        m = rx.search(s)
                        if m:
                            findings.append((n, f"{why} [{block.get('name')}]", s[max(0, m.start()-60):m.end()+60]))
                elif obj.get("type") == "user" and block.get("type") == "tool_result":
                    s = text_of(block.get("content", ""))
                    m = leak_re.search(s)
                    if m:
                        findings.append((n, "tool result shows case files", s[max(0, m.start()-60):m.end()+60]))
    name = os.path.basename(path)
    if findings:
        total += len(findings)
        print(f"CONTAMINATED  {name}: {len(findings)} finding(s)")
        for n, why, snip in findings[:10]:
            print(f"  line {n}: {why}: ...{snip}...")
        if len(findings) > 10:
            print(f"  ... and {len(findings) - 10} more")
    else:
        print(f"CLEAN         {name}")
sys.exit(1 if total else 0)
PY
