---
name: dio-prove-it
description: Prove the last "done" or "fixed" claim with evidence gathered now, not from memory.
argument-hint: "[claim to prove]"
disable-model-invocation: true
---

Take the claim the user gives with the command, else your most recent claim that something is done, fixed or working. Try to prove it wrong before you call it proven.

1. Split the claim into parts that can be checked.
2. Check each part **now**: run it, call it, or read the current file. Earlier output, memory, and "the tests passed before" do not count.
3. Check the thing itself, not a stand-in. A green build does not prove a feature works; a written file does not prove it is loaded.
4. For a fix, repeat the steps that showed the bug. If you can do it safely, show that the check fails without the fix, using a temporary copy.
5. Try one input or state the claim would rather not meet: empty, second run, wrong user, missing file.

Reply with **only**:

## claim
<one line>

## evidence
- part — command or file — what it showed (the deciding line, quoted)

## not proven
- part — why not, and what would prove it

## verdict
proven | partly proven | wrong — one line

Rules:
- "proven" needs evidence for every part. Anything unchecked means "partly proven" at best.
- If the claim is wrong, say so first. Do not fix it here; offer the fix in one line.
- Leave the project, its data and remote systems unchanged. If a check needs a push, a deploy, a message or a write to real data, list it under "not proven" instead.
- Omit "not proven" when empty.
