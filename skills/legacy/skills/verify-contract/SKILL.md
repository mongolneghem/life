---
name: verify-contract
description: SDD verify — contract freeze. FE-ийн demo явцад өссөн contract-ийг хянаж хөлдөөх, openapi.yaml гаргах. BE эхлэх gate. "verify-contract", "v-contract" гэж бичихэд ашиглана.
---
# verify-contract (alias: `v-contract`)

**Зорилго:** Contract-ийг **frozen** болгох. Үүнээс хойш BE энэ contract-ийг хэрэгжүүлнэ.

## Шалгах
| # | Шалгалт |
|---|---|
| 1 | `contracts/*.ts` ↔ `docs/plan/contract.md` таарна |
| 2 | Demo JSON бүгд schema-аар validate ✓ |
| 3 | Endpoint бүр FE-д хэрэглэгдэж байна (хэрэглэгдээгүйг хасах уу?) |
| 4 | FE-ийн хэрэглэж буй endpoint бүр contract-д байна (MSW handler ↔ contract) |
| 5 | Conventions (id, date, money, pagination, error) бүх endpoint-д мөрдөгдсөн |
| 6 | Changelog-ийн өөрчлөлтүүд хэрэглэгчээр батлагдсан |
| 7 | Breaking эрсдэл: nullable, enum утга, нэршил |

## Гаралт (`do it`-ийн дараа)
- `docs/plan/contract.md` → `status: frozen (YYYY-MM-DD)`
- `docs/openapi.yaml` (zod-оос гаргасан эсвэл гараар)
- STATE: `contract: frozen`

## Freeze-ийн дараа өөрчлөх
`back plan-contract` → status `draft` → өөрчлөлт → дахин `verify-contract`. Хамаарах impl-fe-comp, impl-be stale.

## Дараа
`next` → `plan-db`.
