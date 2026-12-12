# dev-plan · FE даалгавар

> **Үндэс:** `dev-plan/SKILL.md` · skill#1 `task-fe`-ээс

**Зорилго:** `dev-build fe-base`, `dev-build fe`-ийн хийх ажлын жагсаалт. Task бүр тусдаа хэрэгжиж, тусдаа шалгагдана.

## Оролт
- `docs/spec/ux.md` (screens, component tree)
- `docs/plan/contract.md`, `docs/spec/tokens.json`

## Дүрэм
- Эхний task үргэлж `dev-build fe-base`.
- Shared component (DataTable, Modal, FormField) → page-ээс **өмнө**.
- Task бүр ≤ ~300 мөр код; том бол хуваана.
- Task бүр **acceptance criteria**-тай (шалгах зүйл).

## Гаралт — `docs/tasks/fe.md`
```markdown
# FE tasks
| ID | Task | Command | Depends | Endpoints | Status |
|----|------|---------|---------|-----------|--------|
| FE-01 | Base: routes, layout, theme, MSW | dev-build fe-base | — | — | todo |
| FE-02 | DataTable<T> | dev-build fe DataTable | FE-01 | — | todo |
| FE-03 | OrderList page | dev-build fe OrderList | FE-02 | GET /orders | todo |

## FE-03 acceptance
- [ ] Filter, pagination demo JSON дээр ажиллана
- [ ] empty / loading / error төлөв
```
Status: `todo | doing | done | stale`

## DoD (gate)
- [ ] UX-ийн screen, component бүр task-тай
- [ ] Dependency цикл байхгүй
- [ ] Task бүр acceptance-тай
