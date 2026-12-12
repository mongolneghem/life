---
name: plan-contract
description: SDD plan phase — entity, API endpoint-уудын contract (draft). FE demo болон BE хоёулаа үүнийг дагана. "plan-contract", "p-contract" гэж бичихэд ашиглана.
---
# plan-contract (alias: `p-contract`)

**Зорилго:** UX-ийн component-уудын хэрэгцээт data-аас **entity + endpoint**-ийн анхны (draft) contract гаргах.
Contract нь FE хөгжүүлэх явцад өснө, `verify-contract` дээр хөлдөнө.

## Оролт
- `docs/spec/ux.md` → Components хүснэгтийн **Data** багана
- `docs/plan/arch.md` → error format, auth

## Talk — асуултууд
1. Entity-үүд ба тэдгээрийн холбоо (1:N, N:M)?
2. ID төрөл: uuid, serial, ObjectId?
3. Pagination: offset (`page,limit`) эсвэл cursor?
4. Огноо: ISO-8601 UTC string? Мөнгө: integer (мөнгөн дүнгийн хамгийн бага нэгж) эсвэл decimal string?
5. Schema эх сурвалж: **zod (TS)** → OpenAPI гаргах, эсвэл **OpenAPI** → TS type гаргах?
6. Enum, status-ийн утгууд?

## Гаралт
- `fe/src/contracts/<entity>.ts` (эсвэл `contracts/` monorepo-д) — zod schema + type
- `docs/plan/contract.md`:
```markdown
# Contract (status: draft | frozen)
## Conventions (id, date, money, pagination, error)
## Entities
### Order  — fields, relations
## Endpoints
| Method | Path | Req | Res | Errors | Used by (component) |
## Changelog
```

## DoD (gate) — draft
- [ ] UX-ийн component бүрийн data endpoint-той холбогдсон
- [ ] Conventions тохирсон
- [ ] Endpoint бүр "Used by" баганатай

## Дараа
`next` → `task-fe`. Draft нь `impl-fe-comp` явцад шинэчлэгдэнэ (Changelog-д бичнэ).
`back plan-contract` → impl-fe-comp, plan-db, impl-be, verify-* stale.
