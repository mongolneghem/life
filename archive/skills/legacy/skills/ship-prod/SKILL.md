---
name: ship-prod
description: PROD орчин руу гаргах — STAGE-д батлагдсан хувилбарын runbook, backup, migration, prod-д ажиллуулах query, smoke test, rollback, сануулга. Хэрэглэгч "ship-prod", "prod" гэж дуудсан үед л.
disable-model-invocation: true
---
# ship-prod (alias: `prod`)

**Зорилго:** STAGE-д батлагдсан **яг ижил** хувилбарыг PROD руу гаргах runbook.
Claude PROD-д **хэзээ ч** шууд хандахгүй: deploy, push, DB query-г бүгдийг хэрэглэгч ажиллуулна. Claude зөвхөн бэлтгэж, шалгаж, тайлбарлана.

## Gate (эхлэхээс өмнө)
- [ ] `ship-stage` done, smoke test ✓
- [ ] PROD-д гаргах хувилбар = STAGE-д туршсан хувилбар (tag/commit таарна)
- [ ] `docs/STATE.md` → **Reminders** бүгдийг жагсааж харуулсан (unique index, гараар ажиллуулах job, feature flag г.м)

## Talk — асуултууд
1. Гаргах цаг (ачаалал багатай үе)? Downtime зөвшөөрөгдөх үү?
2. Backup: DB snapshot хэн, хэзээ авах вэ?
3. Migration урт хугацаатай эсвэл lock авах уу? → тусад нь эсвэл online аргаар?
4. Гараар нэг удаа ажиллуулах зүйлс (job, script, index) байгаа юу? Эхлээд гараар туршаад, амжилттай бол автомат болгох уу?
5. Feature flag / config өөрчлөлт?
6. Хэн мэдэгдэл хүлээн авах вэ (баг, хэрэглэгчид)?

## Do (`do it`) — runbook бэлтгэх
| # | Алхам | Хэн |
|---|---|---|
| 1 | Reminders → runbook-ийн алхам болгох | Claude |
| 2 | Pre-check query (read-only): давхардал, null, тоо — prod DB-д ажиллуулах | Claude бичнэ, хэрэглэгч ажиллуулна |
| 3 | Backup | Хэрэглэгч |
| 4 | Migration (дараалал, хүлээгдэх хугацаа) | Хэрэглэгч |
| 5 | Deploy | Хэрэглэгч |
| 6 | Post-check query + smoke test | Claude бичнэ, хэрэглэгч ажиллуулна |
| 7 | Гараар ажиллуулах job → үр дүн шалгах → амжилттай бол автомат болгох | Хэрэглэгч |
| 8 | Rollback: хэзээ (шалгуур), яаж (команд), migration `down` аюулгүй юу | Claude бэлтгэнэ |

## Гаралт — `docs/ship/prod-YYYYMMDD.md`
```markdown
# Ship PROD — <version> (STAGE: <date>)
## Gate ✓/✗
## Reminders → алхам
## Pre-check queries (read-only)
## Runbook (1..N)
## Post-check queries + smoke test
## Rollback (trigger шалгуур + алхам)
## Result (хэрэглэгч бөглөнө)
```

## DoD
- [ ] Runbook бүрэн ажиллуулагдсан (хэрэглэгч баталсан)
- [ ] Post-check ✓
- [ ] Reminders-аас биелсэнийг STATE-ээс хассан, үлдсэнийг тэмдэглэсэн
- [ ] STATE: Env = PROD, ship-prod done, Log мөр

## Аюулгүй байдал
- Query бүр read-only эсэхийг тодорхой бичнэ. Бичих query бол `-- WRITE` гэж тэмдэглээд backup-ын дараа.
- `.env`-ийн утга, нууц үгийг runbook-д бичихгүй — зөвхөн нэр.
