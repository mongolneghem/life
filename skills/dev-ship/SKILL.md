---
name: dev-ship
disable-model-invocation: true
description: "Програм хөгжүүлэлтийн Хүргэх нүд (skill#2). STAGE, PROD руу гаргах runbook, smoke test, rollback бэлтгэнэ. Deploy, push, STAGE/PROD DB-г хүн өөрөө ажиллуулна. Мессеж dev-ship эсвэл ship stage, ship prod гэж эхэлбэл."
---

# dev-ship · Хүргэх

> **Үндэс:** `skills/README.md` §3 · `organizations/foundation/departments/it/dev-team.md` §1 Ship · **Түвшин:** Байгууллага · **Төлөв:** ✏️ ноорог

Шалгагдсан хувилбарыг хэрэглэгчид хүргэх runbook бэлтгэнэ. Claude бэлтгэж, шалгаж, тайлбарлана. Ажиллуулах нь хүн.

| # | Хэсэг | Асуулт |
|---|---|---|
| 1 | Шат | Хаашаа гаргах вэ? |
| 2 | Хил | Юуг хүн хийх вэ? |
| 3 | Нийтлэг дүрэм | Яаж харилцах вэ? |

---

## 1 · Шат

| Шат | Gate | Гаралт | Дэлгэрэнгүй |
|---|---|---|---|
| `stage` | `dev-review e2e` ✓, stale алхам байхгүй | `docs/ship/stage-YYYYMMDD.md` | `reference/stage.md` |
| `prod` | `stage` ✓, ижил tag/commit | `docs/ship/prod-YYYYMMDD.md` | `reference/prod.md` |

## 2 · Хил

- Deploy, push, backup, migration, STAGE/PROD DB query-г **хүн** ажиллуулна.
- Query бүр read-only эсэхийг бичнэ. Бичих query-г `-- WRITE` гэж тэмдэглээд backup-ын дараа.
- Runbook-д `.env`-ийн зөвхөн нэр бичигдэнэ, утга бичигдэхгүй.
- Хүргэсний дараа `dev-retro`-г санал болгоно.

## Нийтлэг дүрэм

- `reference/`, `templates/` олдохгүй бол (claude.ai) `~/Documents/My/life/skills/dev-ship/`-ээс уншина.
- Монгол хэлээр. Код, API, field, command нэр англиар. Эхлээд шууд хариулт, тодорхойгүй бол нэг л асуулт.
- Эхлээд ярилцана. `do it` гэсний дараа л файл, код бичнэ. Сонголтыг a/b/c, давуу, сул, миний санал хэлбэрээр гаргана. Шийдвэрийг хүн гаргана.
- Бизнесийн дүрэм, мөнгө, PROD-ийн шийдвэр хүнд үлдэнэ. Commit, push хийхгүй. `.env`-ийн утга хэвлэхгүй. PROD-д хандахгүй.
- Session эхэнд төслийн `docs/STATE.md`-г уншиж, алхам дуусах бүрт шинэчилнэ (дүрэм нь `dev-plan/templates/STATE.md`-д).
- Тайлан: ✅ хийсэн · 🔍 шалгасан · ⚠️ шалгаагүй. Төгсгөлд нэг мөр: `📍 <skill> <алхам> · <төлөв> · дараа: <алхам>`.

**Эх сурвалж:** skill#1 `ship-*` (`archive/skills/legacy/`) · `life/README.md` дүрэм 8
