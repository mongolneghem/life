# dev-review · Contract freeze

> **Үндэс:** `dev-review/SKILL.md` · skill#1 `verify-contract`-ээс

**Зорилго:** Contract-ийг **frozen** болгох. Үүнээс хойш BE энэ contract-ийг хэрэгжүүлнэ.

## Шалгах
| # | Шалгалт |
|---|---|
| 1 | `contracts/*.ts` ↔ `docs/plan/contract.md` таарна |
| 2 | Demo JSON бүгд schema-аар validate ✓ |
| 3 | Endpoint бүр FE-д хэрэглэгдэж байна (хэрэглэгдээгүйг хасах уу?) |
| 4 | FE-ийн хэрэглэж буй endpoint бүр contract-д байна (MSW handler ↔ contract) |
| 5 | Conventions (id, date, money, pagination, error) бүх endpoint-д мөрдөгдсөн |
| 6 | Changelog-ийн өөрчлөлт бүр шалтгаантай. Бизнесийн дүрэм өөрчилсөн бол хүнээр батлагдсан |
| 7 | Breaking эрсдэл: nullable, enum утга, нэршил |

## Гаралт (бүгд ✓ бол)
- `docs/plan/contract.md` → `status: frozen (YYYY-MM-DD)`
- `docs/openapi.yaml` (zod-оос гаргасан эсвэл гараар)
- STATE: `contract: frozen`

## Freeze-ийн дараа өөрчлөх
`back dev-plan contract` → status `draft` → өөрчлөлт → дахин `dev-review contract`. Хамаарах dev-build fe, dev-build be stale.
