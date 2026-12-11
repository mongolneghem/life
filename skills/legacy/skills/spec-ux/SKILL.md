---
name: spec-ux
description: SDD spec phase 3 — UX урсгал, дэлгэцүүд, FE component мод, component бүрийн зорилго. "spec-ux", "s-ux" гэж бичихэд ашиглана.
---
# spec-ux (alias: `s-ux`)

**Зорилго:** Хэрэглэгч юу хийж, ямар дэлгэцээр, ямар component-оор дамжихыг тодорхойлох.

## Оролт
- `docs/spec/goal.md` (use case, role)
- `docs/spec/brand.md`

## Talk — асуултууд
1. Use case бүрийн алхмууд (happy path)?
2. Алдаа, хоосон, ачаалж буй төлөвт юу харагдах вэ?
3. Role бүр ямар цэс харах вэ? (permission)
4. Navigation: sidebar, top menu, tab?
5. Форм дээр validation-ийг хаана, яаж харуулах вэ?
6. Давтагдах component-ууд (table, filter, modal, card)?

## Гаралт — `docs/spec/ux.md`
```markdown
# UX
## Flows
### F1: <use case>  (role: ...)
1. Screen A → action → Screen B
   - empty / loading / error: ...
## Screens
| Route | Screen | Role | Flow |
## Component tree
- Layout
  - Sidebar
  - Page: OrderList
    - FilterBar
    - DataTable<Order>
## Components
| Component | Goal (нэг өгүүлбэр) | Props (ойролцоо) | Data (entity) | States |
```
> Component бүрийн **Data** багана → `plan-contract`-ийн entity болно.

## DoD (gate)
- [ ] Use case бүр flow-той
- [ ] Screen бүр route-тай, role-той
- [ ] Component бүр goal + data + states (empty/loading/error)-тай
- [ ] Давтагдах component-ууд ялгагдсан (shared)

## Дараа
`next` → `plan-arch`. `back spec-ux` → plan-contract, task-fe, impl-fe-* stale.
