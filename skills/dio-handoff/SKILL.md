---
name: dio-handoff
description: Save the state of this work to a file so a fresh chat can continue it with /dio-resume.
argument-hint: "[topic]"
disable-model-invocation: true
---

Write a handoff note for a reader who has never seen this chat. With a topic, cover only that topic and leave the main thread as it is. Without one, cover the current work.

1. **Check, do not remember.** In a git repo, run `git status -sb` and `git log --oneline -5`. Mark every claim you did not check now as "as reported".
2. **Write the file** in the project root (or the current folder outside git): `.dio/handoffs/<YYYY-MM-DD-HHMM>-<short-topic>.md`, with the local time. Never overwrite an older note.
3. **Keep it out of git.** If `.dio/.gitignore` does not exist, create it with the single line `*`. If the user asks to commit or share the note, do that instead.
4. **Read it once as a stranger.** Replace every "this", "the fix" or "as discussed" that only this chat explains.

The file, omitting empty sections:

```markdown
# <topic>
saved: <date and time> · branch: <name> · last commit: <hash and subject> · uncommitted: <files or none>

## goal
<what the user wants, and how we know it is finished>

## state
- <part> — done | in progress | not started — <proof, or "as reported">

## decisions
- <decision> — <why> — <what was rejected>

## tried and failed
- <attempt> — <why it failed>

## user preferences
- <how the user wants this work done, where it matters for the rest>

## waiting on
- <who or what> — <for what>

## next
1. <first step, concrete enough to start: file, command or question>

## read first
- <path or link> — <why>
```

Then reply with **only**:

## saved
<path>

## next chat
`/dio-resume <short-topic>`

Rules:
- One line per bullet, at most about 60 lines in total. Point to files instead of copying them.
- Never write passwords, tokens, keys or personal data. Name where they live instead.
- Separate what the user decided from what you suggested.
- If this machine is temporary, such as a cloud session, or the file cannot be written, say so and also print the full note in one fenced block to paste into the next chat.
- Change nothing else: no commits, no cleanup, no further work.
