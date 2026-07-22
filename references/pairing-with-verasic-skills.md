# Pairing with Verasic skills

dioilham-skills macros compose with [Milkywayrules/verasic-skills](https://github.com/Milkywayrules/verasic-skills). Each macro stays portable; this file is the integration layer.

Version pins live in [verasic-compat.yaml](../verasic-compat.yaml). Re-check when you bump verasic-skills.

## Version pins (tested against)

| Verasic skill | VERSION |
| --- | --- |
| verasic-fusion | 0.1.3 |
| verasic-deep-research | 0.1.3 |
| verasic-bugbot | 0.1.3 |
| verasic-git-commits | 0.1.3 |
| verasic-github-env | 0.1.3 |
| verasic-init | 0.1.3 |

Source: each skill's `VERSION` file after `npx skills add Milkywayrules/verasic-skills`.

## Layer model

| Layer | dioilham macro | Verasic skill | Role |
| --- | --- | --- | --- |
| Quick verify | `/dont-trust-your-memory-check-the-docs-first` | — | One external claim, one source check |
| Deep verify | — | `/verasic-deep-research` | Ledger, tiers, confidence, drill-down |
| Perspectives | — | `/verasic-fusion` | Multi-model exploration (readonly) |
| State | `/what-our-current-work-status`, `/one-breath-recap` | — | Checkpoint mid long runs |
| Decisions | `/what-did-we-decide-and-why`, `/i-changed-my-mind` | — | Decision hygiene |
| Open loops | `/what-is-still-open-or-unresolved` | — | TBDs and blockers |
| Actions | `/what-actionable-items-we-have` | — | P0 / P1 / P2 next steps |
| Proceed | `/ok-i-go-with-your-recommendations` | — | Execute prior recs |
| Scope | `/stop-exploring-pick-one`, `/no-new-options` | — | Stop option sprawl |
| Assumptions | `/what-assumptions-are-we-running-on` | — | Explicit priors |
| Defer | `/park-this-for-later-with-enough-context` | — | Park tangents |
| Deltas | `/summarize-only-the-deltas-since-last-checkpoint` | — | Incremental recap |
| Review | — | `/verasic-bugbot` | Pre-commit diff review |
| Commits | — | `/verasic-git-commits` | Message convention + audit |

**Boundaries**

- Fusion is not verify-before-cite. Deep research is not multi-model opinion. See `verasic-deep-research@0.1.3` → `references/fusion-handoff.md` for the official research → fusion handoff.
- dioilham macros do not mutate the repo. Switch to Agent mode (or implementer subagents) after `/ok-i-go-with-your-recommendations`.

## Pairing matrix

| After / before | Verasic skill | Why |
| --- | --- | --- |
| Before fusion | `/dont-trust-your-memory-check-the-docs-first` | Ground external facts so subagents do not inherit wrong priors |
| Before deep-research | `/dont-trust-your-memory-check-the-docs-first` | Optional scoping check on tool/API claims |
| After deep-research gaps | `/verasic-fusion` + `template: brief-research` | Opinion on unverified gaps — not facts |
| After fusion | `/what-did-we-decide-and-why` | Capture settled vs rejected |
| After fusion or research | `/what-actionable-items-we-have` | Turn deliverable into prioritized actions |
| After fusion recommendation | `/ok-i-go-with-your-recommendations` | Proceed without re-pitch |
| Too many options | `/stop-exploring-pick-one` | Force one pick |
| Before commit | `/verasic-bugbot` then `/verasic-git-commits` | Review then commit hygiene |

## Copy-paste recipes

### External tooling → perspectives

```text
/dont-trust-your-memory-check-the-docs-first

/verasic-fusion composer grok, fusion,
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

/verasic-fusion composer grok, fusion, template: brief-research,
<gaps from research deliverable — opinion only, not verified fact>
```

### Full decision hygiene tail

```text
/what-did-we-decide-and-why
/what-is-still-open-or-unresolved
/what-actionable-items-we-have
```

### Implementation tail

```text
/verasic-bugbot
/verasic-git-commits
```

### Long thread checkpoint

```text
/one-breath-recap
# or
/what-our-current-work-status
```

## Suggested chains

Optional order when several layers apply:

```text
docs-check → deep-research → fusion → decide → actionable → proceed
```

Each step is optional. Skip layers that do not apply.

## Maintenance

1. After `npx skills update` or a verasic-skills release, read each skill's `VERSION` file.
2. Update [verasic-compat.yaml](../verasic-compat.yaml) and the table above in the same commit.
3. Re-read pairing recipes only if release notes mention fusion or research protocol changes.
