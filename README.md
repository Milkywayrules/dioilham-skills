# dioilham-skills

Personal slash skills for Cursor and Claude Code — conversation shortcuts with enforced response shapes. All skills use the `dio-*` prefix (parallel to `verasic-*`).

[![skills.sh](https://skills.sh/b/Milkywayrules/dioilham-skills)](https://skills.sh/Milkywayrules/dioilham-skills)

## Skills

| Slash | Purpose |
| --- | --- |
| `/dio-ok-i-go-with-your-recommendations` | Proceed with prior recommendations — no re-pitch, but a pause before unnamed irreversible steps |
| `/dio-what-actionable-items-we-have` | Open items grouped by P0 / P1 / P2 |
| `/dio-what-our-current-work-status` | Snapshot: in progress / blocked / done / next |
| `/dio-what-did-we-decide-and-why` | Decisions, rejected options, rationale |
| `/dio-what-is-still-open-or-unresolved` | Open questions, blockers, deferrals |
| `/dio-stop-exploring-pick-one` | Force one pick when options keep looping |
| `/dio-what-assumptions-are-we-running-on` | Assumption inventory with confidence |
| `/dio-handoff` | Save the work, or one side topic, to a file for a fresh chat |
| `/dio-resume` | Continue from that file, after checking what changed since |
| `/dio-i-changed-my-mind` | Supersede a prior decision cleanly |
| `/dio-summarize-only-the-deltas-since-last-checkpoint` | Incremental recap since last checkpoint |
| `/dio-one-breath-recap` | Four-line ultra-short recap |
| `/dio-no-new-options` | Freeze scope — refine current plan only |
| `/dio-dont-trust-your-memory-check-the-docs-first` | Verify external facts from official sources |
| `/dio-prove-it` | Prove the last "done" claim with evidence gathered now |
| `/dio-refine-prompt` | Refine a rough prompt for a downstream coding agent (light / rich / max) |

Type `/dio-` in the slash picker to browse all macros. In Claude Code the full name is `/dioilham-skills:dio-…`; the short `/dio-…` form works too, unless another command already uses that name.

### Example — refine then run elsewhere

```text
/dio-refine-prompt rich
build a CLI that validates yaml character specs and prints fusion lineage — should work offline, python3 only, exit codes for CI

<agent asks numbered clarifiers if needed, then ## would add for approval>

<copy the final fenced prompt into a new agent chat>
```

### Example — stop today, continue in a fresh chat

```text
/dio-handoff

<new chat, same project>
/dio-resume
```

The note goes to `.dio/handoffs/` in your project, which git ignores. Claude Code's own `/resume` reopens the old chat with its whole history; this starts clean and brings only what matters. `/dio-handoff <side topic>` replaces the former `/dio-park-this-for-later-with-enough-context`.

## Pairing with Verasic skills

Macros here compose with [Milkywayrules/verasic-skills](https://github.com/Milkywayrules/verasic-skills) (fusion, deep-research, bugbot, git-commits, etc.).

- Full matrix and copy-paste recipes: [references/pairing-with-verasic-skills.md](references/pairing-with-verasic-skills.md)
- Version pins: [verasic-compat.yaml](verasic-compat.yaml) only — do not duplicate pin numbers elsewhere

Example chain:

```text
/dio-dont-trust-your-memory-check-the-docs-first
/verasic-fusion
mode: fusion
models: composer-2.5-fast, gemini-3-flash
<question>
/dio-what-actionable-items-we-have
```

## Install

Canonical source of truth for dio macros is committed **`skills/`** only. Pick the path that matches your role:

| Role | How | Notes |
| --- | --- | --- |
| **Consumer** — Claude Code plugin | `/plugin install dioilham-skills --marketplace Milkywayrules/dioilham-skills` | See [Claude Code](#claude-code). |
| **Consumer** — use macros in your project | `npx skills add Milkywayrules/dioilham-skills` | Project-local install (default). Public GitHub repo + `skills/` layout — discoverable by the skills CLI with no separate publish step. |
| **Consumer** — global install | `npx skills add Milkywayrules/dioilham-skills -g` | **verified** — `-g` / `--global` installs to user-level agent dirs ([vercel-labs/skills](https://github.com/vercel-labs/skills)). |
| **Local dev** — edit dio macros with live symlinks | `./install.sh` | Symlinks each `skills/dio-*` into `$CURSOR_SKILLS_DIR` (default `~/.cursor/skills`). Override: `CURSOR_SKILLS_DIR=~/.cursor/skills ./install.sh`. Undo: `./install.sh --uninstall`. |
| **Contributor** — hooks, governance, commit-msg | See [CONTRIBUTING.md](CONTRIBUTING.md) | Install Verasic harness + `bun install && bunx lefthook install`. Do **not** run `npx skills add Milkywayrules/dioilham-skills` inside this source repo. |

```bash
# Consumer (project)
npx skills add Milkywayrules/dioilham-skills

# Consumer (global)
npx skills add Milkywayrules/dioilham-skills -g

# Local symlink dev (this repo only)
git clone git@github.com:Milkywayrules/dioilham-skills.git
cd dioilham-skills
./install.sh
```

### Claude Code

Run this inside Claude Code 2.1.275 or later:

```text
/plugin install dioilham-skills --marketplace Milkywayrules/dioilham-skills
```

From your shell, or on an older version:

```bash
claude plugin marketplace add Milkywayrules/dioilham-skills
claude plugin install dioilham-skills@dioilham
```

To update, run `claude plugin update dioilham-skills@dioilham`. The plugin manifest sets no `version` on purpose: every commit on `main` counts as a new version, the same floating behavior as `npx skills add`.

Install either the plugin or the `npx skills` copy for Claude Code, not both, or every macro shows up twice.

To try local edits without installing, start Claude Code with `claude --plugin-dir /path/to/dioilham-skills` and run `/reload-plugins` after each change.

## Layout

```text
.claude-plugin/                  # Claude Code plugin + marketplace manifests
skills/                          # dio-* macros (committed)
├── dio-ok-i-go-with-your-recommendations/SKILL.md
├── dio-what-actionable-items-we-have/SKILL.md
├── dio-what-our-current-work-status/SKILL.md
├── dio-what-did-we-decide-and-why/SKILL.md
├── dio-what-is-still-open-or-unresolved/SKILL.md
├── dio-stop-exploring-pick-one/SKILL.md
├── dio-what-assumptions-are-we-running-on/SKILL.md
├── dio-handoff/SKILL.md
├── dio-resume/SKILL.md
├── dio-i-changed-my-mind/SKILL.md
├── dio-summarize-only-the-deltas-since-last-checkpoint/SKILL.md
├── dio-one-breath-recap/SKILL.md
├── dio-no-new-options/SKILL.md
├── dio-dont-trust-your-memory-check-the-docs-first/SKILL.md
├── dio-prove-it/SKILL.md
└── dio-refine-prompt/SKILL.md
.cursor/                         # Cursor harness (gitignored; from verasic-init)
.agents/skills/                  # Verasic skills (gitignored; from npx skills add)
references/
└── pairing-with-verasic-skills.md
verasic-compat.yaml
install.sh
```
