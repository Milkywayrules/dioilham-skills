#!/usr/bin/env bash
set -euo pipefail

# Symlink every skill in this clone into the Cursor skills folder.
#   ./install.sh              link (safe to re-run)
#   ./install.sh --uninstall  remove the links that point into this clone
# Only links into this clone are replaced or removed. Anything else that uses the
# name stays, and the script says so and exits 1.

ROOT="$(cd "$(dirname "$0")" && pwd)"
DEST="${CURSOR_SKILLS_DIR:-$HOME/.cursor/skills}"

case "${1:-}" in
  '') uninstall=false ;;
  --uninstall) uninstall=true ;;
  *) echo "usage: ./install.sh [--uninstall]" >&2; exit 2 ;;
esac

if ! compgen -G "$ROOT/skills/*/SKILL.md" >/dev/null; then
  echo "install: no skills in $ROOT/skills. Run install.sh from a full clone, not through a link or a copy." >&2
  exit 1
fi

mkdir -p "$DEST"

removed=0
for link in "$DEST"/*; do
  [[ -L "$link" && "$(readlink "$link")" == "$ROOT/skills/"* ]] || continue
  rm "$link"
  removed=$((removed + 1))
done

if $uninstall; then
  echo "Removed $removed link(s) from $DEST"
  exit 0
fi

count=0
kept=0
for d in "$ROOT"/skills/*/; do
  d="${d%/}"
  name="${d##*/}"
  target="$DEST/$name"
  if [[ -L "$target" && ! -e "$target" ]]; then
    rm "$target"   # points nowhere, for example after the clone moved
  elif [[ -L "$target" || -e "$target" ]]; then
    echo "kept $target: not a link into this clone. Move it away and run again to link $name." >&2
    kept=$((kept + 1))
    continue
  fi
  ln -s "$d" "$target"
  echo "linked $name → $target"
  count=$((count + 1))
done

echo
echo "Installed $count skill(s) under $DEST"
echo "Type /dio- in Cursor to browse. See references/pairing-with-verasic-skills.md for Verasic pairing."
[[ "$kept" -eq 0 ]]
