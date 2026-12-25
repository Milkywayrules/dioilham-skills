# Pairing with Verasic skills

dioilham-skills macros compose with [Milkywayrules/verasic-skills](https://github.com/Milkywayrules/verasic-skills). Each macro stays portable; this file is the integration layer.

All dioilham slugs use the **`dio-*`** prefix (parallel to **`verasic-*`**).

Version pins live in [verasic-compat.yaml](../verasic-compat.yaml). Re-check when you bump verasic-skills.

## Version pins (tested against)

Authoritative pins live in [verasic-compat.yaml](../verasic-compat.yaml) only — do not duplicate version numbers in this doc or README.

After `npx skills add Milkywayrules/verasic-skills`, read each installed skill's `VERSION` file and align `verasic-compat.yaml` (pins differ per skill; there is no single bundle tag for the whole matrix).

## Layer model

| Layer | dioilham macro | Verasic skill | Role |
| --- | --- | --- | --- |
| Quick verify | `/dio-dont-trust-your-memory-check-the-docs-first` | — | One external claim, one source check |
| Prompt prep | `/dio-refine-prompt` | — | Refine rough draft into copy-paste agent prompt (light / rich / max) |
| Deep verify | — | `/verasic-deep-research` | Ledger, tiers, confidence, drill-down |
| Perspectives | — | `/verasic-fusion` | Multi-model exploration (readonly) |
| State | `/dio-what-our-current-work-status`, `/dio-one-breath-recap` | — | Checkpoint mid long runs |
| Decisions | `/dio-what-did-we-decide-and-why`, `/dio-i-changed-my-mind` | — | Decision hygiene |
| Open loops | `/dio-what-is-still-open-or-unresolved` | — | TBDs and blockers |
| Actions | `/dio-what-actionable-items-we-have` | — | P0 / P1 / P2 next steps |
| Proceed | `/dio-ok-i-go-with-your-recommendations` | — | Execute prior recs |
| Scope | `/dio-stop-exploring-pick-one`, `/dio-no-new-options` | — | Stop option sprawl |
| Assumptions | `/dio-what-assumptions-are-we-running-on` | — | Explicit priors |
| Defer | `/dio-park-this-for-later-with-enough-context` | — | Park tangents |
| Deltas | `/dio-summarize-only-the-deltas-since-last-checkpoint` | — | Incremental recap |
| Upkeep | `/dio-level-up-everything-we-have` | — | Improve existing assets and extract reusable ones, after approval |
| Review | — | `/verasic-bugbot` | Pre-commit diff review |
| Commits | — | `/verasic-git-commits-convention`, `/verasic-git-commits-audit` | Message convention + audit |

**Boundaries**

- Fusion is not verify-before-cite. Deep research is not multi-model opinion. See verasic-deep-research → `references/fusion-handoff.md` for the official research → fusion handoff (pin in [verasic-compat.yaml](../verasic-compat.yaml)).
- dioilham macros do not mutate the repo, except `/dio-level-up-everything-we-have`, which applies the items you approve. Switch to Agent mode in Cursor, or leave plan mode in Claude Code (or use implementer subagents), after `/dio-ok-i-go-with-your-recommendations` or before you approve items from `/dio-level-up-everything-we-have`.

## Pairing matrix

| After / before | Verasic skill | Why |
| --- | --- | --- |
| Before downstream agent | `/dio-refine-prompt` | Turn a rough goal into a scoped, copy-paste prompt for another chat |
| Before fusion | `/dio-dont-trust-your-memory-check-the-docs-first` | Ground external facts so subagents do not inherit wrong priors |
| Before deep-research | `/dio-dont-trust-your-memory-check-the-docs-first` | Optional scoping check on tool/API claims |
| After deep-research gaps | `/verasic-fusion` + `template: brief-research` | Opinion on unverified gaps — not facts |
| After fusion | `/dio-what-did-we-decide-and-why` | Capture settled vs rejected |
| After fusion or research | `/dio-what-actionable-items-we-have` | Turn deliverable into prioritized actions |
| After fusion recommendation | `/dio-ok-i-go-with-your-recommendations` | Proceed without re-pitch |
| Too many options | `/dio-stop-exploring-pick-one` | Force one pick |
| After `/dio-level-up-everything-we-have` changes code | `/verasic-bugbot` | Review the applied changes before commit |
| Before commit | `/verasic-bugbot` then `/verasic-git-commits-audit` | Review then commit hygiene |

## Copy-paste recipes

### External tooling → perspectives

```text
/dio-dont-trust-your-memory-check-the-docs-first

/verasic-fusion
mode: fusion
models: composer-2.5-fast, gemini-3-flash
<question — external claims must stay verified or labeled unverified>
```

### Research → gaps → perspectives

```text
/verasic-deep-research
question: …
depth: standard-research
output: …
source-boundary: public-standard
languages: en

# if ## unverified or ## gaps remain — see verasic-deep-research fusion-handoff.md

/verasic-fusion
mode: fusion
models: composer-2.5-fast, gemini-3-flash
template: brief-research
<gaps from research deliverable — opinion only, not verified fact>
```

### Full decision hygiene tail

```text
/dio-what-did-we-decide-and-why
/dio-what-is-still-open-or-unresolved
/dio-what-actionable-items-we-have
```

### Implementation tail

```text
/verasic-bugbot
/verasic-git-commits-audit
```

### Long thread checkpoint

```text
/dio-one-breath-recap
# or
/dio-what-our-current-work-status
```

## Claude Code

Both repos also ship as Claude Code plugins, and every slash name above works there. Two differences:

- **Fusion models** — Claude Code can only spawn Claude models, so replace the `models:` line in the recipes with Claude names, for example `models: opus, sonnet`.
- **One slash per message** — the recipes list several slashes in order. Send each one as its own message.

## Suggested chains

Optional order when several layers apply:

```text
dio docs-check → dio refine-prompt → verasic deep-research → verasic fusion → dio decide → dio actionable → dio proceed
```

Each step is optional. Skip layers that do not apply.

## Maintenance

1. After `npx skills update` or a verasic-skills release, read each skill's `VERSION` file.
2. Update [verasic-compat.yaml](../verasic-compat.yaml) in the same commit (single source of truth for pins).
3. Re-read pairing recipes only if release notes mention fusion or research protocol changes.
