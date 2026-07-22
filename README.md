# dioilham-skills

Personal Cursor slash skills — conversation shortcuts with enforced response shapes.

[![skills.sh](https://skills.sh/b/Milkywayrules/dioilham-skills)](https://skills.sh/Milkywayrules/dioilham-skills)

## Skills

| Slash | Purpose |
| --- | --- |
| `/ok-i-go-with-your-recommendations` | Proceed with prior recommendations — no re-pitch |
| `/what-actionable-items-we-have` | Open items grouped by P0 / P1 / P2 |
| `/what-our-current-work-status` | Snapshot: in progress / blocked / done / next |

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

## Layout

```text
skills/
├── ok-i-go-with-your-recommendations/SKILL.md
├── what-actionable-items-we-have/SKILL.md
└── what-our-current-work-status/SKILL.md
```

Public GitHub repo + `skills/` layout — discoverable by `npx skills add` with no separate publish step.
