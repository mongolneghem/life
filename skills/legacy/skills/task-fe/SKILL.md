---
name: task-fe
description: SDD task phase — UX болон contract-аас FE-ийн ажлуудыг (base, route, component) жижиг, тусад нь шалгаж болох task болгож хуваах. "task-fe", "t-fe" гэж бичихэд ашиглана.
---
# task-fe (alias: `t-fe`)

**Зорилго:** `impl-fe-*`-ийн хийх ажлын жагсаалт. Task бүр тусдаа хэрэгжиж, тусдаа шалгагдана.

## Оролт
- `docs/spec/ux.md` (screens, component tree)
- `docs/plan/contract.md`, `docs/spec/tokens.json`

## Дүрэм
- Эхний task үргэлж `impl-fe-base`.
- Shared component (DataTable, Modal, FormField) → page-ээс **өмнө**.
- Task бүр ≤ ~300 мөр код; том бол хуваана.
- Task бүр **acceptance criteria**-тай (шалгах зүйл).

## Гаралт — `docs/tasks/fe.md`
```markdown
# FE tasks
| ID | Task | Command | Depends | Endpoints | Status |
|----|------|---------|---------|-----------|--------|
| FE-01 | Base: routes, layout, theme, MSW | impl-fe-base | — | — | todo |
| FE-02 | DataTable<T> | impl-fe-comp DataTable | FE-01 | — | todo |
| FE-03 | OrderList page | impl-fe-comp OrderList | FE-02 | GET /orders | todo |

## FE-03 acceptance
- [ ] Filter, pagination demo JSON дээр ажиллана
- [ ] empty / loading / error төлөв
```
Status: `todo | doing | done | stale`

## DoD (gate)
- [ ] UX-ийн screen, component бүр task-тай
- [ ] Dependency цикл байхгүй
- [ ] Task бүр acceptance-тай

## Дараа
`next` → `impl-fe-base`. STATE-д "task-fe: 0/N" гэж бичнэ.
