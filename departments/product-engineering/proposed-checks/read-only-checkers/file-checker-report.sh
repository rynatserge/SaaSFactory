#!/usr/bin/env bash
# PostToolUse (SubagentHandback) and SubagentStop hook: files the Reviewer's,
# Auditor's and Security's reports word for word, so the Chief of Staff no
# longer copies them by hand. Logic in file-checker-report.py.
# Never blocks: always exits 0, even if filing fails (it then says so).

input="$(cat)"
case "$input" in *agent_type*) ;; *) exit 0 ;; esac

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
out="$(printf '%s' "$input" | "${SF_PYTHON:-python}" -I "$here/file-checker-report.py" 2>/dev/null)"
rc=$?
if [ $rc -eq 0 ]; then
  printf '%s' "$out"
else
  re='"agent_type"[[:space:]]*:[[:space:]]*"([A-Za-z0-9_.-]+:)?([Rr]eviewer|[Aa]uditor|[Ss]ecurity)"'
  if [[ $input =~ $re ]]; then
    printf '%s' '{"systemMessage":"Checker report could not be filed automatically (the filing hook failed to run). Chief of Staff: file it by hand from the report text, and tell DevOps."}'
  fi
fi
exit 0
