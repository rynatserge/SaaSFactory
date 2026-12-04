#!/usr/bin/env bash
# PreToolUse hook: keeps the checker agents (Reviewer, Auditor, Security)
# read-only. The decision is made by checker-readonly.py, keyed on the
# agent_type field that Claude Code itself puts in the hook input (an agent
# cannot set it). Exit code 2 blocks the call; exit 0 lets the normal
# permission rules decide. Other agents and the main session are untouched.
#
# Fails closed for checkers: if Python is missing or crashes, a checker's call
# is refused. Fails open for everyone else, so a broken guard never stops work.

input="$(cat)"

# Fast path: the main session's calls carry no agent_type at all.
case "$input" in *agent_type*) ;; *) exit 0 ;; esac

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# The Python part prints its refusal reason on stdout; it goes back to Claude on stderr.
err="$(printf '%s' "$input" | "${SF_PYTHON:-python}" -I "$here/checker-readonly.py" 2>/dev/null)"
rc=$?
case $rc in
  0) exit 0 ;;
  2) printf '%s\n' "$err" >&2; exit 2 ;;
esac

# Python missing, crashed, or the input was not valid JSON (rc 3).
re='"agent_type"[[:space:]]*:[[:space:]]*"([A-Za-z0-9_.-]+:)?([Rr]eviewer|[Aa]uditor|[Ss]ecurity)"'
if [[ $input =~ $re ]]; then
  echo "Blocked: the SaaSFactory read-only guard for checkers could not run (code $rc), so this call is refused to stay safe. Checkers are read-only. Tell the Chief of Staff in a HELP REQUEST; DevOps fixes the guard." >&2
  exit 2
fi
exit 0
