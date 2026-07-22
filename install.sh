#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
DEST="${CURSOR_SKILLS_DIR:-$HOME/.cursor/skills}"

mkdir -p "$DEST"

# Remove stale symlinks from a prior dioilham-skills install (boy scout)
for link in "$DEST"/*; do
  [[ -L "$link" ]] || continue
  target="$(readlink "$link")"
  if [[ "$target" == "$ROOT/skills/"* ]] || [[ "$target" == *"/dioilham-skills/skills/"* ]]; then
    rm "$link"
  fi
done

count=0
for d in "$ROOT"/skills/*/; do
  name="$(basename "$d")"
  ln -sfn "$d" "$DEST/$name"
  echo "linked $name → $DEST/$name"
  count=$((count + 1))
done

echo
echo "Installed $count skill(s) under $DEST"
echo "Type /dio- in Cursor to browse. See references/pairing-with-verasic-skills.md for Verasic pairing."
