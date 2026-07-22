#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
DEST="${CURSOR_SKILLS_DIR:-$HOME/.cursor/skills}"

mkdir -p "$DEST"

count=0
for d in "$ROOT"/skills/*/; do
  name="$(basename "$d")"
  ln -sfn "$d" "$DEST/$name"
  echo "linked $name → $DEST/$name"
  count=$((count + 1))
done

echo
echo "Installed $count skill(s) under $DEST"
echo "See README.md and references/pairing-with-verasic-skills.md for slash names and Verasic pairing."
