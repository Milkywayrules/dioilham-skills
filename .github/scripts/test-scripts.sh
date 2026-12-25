#!/usr/bin/env bash
# Tests install.sh and validate-skills.sh in a temp folder. No network, no extra deps.
set -euo pipefail

SRC="$(cd "$(dirname "$0")/../.." && pwd)"
T="$(mktemp -d)"
trap 'rm -rf "$T"' EXIT
fail=0
check() { if eval "$2"; then echo "PASS: $1"; else echo "FAIL: $1"; fail=1; fi; }
copy() { mkdir -p "$1" && cp -R "$SRC/skills" "$SRC/install.sh" "$SRC/.github" "$1/"; }

copy "$T/my clone"
total="$(find "$SRC/skills" -name SKILL.md | wc -l | tr -d ' ')"
export CURSOR_SKILLS_DIR="$T/dest dir"
D="$CURSOR_SKILLS_DIR"
run() { bash "$T/my clone/install.sh" "$@" >"$T/out" 2>&1; }

run; run
check "links every skill, twice in a row" '[[ "$(find "$D" -type l | wc -l | tr -d " ")" == "$total" && -f "$D/dio-refine-prompt/SKILL.md" ]]'
rm -r "$T/my clone/skills/dio-no-new-options"
run
check "a removed skill loses its link" '[[ ! -L "$D/dio-no-new-options" ]]'

rm "$D/dio-refine-prompt" "$D/dio-one-breath-recap" "$D/dio-i-changed-my-mind"
echo mine > "$D/dio-refine-prompt"
mkdir "$D/dio-one-breath-recap"; echo mine > "$D/dio-one-breath-recap/SKILL.md"
mkdir -p "$T/fork/dioilham-skills/skills/custom"
ln -s "$T/fork/dioilham-skills/skills/custom" "$D/custom"
ln -s "$T/nowhere" "$D/dio-i-changed-my-mind"
rc=0; run || rc=$?
check "a file, a folder and other links survive, exit 1" '[[ $rc -eq 1 && "$(cat "$D/dio-refine-prompt")" == mine && "$(ls "$D/dio-one-breath-recap")" == SKILL.md && -L "$D/custom" ]]'
check "it names what it kept" '[[ "$(grep -c "^kept " "$T/out")" == 2 ]]'
check "a dead link is replaced" '[[ -f "$D/dio-i-changed-my-mind/SKILL.md" ]]'
run --uninstall
check "--uninstall removes only our links" '[[ "$(find "$D" -type l | wc -l | tr -d " ")" == 1 && -L "$D/custom" && -f "$D/dio-refine-prompt" ]]'
rc=0; run --nope || rc=$?
check "an unknown option is refused" '[[ $rc -eq 2 ]]'
mkdir "$T/empty"; cp "$SRC/install.sh" "$T/empty/"
rc=0; bash "$T/empty/install.sh" >/dev/null 2>&1 || rc=$?
check "no skills folder is an error" '[[ $rc -eq 1 ]]'

valid() { (cd "$1" && bash .github/scripts/validate-skills.sh >/dev/null 2>&1); }
copy "$T/v"
S="$T/v/skills/dio-refine-prompt/SKILL.md"
cp "$S" "$T/good"
check "the committed skills are valid" 'valid "$T/v"'
broken() { sed "$2" "$T/good" > "$S"; check "$1 is refused" '! valid "$T/v"'; }
broken "a missing description" '/^description:/d'
broken "an empty description" 's/^description:.*/description:/'
broken "a skill the model may start" '/^disable-model-invocation:/d'
broken "an unclosed frontmatter" '2,$ { /^---$/d; }'
awk '{ print } /^---$/ && ++n == 2 { exit }' "$T/good" > "$S"
check "an empty body is refused" '! valid "$T/v"'
exit "$fail"
