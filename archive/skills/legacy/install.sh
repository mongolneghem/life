#!/usr/bin/env bash
# Dev workflow-г ~/.claude руу symlink-ээр суулгана. Дахин ажиллуулахад аюулгүй.
set -euo pipefail

REPO="$(cd "$(dirname "$0")" && pwd)"
TARGET="${CLAUDE_HOME:-$HOME/.claude}"
STAMP="$(date +%Y%m%d-%H%M%S)"

mkdir -p "$TARGET/skills"

link() { # link <src> <dst>
  local src="$1" dst="$2"
  if [ -L "$dst" ]; then
    ln -sfn "$src" "$dst"
  elif [ -e "$dst" ]; then
    mv "$dst" "$dst.bak-$STAMP"
    echo "  backup: $dst.bak-$STAMP"
    ln -s "$src" "$dst"
  else
    ln -s "$src" "$dst"
  fi
  echo "  ✓ $dst → $src"
}

echo "Installing from $REPO → $TARGET"

# 1. Global CLAUDE.md
link "$REPO/CLAUDE.md" "$TARGET/CLAUDE.md"

# 2. Repo root (templates-д хандахад)
link "$REPO" "$TARGET/dev-workflow"

# 3. Skill бүрийг тусад нь (өөр skill-үүдийг дарахгүй)
for dir in "$REPO"/skills/*/; do
  name="$(basename "$dir")"
  link "${dir%/}" "$TARGET/skills/$name"
done

echo "Done. Claude Code-д /context эсвэл /skills-ээр шалгана уу."
