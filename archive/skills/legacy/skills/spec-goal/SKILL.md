---
name: spec-goal
description: SDD spec phase 1 — business wish, хэрэглэгч, амжилтын шалгуур, scope. Шинэ төсөл эхлэх эсвэл "spec-goal", "s-goal" гэж бичихэд ашиглана.
---
# spec-goal (alias: `s-goal`)

**Зорилго:** Юу, яагаад, хэнд бүтээх вэ гэдгийг тодорхой болгох. Техникийн шийдвэр энд гарахгүй.

## Оролт
- Хэрэглэгчийн санаа (ярианаас)
- `docs/STATE.md` (байхгүй бол `~/.claude/dev-workflow/templates/STATE.md`-ээс үүсгэхийг санал болгоно)

## Talk — асуух асуултууд (нэг удаад 1–3-ыг)
1. Ямар асуудлыг шийдэх вэ? Одоо хүмүүс үүнийг яаж шийдэж байна?
2. Хэрэглэгч хэн бэ? (role бүрээр: admin, end-user, partner …)
3. Хамгийн чухал 3 use case?
4. Амжилтыг юугаар хэмжих вэ? (тоо, хугацаа)
5. **Scope-д юу ОРОХГҮЙ вэ?**
6. Хязгаарлалт: хугацаа, төсөв, хууль эрх зүй, интеграц (eBarimt, банк …)
7. MVP гэж юуг хэлэх вэ?

## Гаралт — `docs/spec/goal.md`
```markdown
# Goal
## Problem
## Users (role → хэрэгцээ)
## Use cases (P1/P2/P3)
## Success metrics
## Out of scope
## Constraints
## MVP definition
## Open questions
```

## DoD (gate)
- [ ] Use case бүр role-той холбогдсон
- [ ] Out of scope дор хаяж 3 мөр
- [ ] Success metric хэмжигдэхүйц
- [ ] Open questions-д зөвхөн дараагийн phase-д шийдэгдэх зүйл үлдсэн

## Дараа
`next` → `spec-brand` (UI байхгүй бол → `plan-arch`).
`back spec-goal` → бүх phase stale.
