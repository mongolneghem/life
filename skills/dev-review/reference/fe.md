# dev-review · FE шалгалт

> **Үндэс:** `dev-review/SKILL.md` · skill#1 `verify-fe`-ээс

**Зорилго:** FE demo mode дээр spec-ийн дагуу бүрэн ажиллаж байгааг нотлох. Шууд ажиллана (read-only). Засахгүй: ✗ бүрийг `dev-build`-ийн даалгавар болгон буцаана.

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
✓/✗ хүснэгт + команд бүрийн гаралтын товч (нотолгоо). ✗ бүр → `dev-build`-ийн засах даалгавар санал.

## DoD (gate)
- [ ] 1–8 бүгд ✓
- [ ] Contract Changelog-ийн өөрчлөлтүүд хянагдсан
