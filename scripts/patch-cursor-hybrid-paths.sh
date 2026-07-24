#!/usr/bin/env bash
# Patch gitignored .cursor/ UX after verasic-init fetch (cursor-hybrid profile).
# Upstream cursor/ bundle uses .cursor/skills/; this repo installs skills under .agents/skills/.
set -euo pipefail

ROOT="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
cd "$ROOT"

if [[ ! -d .cursor ]]; then
  echo "patch-cursor-hybrid: skip — no .cursor/ (run init --yes --profile cursor-hybrid first)" >&2
  exit 0
fi

find .cursor -type f \( -name '*.md' -o -name '*.mdc' \) -print0 \
  | xargs -0 sed -i 's|\.cursor/skills/|.agents/skills/|g'

# governance-factory: fully qualify protocol paths
GF=.cursor/commands/verasic-governance-factory.md
if [[ -f "$GF" ]]; then
  sed -i \
    -e 's|and `references/factory-protocol.md` on the governance skill|and `.agents/skills/verasic-github-governance-init/references/factory-protocol.md`|' \
    -e 's|explain `references/existing-repo-conflicts.md`|explain `.agents/skills/verasic-github-governance-init/references/existing-repo-conflicts.md`|' \
    "$GF"
fi

# helper.md lines: drop stale "adjust path prefix" boilerplate
for f in .cursor/commands/verasic-fusion.md .cursor/commands/verasic-deep-research.md; do
  [[ -f "$f" ]] || continue
  sed -i '/adjust the path prefix if/{N;s| verbatim (adjust the path prefix if\nthis skill is installed elsewhere).| verbatim.|;}' "$f"
done

# disclosure: drop redundant adjust-prefix line
DR=.cursor/commands/verasic-disclosure-red-team.md
if [[ -f "$DR" ]]; then
  sed -i '/When skills live under `.agents\/skills\/`, adjust the path prefix accordingly./d' "$DR"
fi

if rg -q '\.cursor/skills/' .cursor/ 2>/dev/null; then
  echo "patch-cursor-hybrid: FAIL — .cursor/skills/ references remain" >&2
  rg -n '\.cursor/skills/' .cursor/ >&2 || true
  exit 1
fi

echo "patch-cursor-hybrid: ok — .cursor/ paths point at .agents/skills/"
