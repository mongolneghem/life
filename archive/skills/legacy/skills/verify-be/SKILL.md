---
name: verify-be
description: SDD verify — BE-ийн бүх модулийг шалгах (tsc, lint, unit, contract test, migration). "verify-be", "v-be" гэж бичихэд ашиглана.
---
# verify-be (alias: `v-be`)

**Зорилго:** BE frozen contract-ийг бүрэн, зөв хэрэгжүүлснийг нотлох. Шууд ажиллана. Засвар → `do it`.

## Шалгах
| # | Шалгалт | Команд / арга |
|---|---|---|
| 1 | Type, lint | `tsc --noEmit`, `eslint` |
| 2 | Unit (business rules) | `npm test` |
| 3 | Contract test | Endpoint бүрийн хариу ↔ schema |
| 4 | Coverage | Contract-ийн endpoint бүр тесттэй |
| 5 | Migration | хоосон DB → up → seed → down → up |
| 6 | Error format | 4xx/5xx нэгдсэн формат |
| 7 | Auth/permission | role бүрээр зөвшөөрөгдөөгүй хандалт 401/403 |
| 8 | Task бүрэн | `docs/tasks/be.md` бүгд done |
| 9 | Runtime | arch.md-ийн Node хувилбартай нийцэл |

## Гаралт
✓/✗ хүснэгт + нотолгоо.
**⚠️ Шалгаагүй** хэсэг заавал: бодит гадны систем, STAGE/PROD DB, ачааллын тест.

## Дараа
`next` → `verify-e2e`.
