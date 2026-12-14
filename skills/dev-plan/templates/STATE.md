# STATE · <төслийн нэр>

> Claude session бүрийн эхэнд уншина, алхам дуусах бүрт шинэчилнэ. skill#2: `dev-plan` → `dev-build` → `dev-review` → `dev-ship` → `dev-retro`.

## Now
- **Алхам:** dev-plan goal
- **Env:** DEV
- **Contract:** draft
- **FE mode:** demo   <!-- demo | hybrid (VITE_API_REAL=...) | real -->

## Progress
| Нүд | Алхам | Status | Note |
|---|---|---|---|
| Төлөвлөх | dev-plan goal · brand · ux · arch · contract · tasks fe | todo | |
| Хэрэгжүүлэх | dev-build fe-base · fe | todo | 0/0 |
| Шалгалт | dev-review fe · contract (freeze) | todo | |
| Төлөвлөх | dev-plan db · tasks be | todo | |
| Хэрэгжүүлэх | dev-build db · be | todo | 0/0 |
| Шалгалт | dev-review be · e2e | todo | |
| Хүргэх | dev-ship stage · prod | todo | |
| Суралцах | dev-retro | todo | |

Status: `todo | doing | review | done | stale`

## Удирдах үгс
- **where:** `📍 <алхам> · <төлөв> · дараа: <алхам>` мөрийг гаргана.
- **next:** одоогийн алхмын DoD-г ✓/✗-ээр шалгаад, бүгд ✓ бол дараагийн алхмыг Now-д тавина.
- **back <алхам>:** шалтгааныг Log-д бичээд тухайн алхамд буцна. Хамаарах алхмууд `stale` болно:
  - `goal` → бүгд
  - `ux` → contract, tasks fe, dev-build fe
  - `contract` → dev-build fe, db, dev-build be, dev-review
  - `db` → dev-build db, dev-build be
- **later [сэдэв]:** Later-т нэмнэ. **trust:** Claude шийдэж, шалтгаан, буцаах аргыг Decisions-д `(trust)` гэж бичнэ. Бизнесийн дүрмийг trust-аар шийдэхгүй.

## Decisions
| Огноо | Шийдвэр | Хэн | Хаана |
|---|---|---|---|

## Later
<!-- Дараа: шинэ санаа нэг мөрөөр. Одоогийн алхмыг таслахгүй (dev-plan §4) -->
| # | Сэдэв | Төлөв |
|---|---|---|

## Do not raise
<!-- "bitgii dur" гэсэн сэдвүүд -->

## Reminders (dev-ship)
- [ ]

## Log
- YYYY-MM-DD — STATE үүсгэв
