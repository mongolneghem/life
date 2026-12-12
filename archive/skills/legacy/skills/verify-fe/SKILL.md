---
name: verify-fe
description: SDD verify — FE-ийн бүх task-ийг шалгах (tsc, lint, тест, demo JSON validate, UX flow). "verify-fe", "v-fe" гэж бичихэд ашиглана.
---
# verify-fe (alias: `v-fe`)

**Зорилго:** FE demo mode дээр spec-ийн дагуу бүрэн ажиллаж байгааг нотлох. Шууд ажиллана (read-only). Засвар хийх бол `do it`.

## Шалгах
| # | Шалгалт | Команд / арга |
|---|---|---|
| 1 | Type | `npx tsc --noEmit` |
| 2 | Lint | `npx eslint src` |
| 3 | Unit/component test | `npm test` |
| 4 | Demo JSON ↔ contract | demo-data validate test |
| 5 | Task бүрэн | `docs/tasks/fe.md` — бүгд done, stale байхгүй |
| 6 | UX flow | `docs/spec/ux.md`-ийн flow бүрийг алхамчлан (browser байвал screenshot) |
| 7 | States | empty / loading / error (`?demo_error=`) |
| 8 | Build | `npm run build` |

## Гаралт
✓/✗ хүснэгт + команд бүрийн гаралтын товч (нотолгоо). ✗ бүр → засах task санал.

## DoD (gate)
- [ ] 1–8 бүгд ✓
- [ ] Contract Changelog-ийн өөрчлөлтүүд хянагдсан

## Дараа
`next` → `verify-contract`.
