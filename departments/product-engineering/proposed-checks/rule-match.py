"""Test helper: a model of how Claude Code matches Bash deny rules, written
from https://code.claude.com/docs/en/permissions (Wildcard patterns, Compound
commands). It is a model, not Claude Code itself: the real check is to apply
the rules and try the commands in a live session (see settings-change.md).

Rules modelled:
- `*` matches any text, including spaces; no `*` means an exact match.
- `:*` at the end is the same as ` *`.
- A trailing ` *` that is the rule's only wildcard also matches the bare command.
- A deny rule applies if any part of a compound command matches
  (split on && || ; | & and newlines).
Usage: python rule-match.py <rules.json> <command>   prints DENY or ALLOW
"""
import json, re, sys

def rule_regex(rule):
    body = rule[len("Bash("):-1]
    if body.endswith(":*"):
        body = body[:-2] + " *"
    parts = [re.escape(p) for p in body.split("*")]
    rx = ".*".join(parts)
    if body.endswith(" *") and body.count("*") == 1:
        rx = re.escape(body[:-2]) + "(?: .*)?"
    return re.compile(rx, re.S)

def main():
    rules = json.load(open(sys.argv[1], encoding="utf-8"))["permissions"]["deny"]
    cmd = sys.argv[2]
    subs = [s.strip() for s in re.split(r"&&|\|\||;|\|&|\||&|\n", cmd) if s.strip()]
    regs = [rule_regex(r) for r in rules if r.startswith("Bash(")]
    hit = any(r.fullmatch(s) for r in regs for s in subs)
    print("DENY" if hit else "ALLOW")

main()
