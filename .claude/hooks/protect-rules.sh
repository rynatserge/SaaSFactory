#!/usr/bin/env bash
# PreToolUse hook: blocks shell commands that would change the constitution
# (CLAUDE.md) or the safety settings (.claude/) behind the Edit/Write
# approval prompt. Reading them is fine. Exit code 2 blocks the call.

input="$(cat)"

if printf '%s' "$input" | grep -Eq 'CLAUDE\.md|\.claude/'; then
  if printf '%s' "$input" | grep -Eq '(>|sed -i|perl -i|\btee\b|\bmv\b|\bcp\b|\brm\b|\btruncate\b|Set-Content|Add-Content|Out-File|Remove-Item|Move-Item|Copy-Item|open\([^)]*["'\'']w)'; then
    echo "Blocked by SaaSFactory constitution: the constitution and .claude/ settings may only be changed with the Edit or Write tools, so the change is shown for approval." >&2
    exit 2
  fi
fi

exit 0
