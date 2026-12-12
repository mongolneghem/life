# dev-review · E2E шалгалт

> **Үндэс:** `dev-review/SKILL.md` · skill#1 `verify-e2e`-ээс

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
Flow бүрээр ✓/✗ + нотолгоо (screenshot, тестийн гаралт). ✗ бүр → `back <алхам>` санал.

## DoD (gate)
- [ ] Бүх flow real mode-д ✓
- [ ] E2E тест ✓
- [ ] `goal.md`-ийн MVP definition хангагдсан
