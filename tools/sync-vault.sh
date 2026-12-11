#!/usr/bin/env bash
# life/ доторх git-ээс хасагдсан баримтуудыг life-vault/ руу ижил замаар хуулна.
# life-vault/-ийг Google Drive синк хийнэ. Эх сурвалж нь life/, vault нь нөөц (нэг чиглэлтэй).
# Ажиллуулах: bash tools/sync-vault.sh
set -euo pipefail
SRC="$(cd "$(dirname "$0")/.." && pwd)"
DST="${LIFE_VAULT:-$SRC/../life-vault}"
mkdir -p "$DST"
# 1. Баримтууд (repo/ хавтсуудаас бусад)
rsync -a -m \
  --exclude='repo/' --exclude='.git/' --exclude='node_modules/' --exclude='.DS_Store' \
  --include='*/' \
  --include='*.pdf' --include='*.docx' --include='*.doc' --include='*.xlsx' --include='*.xls' \
  --include='*.png' --include='*.jpg' --include='*.jpeg' --include='*.JPG' --include='*.PNG' --include='*.zip' \
  --exclude='*' \
  "$SRC/" "$DST/"
# 2. repo/ доторх нууц тохиргоо (.env), git-д ороогүй тул
cd "$SRC"
find . -path '*/repo/*' -not -path '*/node_modules/*' -not -path '*/.git/*' -type f \
  \( -name '.env' -o -name '.env.local' -o -path '*/Claude outputs/env' \) -print0 \
  | rsync -a --from0 --files-from=- ./ "$DST/"
echo "vault: $(find "$DST" -type f | wc -l) файл → $DST"
