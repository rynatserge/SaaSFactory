# Help requests: how agents get help from each other (v1.1)

Agents can't call each other directly; only the main session (Chief of Staff) can hand out work. So an agent that needs another role asks through the Chief of Staff, who routes it and brings the answer back.

## When to ask

- You need a fact, decision or check that belongs to another role (e.g. the Builder needs the Architect to clarify the data model; QA finds an untestable criterion for the Product Manager).
- You are blocked, or about to guess at something another role owns.
- Never ask another role to approve your own work as a favour; that is still maker and checker.

## How to ask

End your reply with a block in exactly this form, then stop and wait:

```
HELP REQUEST
To: <role, e.g. architect>
Question: <one or two sentences>
Why: <what you're doing and why you can't decide it yourself>
Blocking: yes | no
Context: <files or story to read>
```

If `Blocking: no`, carry on with the parts you can do and note the open request in your story log.

## What the Chief of Staff does

1. Logs the request in the story (or `log.md`) with the time.
2. Sends it to the named role with the context.
3. Takes the answer back to the asking agent, continuing that same agent where possible, so it keeps its context.
4. If the answer needs a CEO decision, uses the decision format.
5. If two roles disagree, the charter decides who rules (e.g. the spec decides, the Tech Lead rules on tests).

## Limits

- Three rounds of back and forth on one question at most; then the Chief of Staff escalates to the Tech Lead, or to the CEO if it's a CEO decision.
- Every help request and its answer stays in the story log, so the Auditor can see how the team really works.
- Repeated requests on the same topic are a signal: the Chief of Staff adds them to the improvement log (`improvement-loop.md`).
