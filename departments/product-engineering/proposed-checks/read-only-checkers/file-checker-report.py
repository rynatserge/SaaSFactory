"""Files a checker's final report word for word (findings H2 table, H5, M5).

Called by file-checker-report.sh for two hook events (Claude Code hooks docs):
- PostToolUse on SubagentHandback: the report is tool_input.message. This is
  how subagents deliver reports on Claude Code v2.1.271 and later.
- SubagentStop: fallback for a run that ended without a handback; the report
  is last_assistant_message. Skipped if the same agent already handed back.

Only the Reviewer, Auditor and Security are filed (agent_type, set by Claude
Code). The report's opening lines must contain "File as: <path>", where the
path is one of that role's places (PLACES). Anything else is filed in
audits/inbox/ for the Chief of Staff to move. A file is never overwritten.

The filed file has a short header, a line "---", a blank line, then the exact
report bytes. The header records a SHA-256 of those bytes so anyone can check
the report was not changed later:  python file-checker-report.py --verify <file>

It never blocks and never makes the subagent carry on: it always exits 0 and
reports what happened in a systemMessage.
"""
import calendar
import datetime
import hashlib
import json
import os
import re
import sys
import time

ID = r"(?:[A-Z]{1,4}-\d{3,4}|quick)"
SLUG = r"[a-z0-9][a-z0-9-]{0,60}"
DATE = r"\d{4}-\d{2}-\d{2}"
PLACES = {
    "reviewer": [rf"work/{ID}/reviews/review-{SLUG}\.md"],
    "security": [rf"work/{ID}/reviews/security-{SLUG}\.md", rf"decisions/reviews/{DATE}-security-{SLUG}\.md"],
    "auditor": [rf"audits/{DATE}(?:-{SLUG})?\.md"],
}
HEAD_LINES = 10
SEP = "\n---\n\n"


def role_of(agent_type):
    name = str(agent_type or "").split(":")[-1].strip().lower()
    return name if name in PLACES else None


def uk_time(epoch):
    """UK local time. Worked out from the UK rule in UTC (BST runs from 01:00
    UTC on the last Sunday of March to 01:00 UTC on the last Sunday of
    October), because Git Bash and Windows Python have no time-zone data."""
    def last_sunday_0100(y, m):
        d = datetime.date(y, m, 31)
        while d.weekday() != 6:
            d -= datetime.timedelta(days=1)
        return calendar.timegm((y, m, d.day, 1, 0, 0))
    y = time.gmtime(epoch).tm_year
    bst = last_sunday_0100(y, 3) <= epoch < last_sunday_0100(y, 10)
    return time.strftime("%Y-%m-%d %H:%M", time.gmtime(epoch + (3600 if bst else 0))) + (" BST" if bst else " GMT")


def requested_path(report):
    for line in report.splitlines()[:HEAD_LINES]:
        m = re.match(r"^\s*[*_]*File as:?[*_]*\s*`?([^`\s]+)`?\s*$", line)
        if m:
            return m.group(1)
    return None


def allowed(role, path, proj):
    if not path:
        return False
    if not any(re.fullmatch(p, path) for p in PLACES[role]):
        return False
    m = re.match(rf"work/({ID})/", path)
    if m and not os.path.isdir(os.path.join(proj, "work", m.group(1))):
        return False      # never create a new work folder
    return True


def safe(s, n=40):
    return re.sub(r"[^A-Za-z0-9_-]", "-", str(s or ""))[:n] or "none"


def create_new(path, data):
    """Create the file without ever overwriting: -2, -3, ... if taken."""
    base, ext = os.path.splitext(path)
    for k in range(1, 100):
        p = path if k == 1 else f"{base}-{k}{ext}"
        try:
            with open(p, "xb") as f:
                f.write(data)
            return p
        except FileExistsError:
            continue
    raise OSError("too many reports with the same name")


def state_dir():
    return os.environ.get("FILING_STATE_DIR") or os.path.join(os.path.expanduser("~"), ".cache", "saasfactory-filing")


def say(msg):
    sys.stdout.write(json.dumps({"systemMessage": msg}))
    sys.exit(0)


def file_report(d):
    event = d.get("hook_event_name")
    role = role_of(d.get("agent_type"))
    if not role:
        return
    agent_id = safe(d.get("agent_id"))
    st = state_dir()
    marker = os.path.join(st, "handback-" + agent_id)
    if event == "PostToolUse":
        if d.get("tool_name") != "SubagentHandback":
            return
        report = (d.get("tool_input") or {}).get("message")
        source = "SubagentHandback (the report as delivered)"
    elif event == "SubagentStop":
        if os.path.exists(marker):
            return            # already filed from the handback
        report = d.get("last_assistant_message")
        source = "SubagentStop (final message; no handback was made)"
    else:
        return
    if not isinstance(report, str) or not report.strip():
        return

    proj = os.environ.get("CLAUDE_PROJECT_DIR") or d.get("cwd") or ""
    if not proj or not os.path.isdir(proj):
        say(f"Checker report from the {role} could not be filed automatically: project folder not found. "
            f"Chief of Staff: file it by hand from the report text.")

    epoch = int(os.environ.get("SF_NOW_EPOCH") or time.time())
    when = uk_time(epoch)
    want = requested_path(report)
    if allowed(role, want, proj):
        rel, note = want, ""
    else:
        stamp = time.strftime("%Y-%m-%d-%H%M", time.gmtime(epoch))
        agent_name = safe(d.get("agent_type"), 60).lower()
        rel = f"audits/inbox/{stamp}-{agent_name}-{agent_id[:12]}.md"
        why = "no 'File as:' line in the opening lines" if not want else "not an allowed place for this role"
        note = f"- Requested path: `{want or '(none)'}` ({why}). Chief of Staff: move this file to the right place.\n"

    body = report.encode("utf-8")
    header = (
        f"<!-- Filed automatically by the file-checker-report hook. Do not edit: the hash below covers the report. -->\n"
        f"# {role.capitalize()} report (filed automatically)\n\n"
        f"- Agent: {role} (agent type `{d.get('agent_type')}`, agent id `{agent_id}`)\n"
        f"- Session: `{safe(d.get('session_id'), 80)}`\n"
        f"- Filed: {when} (UK)\n"
        f"- Source: {source}\n"
        f"- Report SHA-256: {hashlib.sha256(body).hexdigest()}\n"
        f"{note}"
    ).encode("utf-8")

    target = os.path.join(proj, *rel.split("/"))
    os.makedirs(os.path.dirname(target), exist_ok=True)
    written = create_new(target, header + SEP.encode("utf-8") + body)
    shown = os.path.relpath(written, proj).replace(os.sep, "/")

    if event == "PostToolUse":
        try:
            os.makedirs(st, exist_ok=True)
            open(marker, "w").close()
            cutoff = time.time() - 7 * 86400
            for f in os.listdir(st):
                p = os.path.join(st, f)
                if os.path.getmtime(p) < cutoff:
                    os.remove(p)
        except OSError:
            pass
    say(f"Checker report from the {role} filed word for word at {shown} "
        f"(SHA-256 {hashlib.sha256(body).hexdigest()[:12]}).{' Not the requested place: see the file.' if note else ''}")


def split_filed(path):
    data = open(path, "rb").read()
    head, sep, body = data.partition(SEP.encode("utf-8"))
    if not sep:
        raise ValueError("not a filed report")
    m = re.search(rb"Report SHA-256: ([0-9a-f]{64})", head)
    if not m:
        raise ValueError("no hash in header")
    return m.group(1).decode(), body


def main():
    if len(sys.argv) == 3 and sys.argv[1] in ("--verify", "--body"):
        want, body = split_filed(sys.argv[2])
        if sys.argv[1] == "--body":
            sys.stdout.buffer.write(body)
            return
        got = hashlib.sha256(body).hexdigest()
        print("OK: report matches its recorded hash" if got == want else "CHANGED: report does not match its recorded hash")
        sys.exit(0 if got == want else 1)
    try:
        d = json.loads(sys.stdin.buffer.read().decode("utf-8", "replace"))
        if not isinstance(d, dict):
            return
        file_report(d)
    except SystemExit:
        raise
    except Exception as e:
        say(f"Checker report could not be filed automatically ({type(e).__name__}: {e}). "
            f"Chief of Staff: file it by hand from the report text.")


if __name__ == "__main__":
    main()
