#!/usr/bin/env bash
# PreToolUse hook: blocks any tool call that mentions secret files.
# Reads the tool call as JSON on stdin. Exit code 2 blocks the call and
# sends the message on stderr back to Claude.

input="$(cat)"

if printf '%s' "$input" | grep -Eiq '(^|[^A-Za-z0-9_])\.env([^A-Za-z0-9_]|\.|$)|\.pem([^A-Za-z0-9_]|$)|\.key([^A-Za-z0-9_]|$)|\.p12([^A-Za-z0-9_]|$)|id_rsa|id_ed25519|\.npmrc|credentials[^"]*\.json'; then
  echo "Blocked by SaaSFactory constitution, standard 7: secret files must never be read, printed or copied by agents. Use the secret store instead." >&2
  exit 2
fi

exit 0
