# dev-review · BE шалгалт

> **Үндэс:** `dev-review/SKILL.md` · skill#1 `verify-be`-ээс

**Зорилго:** BE frozen contract-ийг бүрэн, зөв хэрэгжүүлснийг нотлох. Шууд ажиллана (read-only). Засахгүй: ✗ бүрийг `dev-build`-ийн даалгавар болгон буцаана.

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
