---
name: plan-db
description: SDD plan phase — DB schema, index, холбоо, migration төлөвлөгөө. Frozen contract + DB_NOTES + demo JSON-оос гаргана. "plan-db", "p-db" гэж бичихэд ашиглана.
---
# plan-db (alias: `p-db`)

**Зорилго:** API-ийн хэлбэр (DTO) биш, хадгалалтын бүтцийг зөв гаргах.

## Оролт (заавал)
- `docs/plan/contract.md` — **status: frozen** байх ёстой. Үгүй бол `verify-contract` руу чиглүүлнэ.
- `fe/src/demo/DB_NOTES.md`
- `fe/src/demo/data/*.json` (ID, foreign key-ийн уялдаа)

## Talk — асуултууд
1. DTO → хүснэгт: аль талбар computed / join / denormalize вэ?
2. Soft delete (`deleted_at`) эсвэл hard?
3. Audit талбар: `created_at`, `updated_at`, `created_by`?
4. Ямар query хамгийн их ажиллах вэ? → index
5. Unique constraint-ууд?
6. Multi-tenant бол `tenant_id` хаана?
7. Мөнгө, огнооны төрөл (`numeric`, `timestamptz`)?

## Гаралт — `docs/plan/db.md`
```markdown
# DB
## ERD (mermaid erDiagram)
## Tables
### orders — column | type | null | default | note
## Indexes (query → index)
## Constraints
## DTO ↔ table mapping
## Migration plan (дараалал)
## Seed: demo JSON → seed mapping
```

## DoD (gate)
- [ ] Contract-ийн entity бүр хүснэгт эсвэл view-тай
- [ ] Гол query бүр index-тэй
- [ ] DTO ↔ table mapping бүрэн
- [ ] Seed нь demo JSON-оос гарна

## Дараа
`next` → `task-be`. `back plan-db` → impl-db, impl-be stale.
