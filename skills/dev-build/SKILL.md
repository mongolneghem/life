---
name: dev-build
description: "Програм хөгжүүлэлтийн Хэрэгжүүлэх нүд (skill#2). Нэг контекстын код ба түүний тестийг бичнэ: FE суурь (demo mode), FE component, DB migration, seed, BE модуль. Мессеж dev-build эсвэл build fe-base, build fe <нэр>, build db, build be <модуль> гэж эхэлбэл."
---

# dev-build · Хэрэгжүүлэх

> **Үндэс:** `skills/README.md` §3 · `organizations/foundation/departments/it/dev-team.md` §1 Builder · **Түвшин:** Байгууллага · **Төлөв:** ✏️ ноорог

`dev-plan`-ий нэг даалгаврыг код болгож, өөрийн тестээр шалгаад `dev-review` руу өгнө. Нэг удаад нэг контекст.

| # | Хэсэг | Асуулт |
|---|---|---|
| 1 | Контекст | Юуг хэрэгжүүлэх вэ? |
| 2 | Урсгал | Нэг даалгаврыг яаж хийх вэ? |
| 3 | Дууссан шалгуур | Хэзээ Reviewer-т өгөх вэ? |
| 4 | Нийтлэг дүрэм | Яаж харилцах вэ? |

---

## 1 · Контекст

| Контекст | Нөхцөл | Дэлгэрэнгүй |
|---|---|---|
| `fe-base` | `docs/tasks/fe.md`-ийн FE-01 | `reference/fe-base.md` |
| `fe <нэр>` | Тухайн component-ийн даалгавар | `reference/fe.md` |
| `db` | Contract frozen, `docs/plan/db.md` бэлэн | `reference/db.md` |
| `be <модуль>` | Contract frozen, migration бэлэн | `reference/be.md` |

## 2 · Урсгал

| # | Алхам |
|---|---|
| 1 | Даалгавар, acceptance, contract-ийг уншина. Contract frozen биш бол `db`, `be`-г эхлүүлэхгүй |
| 2 | **Talk:** нөлөөлөх файлууд, edge case, contract өөрчлөлтийн санал. `do it` хүлээнэ |
| 3 | **Do:** код ба тест хамт. FE component бол contract, demo JSON, `DB_NOTES.md`-г хамт өсгөнө (`templates/DB_NOTES.md`). Файл бичихийн өмнө ба дараа md5 |
| 4 | **Өөрийн шалгалт:** `reference/`-ийн Verify жагсаалт |
| 5 | Даалгаврыг `review` төлөвт шилжүүлж, `dev-review`-д өгнө |

## 3 · Дууссан шалгуур

- Tsc, lint, тухайн даалгаврын тест бүгд ✓. Acceptance бүр ✓.
- ⚠️ Шалгаагүй зүйлийг (бодит гадны систем, STAGE/PROD) тайланд заавал бичнэ.
- **Гацах хязгаар:** нэг даалгавар дээр 3 давталт гацвал зогсоод хүнд мэдэгдэнэ (`dev-team.md` §4).
- Зөвхөн local/DEV DB. STAGE/PROD-д хүрэхгүй.

## Нийтлэг дүрэм

- `reference/`, `templates/` олдохгүй бол (claude.ai) `~/Documents/My/life/skills/dev-build/`-ээс уншина.
- Монгол хэлээр. Код, API, field, command нэр англиар. Эхлээд шууд хариулт, тодорхойгүй бол нэг л асуулт.
- Эхлээд ярилцана. `do it` гэсний дараа л файл, код бичнэ. Сонголтыг a/b/c, давуу, сул, миний санал хэлбэрээр гаргана. Шийдвэрийг хүн гаргана.
- Бизнесийн дүрэм, мөнгө, PROD-ийн шийдвэр хүнд үлдэнэ. Commit, push хийхгүй. `.env`-ийн утга хэвлэхгүй. PROD-д хандахгүй.
- Session эхэнд төслийн `docs/STATE.md`-г уншиж, алхам дуусах бүрт шинэчилнэ (дүрэм нь `dev-plan/templates/STATE.md`-д).
- Тайлан: ✅ хийсэн · 🔍 шалгасан · ⚠️ шалгаагүй. Төгсгөлд нэг мөр: `📍 <skill> <алхам> · <төлөв> · дараа: <алхам>`.

**Эх сурвалж:** skill#1 `impl-*` (`archive/skills/legacy/`) · `dev-team.md` §1, §4
