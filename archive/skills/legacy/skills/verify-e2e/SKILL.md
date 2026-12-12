---
name: verify-e2e
description: SDD verify — fullstack шалгалт. FE-ийг demo → hybrid → real руу шилжүүлж UX flow-уудыг бодит BE дээр шалгах. "verify-e2e", "v-e2e" гэж бичихэд ашиглана.
---
# verify-e2e (alias: `v-e2e`)

**Зорилго:** Mock-гүйгээр бүтэн урсгал ажиллаж байгааг нотлох (DEV орчин).

## Алхам
| # | Алхам | `.env` |
|---|---|---|
| 1 | Resource нэг нэгээр hybrid | `VITE_API_MODE=hybrid`, `VITE_API_REAL=orders` → `orders,users` … |
| 2 | Resource бүрийн дараа холбогдох UX flow-ийг шалгах | |
| 3 | Бүгд real | `VITE_API_MODE=real` |
| 4 | Бүх flow (`docs/spec/ux.md`) | |
| 5 | E2E тест (Playwright г.м) — гол flow бүрт 1 | |

## Анхаарах (demo-д харагдаагүй асуудлууд)
- CORS, cookie/token, header
- Бодит latency, timeout
- Seed data ↔ demo JSON зөрүү
- Pagination, sort-ийн BE хэрэгжүүлэлт
- Огноо/timezone, мөнгөний формат

## Гаралт
Flow бүрээр ✓/✗ + нотолгоо (screenshot, тестийн гаралт). ✗ бүр → `back <command>` санал.

## DoD (gate)
- [ ] Бүх flow real mode-д ✓
- [ ] E2E тест ✓
- [ ] `goal.md`-ийн MVP definition хангагдсан

## Дараа
DEV дууслаа → `ship-stage`.
