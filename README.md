# dioilham-skills

Personal Cursor slash skills — conversation shortcuts with enforced response shapes. All skills use the `dio-*` prefix (parallel to `verasic-*`).

[![skills.sh](https://skills.sh/b/Milkywayrules/dioilham-skills)](https://skills.sh/Milkywayrules/dioilham-skills)

## Skills

| Slash | Purpose |
| --- | --- |
| `/dio-ok-i-go-with-your-recommendations` | Proceed with prior recommendations — no re-pitch |
| `/dio-what-actionable-items-we-have` | Open items grouped by P0 / P1 / P2 |
| `/dio-what-our-current-work-status` | Snapshot: in progress / blocked / done / next |
| `/dio-what-did-we-decide-and-why` | Decisions, rejected options, rationale |
| `/dio-what-is-still-open-or-unresolved` | Open questions, blockers, deferrals |
| `/dio-stop-exploring-pick-one` | Force one pick when options keep looping |
| `/dio-what-assumptions-are-we-running-on` | Assumption inventory with confidence |
| `/dio-park-this-for-later-with-enough-context` | Park a tangent with resume context |
| `/dio-i-changed-my-mind` | Supersede a prior decision cleanly |
| `/dio-summarize-only-the-deltas-since-last-checkpoint` | Incremental recap since last checkpoint |
| `/dio-one-breath-recap` | Four-line ultra-short recap |
| `/dio-no-new-options` | Freeze scope — refine current plan only |
| `/dio-dont-trust-your-memory-check-the-docs-first` | Verify external facts from official sources |
| `/dio-refine-prompt` | Refine a rough prompt for a downstream Cursor agent (light / rich / max) |

Type `/dio-` in the slash picker to browse all macros.

### Example — refine then run elsewhere

```text
/dio-refine-prompt rich
build a CLI that validates yaml character specs and prints fusion lineage — should work offline, python3 only, exit codes for CI

<agent asks numbered clarifiers if needed, then ## would add for approval>

<copy the final fenced prompt into a new agent chat>
```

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
| **Consumer** — use macros in your project | `npx skills add Milkywayrules/dioilham-skills` | Project-local install (default). Public GitHub repo + `skills/` layout — discoverable by the skills CLI with no separate publish step. |
| **Consumer** — global install | `npx skills add Milkywayrules/dioilham-skills -g` | **verified** — `-g` / `--global` installs to user-level agent dirs ([vercel-labs/skills](https://github.com/vercel-labs/skills)). |
| **Local dev** — edit dio macros with live symlinks | `./install.sh` | Symlinks each `skills/dio-*` into `$CURSOR_SKILLS_DIR` (default `~/.cursor/skills`). Override: `CURSOR_SKILLS_DIR=~/.cursor/skills ./install.sh`. |
| **Contributor** — hooks, governance, commit-msg | See [CONTRIBUTING.md](CONTRIBUTING.md) | Verasic skills + `init.sh --yes --profile cursor-hybrid`, then `bun install && bunx lefthook install`. Do **not** run `npx skills add Milkywayrules/dioilham-skills` inside this source repo. |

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

## Layout

```text
skills/                          # dio-* macros (committed)
├── dio-ok-i-go-with-your-recommendations/SKILL.md
├── dio-what-actionable-items-we-have/SKILL.md
├── dio-what-our-current-work-status/SKILL.md
├── dio-what-did-we-decide-and-why/SKILL.md
├── dio-what-is-still-open-or-unresolved/SKILL.md
├── dio-stop-exploring-pick-one/SKILL.md
├── dio-what-assumptions-are-we-running-on/SKILL.md
├── dio-park-this-for-later-with-enough-context/SKILL.md
├── dio-i-changed-my-mind/SKILL.md
├── dio-summarize-only-the-deltas-since-last-checkpoint/SKILL.md
├── dio-one-breath-recap/SKILL.md
├── dio-no-new-options/SKILL.md
├── dio-dont-trust-your-memory-check-the-docs-first/SKILL.md
└── dio-refine-prompt/SKILL.md
.cursor/                         # Cursor harness (gitignored; from verasic-init)
.agents/skills/                  # Verasic skills install here (gitignored)
references/
└── pairing-with-verasic-skills.md
verasic-compat.yaml
install.sh
```
