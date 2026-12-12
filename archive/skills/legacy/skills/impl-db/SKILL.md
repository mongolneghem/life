---
name: impl-db
description: SDD implement — DB migration, seed (demo JSON-оос), index. Хэрэглэгч "impl-db", "i-db" гэж дуудсан үед л.
disable-model-invocation: true
---
# impl-db (alias: `i-db`)

**Зорилго:** `docs/plan/db.md`-ийг migration болгох, demo JSON-оос seed хийх.

## Оролт
- `docs/plan/db.md`, `docs/tasks/be.md` (BE-01)
- `fe/src/demo/data/*.json`

## Talk (кодоос өмнө)
1. Migration tool (Prisma, Knex, TypeORM, golang-migrate, mongosh script …) — arch-аас
2. Migration-ийн дараалал, rollback (`down`) бичих үү?
3. Seed: demo JSON-ийг шууд уу, хувиргаж уу?
→ `do it`.

## Do (`do it`)
1. Migration файл бүр нэг логик өөрчлөлттэй, `up` + `down`.
2. Index, unique constraint-уудыг migration-д.
3. `seed` script: demo JSON → DTO→table mapping (`db.md`) → insert.
4. md5: өмнө ба дараа.

## Verify
- [ ] Хоосон DB дээр `migrate up` ✓
- [ ] `migrate down` → `up` дахин ✓
- [ ] Seed ✓, мөрийн тоо demo JSON-тай таарна
- [ ] FK зөрчил байхгүй
- ⚠️ Зөвхөн local/DEV DB. STAGE/PROD-д хүрэхгүй (`ship-*`).

## Дараа
BE-01 → done. `next` → `impl-be core`.
