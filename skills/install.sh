#!/usr/bin/env bash
# skill#2-ыг Claude Code-д глобалаар symlink-ээр суулгана. Хуулахгүй: эх сурвалж нь life/.
# skill#1-ийн холбоосыг ~/.claude/backup-<огноо>/ руу зөөнө (skills/ дотор үлдвэл дахин ачаалагдана).
# Дахин ажиллуулахад аюулгүй. Ажиллуулах: bash skills/install.sh
set -euo pipefail

LIFE="$(cd "$(dirname "$0")/.." && pwd)"
TARGET="${CLAUDE_HOME:-$HOME/.claude}"
STAMP="$(date +%Y%m%d-%H%M%S)"
BAK="$TARGET/backup-$STAMP"
OLD="help helpers spec-goal spec-brand spec-ux plan-arch plan-contract plan-db task-fe task-be impl-fe-base impl-fe-comp impl-db impl-be verify-fe verify-contract verify-be verify-e2e ship-stage ship-prod"

mkdir -p "$TARGET/skills" "$TARGET/agents"

backup() { # backup <path> <subdir>
  local p="$1" sub="$2"
  if [ -L "$p" ] || [ -e "$p" ]; then
    mkdir -p "$BAK/$sub"
    mv "$p" "$BAK/$sub/"
    echo "  backup: $p → $BAK/$sub/"
  fi
}

link() { # link <src> <dst> <backup-subdir>
  local src="$1" dst="$2" sub="$3"
  if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
    echo "  = $dst"; return
  fi
  backup "$dst" "$sub"
  ln -s "$src" "$dst"
  echo "  ✓ $dst → $src"
}

echo "Installing skill#2 from $LIFE → $TARGET"

# 1. Глобал дүрэм
link "$LIFE/skills/claude-global.md" "$TARGET/CLAUDE.md" "."

# 2. skill#1-ийг хасах (backup руу)
for name in $OLD; do backup "$TARGET/skills/$name" "skills"; done
backup "$TARGET/dev-workflow" "."

# 3. skill#2
for dir in "$LIFE"/skills/dev-*/; do
  name="$(basename "$dir")"
  link "${dir%/}" "$TARGET/skills/$name" "skills"
done

# 4. Агентууд (хэлтэс бүрийн agents/)
for f in "$LIFE"/organizations/foundation/departments/*/agents/*.md; do
  [ -e "$f" ] || continue
  link "$f" "$TARGET/agents/$(basename "$f")" "agents"
done

echo "Done. Claude Code-д /skills, /agents-ээр шалгана уу. Буцаах: $BAK доторхыг буцааж зөөнө."
