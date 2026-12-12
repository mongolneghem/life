---
name: task-be
description: SDD task phase — frozen contract болон DB plan-аас BE модуль, endpoint, migration-уудыг task болгож хуваах. "task-be", "t-be" гэж бичихэд ашиглана.
---
# task-be (alias: `t-be`)

**Зорилго:** `impl-db`, `impl-be`-ийн ажлын жагсаалт.

## Оролт
- `docs/plan/contract.md` (frozen), `docs/plan/db.md`, `docs/plan/arch.md`

## Дүрэм
- Эхний task: `impl-db` (migration + seed).
- Дараа нь cross-cutting: auth middleware, error handler, validation (нэг удаа).
- Модуль бүр: endpoint-ууд + business rule + contract test.
- Business rule бүрийг тусад нь мөр болгоно — шийдэгдээгүй бол `later`-т.
- FE-ийн хамгийн их хэрэглэдэг endpoint-ууд эхэнд (hybrid-д эрт шилжүүлэхийн тулд).

## Гаралт — `docs/tasks/be.md`
```markdown
# BE tasks
| ID | Task | Command | Depends | Endpoints | Status |
|----|------|---------|---------|-----------|--------|
| BE-01 | Migration + seed | impl-db | — | — | todo |
| BE-02 | Auth, error, validation | impl-be core | BE-01 | — | todo |
| BE-03 | orders module | impl-be orders | BE-02 | GET/POST /orders | todo |

## BE-03 business rules
- R1: ...
## BE-03 acceptance
- [ ] Contract test ✓ (хариу schema-тай таарна)
- [ ] R1 unit test
```

## DoD (gate)
- [ ] Contract-ийн endpoint бүр task-тай
- [ ] Business rule бүр жагсаагдсан эсвэл `later`-т
- [ ] Task бүр acceptance-тай

## Дараа
`next` → `impl-db`.
