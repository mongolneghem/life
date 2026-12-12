# dev-plan · BE даалгавар

> **Үндэс:** `dev-plan/SKILL.md` · skill#1 `task-be`-ээс

**Зорилго:** `dev-build db`, `dev-build be`-ийн ажлын жагсаалт.

## Оролт
- `docs/plan/contract.md` (frozen), `docs/plan/db.md`, `docs/plan/arch.md`

## Дүрэм
- Эхний task: `dev-build db` (migration + seed).
- Дараа нь cross-cutting: auth middleware, error handler, validation (нэг удаа).
- Модуль бүр: endpoint-ууд + business rule + contract test.
- Business rule бүрийг тусад нь мөр болгоно — шийдэгдээгүй бол STATE-ийн Later-т.
- FE-ийн хамгийн их хэрэглэдэг endpoint-ууд эхэнд (hybrid-д эрт шилжүүлэхийн тулд).

## Гаралт — `docs/tasks/be.md`
```markdown
# BE tasks
| ID | Task | Command | Depends | Endpoints | Status |
|----|------|---------|---------|-----------|--------|
| BE-01 | Migration + seed | dev-build db | — | — | todo |
| BE-02 | Auth, error, validation | dev-build be core | BE-01 | — | todo |
| BE-03 | orders module | dev-build be orders | BE-02 | GET/POST /orders | todo |

## BE-03 business rules
- R1: ...
## BE-03 acceptance
- [ ] Contract test ✓ (хариу schema-тай таарна)
- [ ] R1 unit test
```

## DoD (gate)
- [ ] Contract-ийн endpoint бүр task-тай
- [ ] Business rule бүр жагсаагдсан эсвэл STATE-ийн Later-т
- [ ] Task бүр acceptance-тай
