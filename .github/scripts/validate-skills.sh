#!/usr/bin/env bash
# Validates committed product skills under skills/ — no extra deps; runs in CI and locally.
set -euo pipefail

skills_root="skills"
errors=0

if [[ ! -d "$skills_root" ]]; then
  echo "ERROR: missing $skills_root directory"
  exit 1
fi

shopt -s nullglob
skill_dirs=("$skills_root"/*/)
shopt -u nullglob

if [[ ${#skill_dirs[@]} -eq 0 ]]; then
  echo "ERROR: no skill directories under $skills_root"
  exit 1
fi

for dir in "${skill_dirs[@]}"; do
  slug="$(basename "$dir")"
  skill_file="$dir/SKILL.md"

  if [[ ! -f "$skill_file" ]]; then
    echo "ERROR: missing $skill_file (directory: $slug)"
    errors=$((errors + 1))
    continue
  fi

  # Frontmatter name: must match parent directory (dio-* slug).
  name="$(
    awk '
      /^---$/ { n++; next }
      n == 1 && /^name:[[:space:]]*/ {
        sub(/^name:[[:space:]]*/, "")
        gsub(/[[:space:]]+$/, "")
        print
        exit
      }
    ' "$skill_file"
  )"

  if [[ -z "$name" ]]; then
    echo "ERROR: $skill_file missing frontmatter name:"
    errors=$((errors + 1))
    continue
  fi

  if [[ "$name" != "$slug" ]]; then
    echo "ERROR: $skill_file name '$name' != directory '$slug'"
    errors=$((errors + 1))
  fi

  front="$(awk 'NR == 1 && !/^---$/ { exit } /^---$/ { n++; next } n == 1 { print }' "$skill_file")"
  body="$(awk '/^---$/ && n < 2 { n++; next } n >= 2 { print }' "$skill_file")"

  if ! grep -qE '^description:[[:space:]]*[^[:space:]]' <<<"$front"; then
    echo "ERROR: $skill_file missing frontmatter description:"
    errors=$((errors + 1))
  fi
  # macros run when typed, never because a model thinks they fit
  if ! grep -qE '^disable-model-invocation:[[:space:]]*true[[:space:]]*$' <<<"$front"; then
    echo "ERROR: $skill_file missing disable-model-invocation: true"
    errors=$((errors + 1))
  fi
  if ! grep -q '[^[:space:]]' <<<"$body"; then
    echo "ERROR: $skill_file has no body after the closing ---"
    errors=$((errors + 1))
  fi
done

count="${#skill_dirs[@]}"
echo "checked $count skill directories under $skills_root"

if [[ "$errors" -gt 0 ]]; then
  echo "skill hygiene failed with $errors error(s)"
  exit 1
fi

echo "skill hygiene passed"
exit 0
