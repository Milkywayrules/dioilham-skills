# dioilham-skills

Personal Cursor slash skills — conversation shortcuts with enforced response shapes.

[![skills.sh](https://skills.sh/b/Milkywayrules/dioilham-skills)](https://skills.sh/Milkywayrules/dioilham-skills)

## Skills

| Slash | Purpose |
| --- | --- |
| `/ok-i-go-with-your-recommendations` | Proceed with prior recommendations — no re-pitch |
| `/what-actionable-items-we-have` | Open items grouped by P0 / P1 / P2 |
| `/what-our-current-work-status` | Snapshot: in progress / blocked / done / next |
| `/what-did-we-decide-and-why` | Decisions, rejected options, rationale |
| `/what-is-still-open-or-unresolved` | Open questions, blockers, deferrals |
| `/stop-exploring-pick-one` | Force one pick when options keep looping |
| `/what-assumptions-are-we-running-on` | Assumption inventory with confidence |
| `/park-this-for-later-with-enough-context` | Park a tangent with resume context |
| `/i-changed-my-mind` | Supersede a prior decision cleanly |
| `/summarize-only-the-deltas-since-last-checkpoint` | Incremental recap since last checkpoint |
| `/one-breath-recap` | Four-line ultra-short recap |
| `/no-new-options` | Freeze scope — refine current plan only |
| `/dont-trust-your-memory-check-the-docs-first` | Verify external facts from official sources |

## Pairing with Verasic skills

Macros here compose with [Milkywayrules/verasic-skills](https://github.com/Milkywayrules/verasic-skills) (fusion, deep-research, bugbot, git-commits, etc.).

- Full matrix and copy-paste recipes: [references/pairing-with-verasic-skills.md](references/pairing-with-verasic-skills.md)
- Version pins: [verasic-compat.yaml](verasic-compat.yaml) (currently **0.1.3** per skill)

Example chain:

```text
/dont-trust-your-memory-check-the-docs-first
/verasic-fusion composer grok, fusion, …
/what-actionable-items-we-have
```

## Install

### Symlink (local dev — edits live immediately)

```bash
git clone git@github.com:Milkywayrules/dioilham-skills.git
cd dioilham-skills
./install.sh
```

Override destination: `CURSOR_SKILLS_DIR=~/.cursor/skills ./install.sh`

### skills.sh / CLI

```bash
npx skills add Milkywayrules/dioilham-skills
npx skills add Milkywayrules/dioilham-skills -g   # global
```

Public GitHub repo + `skills/` layout — discoverable by `npx skills add` with no separate publish step.

## Layout

```text
skills/
├── ok-i-go-with-your-recommendations/SKILL.md
├── what-actionable-items-we-have/SKILL.md
├── what-our-current-work-status/SKILL.md
├── what-did-we-decide-and-why/SKILL.md
├── what-is-still-open-or-unresolved/SKILL.md
├── stop-exploring-pick-one/SKILL.md
├── what-assumptions-are-we-running-on/SKILL.md
├── park-this-for-later-with-enough-context/SKILL.md
├── i-changed-my-mind/SKILL.md
├── summarize-only-the-deltas-since-last-checkpoint/SKILL.md
├── one-breath-recap/SKILL.md
├── no-new-options/SKILL.md
└── dont-trust-your-memory-check-the-docs-first/SKILL.md
references/
└── pairing-with-verasic-skills.md
verasic-compat.yaml
install.sh
```
