---
name: dev-plan
description: "Програм хөгжүүлэлтийн Төлөвлөх нүд (skill#2). Төсөл, feature-ийн зорилго, brand, UX, архитектур, contract, DB төлөвлөгөө, FE/BE даалгаврын жагсаалт гаргахад ашиглана. Мессеж dev-plan эсвэл plan goal, plan ux, plan arch, plan contract, plan db, plan tasks гэж эхэлбэл."
---

# dev-plan · Төлөвлөх

> **Үндэс:** `skills/README.md` §3 · `organizations/foundation/departments/it/dev-team.md` §1 Lead · **Түвшин:** Байгууллага · **Төлөв:** ✏️ ноорог

Юуг, яагаад, яаж хийхээ шийдэж, Хэрэгжүүлэх нүдэнд бие даасан даалгавар болгон өгнө. Онолд Ухамсарлах (юу хүсэв) ба Төлөвлөх (юу хийх) нэг нүдэнд оршдог (`life-theory.md` §3).

| # | Хэсэг | Асуулт |
|---|---|---|
| 1 | Алхам | Ямар дарааллаар төлөвлөх вэ? |
| 2 | Demo-first | Хоёр давталт яаж явах вэ? |
| 3 | Даалгаврын дүрэм | Ажлыг яаж хуваах вэ? |
| 4 | Нийтлэг дүрэм | Яаж харилцах вэ? |

---

## 1 · Алхам

| # | Алхам | Гаралт | Дэлгэрэнгүй |
|---|---|---|---|
| 1 | `goal` | `docs/spec/goal.md` | `reference/goal.md` |
| 2 | `brand` (UI-тэй бол) | `docs/spec/brand.md`, `tokens.json` | `reference/brand.md` |
| 3 | `ux` | `docs/spec/ux.md` | `reference/ux.md` |
| 4 | `arch` | `docs/plan/arch.md`, `docs/plan/adr/` | `reference/arch.md` |
| 5 | `contract` (draft) | `docs/plan/contract.md`, `contracts/*.ts` | `reference/contract.md` |
| 6 | `tasks fe` | `docs/tasks/fe.md` | `reference/tasks-fe.md` |
| 7 | `db` (contract frozen-ийн дараа) | `docs/plan/db.md` | `reference/db.md` |
| 8 | `tasks be` | `docs/tasks/be.md` | `reference/tasks-be.md` |

Алхам бүрт тухайн `reference/` файлыг уншиж, асуултыг нэг удаад 1–3-аар асууна. `do it`-ийн дараа гаралтыг бичиж, DoD-оо шалгана. `goal`, `arch`, `tasks fe`, `tasks be`-ийн дараа `dev-review plan`-аар тусдаа контекстод шүүлгэнэ.

## 2 · Demo-first

| Давталт | Төлөвлөх | Хэрэгжүүлэх | Шалгалт |
|---|---|---|---|
| **1 · FE demo** | алхам 1–6, `dev-review plan` | `dev-build fe-base`, `dev-build fe` | `dev-review fe` → `dev-review contract` (freeze) |
| **2 · BE real** | алхам 7–8, `dev-review plan` | `dev-build db`, `dev-build be` | `dev-review be` → `dev-review e2e` |

Дараа нь `dev-ship stage` → `dev-ship prod` → `dev-retro`.

**Нэр, утга**

- **Contract freeze:** frozen болохоос өмнө BE код бичихгүй. Demo JSON нь FE-ийн data, BE-ийн contract test-ийн жишээ, DB seed гурвын нэг эх.
- **Stale:** өмнөх алхам өөрчлөгдвөл хамаарах алхмууд `stale` болно (`templates/STATE.md`).

## 3 · Даалгаврын дүрэм

| # | Дүрэм |
|---|---|
| 1 | **Нэг контекст:** даалгавар бүр нэг component, нэг BE модуль эсвэл нэг migration. Үе шатаар хуваахгүй. ≤ ~300 мөр код |
| 2 | **Тест дотроо:** даалгавар бүр acceptance шалгууртай, тестийг Builder өөрөө бичнэ |
| 3 | **Дараалал:** shared component page-ээс өмнө, cross-cutting (auth, error, validation) модулиас өмнө. Dependency цикл байхгүй |
| 4 | **Нэг файл, нэг эзэн:** зэрэг явах даалгаврууд нэг файлд хүрэхгүй |
| 5 | **Бизнесийн дүрэм:** шийдэгдээгүй дүрмийг STATE-ийн Later-т бичиж, хүнээс асууна |

## Нийтлэг дүрэм

- `reference/`, `templates/` олдохгүй бол (claude.ai) `~/Documents/My/life/skills/dev-plan/`-ээс уншина.
- Монгол хэлээр. Код, API, field, command нэр англиар. Эхлээд шууд хариулт, тодорхойгүй бол нэг л асуулт.
- Эхлээд ярилцана. `do it` гэсний дараа л файл, код бичнэ. Сонголтыг a/b/c, давуу, сул, миний санал хэлбэрээр гаргана. Шийдвэрийг хүн гаргана.
- Бизнесийн дүрэм, мөнгө, PROD-ийн шийдвэр хүнд үлдэнэ. Commit, push хийхгүй. `.env`-ийн утга хэвлэхгүй. PROD-д хандахгүй.
- Session эхэнд төслийн `docs/STATE.md`-г уншиж, алхам дуусах бүрт шинэчилнэ (дүрэм нь `dev-plan/templates/STATE.md`-д).
- Тайлан: ✅ хийсэн · 🔍 шалгасан · ⚠️ шалгаагүй. Төгсгөлд нэг мөр: `📍 <skill> <алхам> · <төлөв> · дараа: <алхам>`.

**Эх сурвалж:** skill#1 `spec-*`, `plan-*`, `task-*` (`archive/skills/legacy/`) · `dev-team.md` §1
