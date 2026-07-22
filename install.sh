#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
DEST="${CURSOR_SKILLS_DIR:-$HOME/.cursor/skills}"

mkdir -p "$DEST"

for d in "$ROOT"/skills/*/; do
  name="$(basename "$d")"
  ln -sfn "$d" "$DEST/$name"
  echo "linked $name → $DEST/$name"
done

echo
echo "Installed. Try:"
echo "  /ok-i-go-with-your-recommendations"
echo "  /what-actionable-items-we-have"
echo "  /what-our-current-work-status"
