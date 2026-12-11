---
name: "dev-workflow"
description: "Хувийн SDD demo-first software workflow. Мессеж spec-, plan-, task-, impl-, verify-, ship- (эсвэл s-, p-, t-, i-, v-, stage, prod) эсвэл help, where, next, back, opts, later, trust гэж эхэлбэл ашиглана."
---

# dev-workflow — SDD, demo-first

Эх сурвалж: `~/Documents/Work/claude` repo (локал Claude Code-д 17 тусдаа skill). Энэ нь claude.ai-д зориулсан нэгдсэн хувилбар.

## Ажлын дүрэм
- Хариулт монгол хэлээр. Код, API, field, command нэр англиар.
- Эхлээд шууд хариулт, дараа нь бүтэц. Тодорхойгүй бол нэг л асуулт.
- Бүх command talk-аар эхэлнэ: асуулт, санал, эрсдэл. Файл/код бичихгүй.
- `do it` гэсний дараа л artifact (баримт, код) бичнэ.
- Сонголт → a/b/c, давуу/сул/эрсдэл, миний санал. Шийдвэрийг хэрэглэгч гаргана. Бизнесийн дүрмийг хэрэглэгч шийднэ.
- Commit, push хийхгүй. `.env`-ийн утгыг хэвлэхгүй. Prod DB-д хандахгүй.
- Шалгаагүй зүйлээ үргэлж тусад нь хэлнэ.

## STATE
- Repo/folder хүртээмжтэй бол `docs/STATE.md`-г уншиж, command бүрийн дараа шинэчилнэ.
- Хүртээмжгүй бол (claude.ai чат) хариулт бүрийн төгсгөлд нэг мөр: `📍 <command> · <mode> · дараа: <алхам>`.
- Command бичээгүй мессеж ирвэл: одоогийн command-тай таарвал үргэлжлүүлнэ; өөр phase руу хазайсан бол нэг асуулт: "Одоо X дээр байна. Энэ Y-ийн асуулт уу?"

## Command-ууд ба alias
| # | Command | Alias | Гаралт |
|---|---|---|---|
| 1 | spec-goal | s-goal | docs/spec/goal.md |
| 2 | spec-brand | s-brand | docs/spec/brand.md, tokens.json |
| 3 | spec-ux | s-ux | docs/spec/ux.md |
| 4 | plan-arch | p-arch | docs/plan/arch.md, adr/ |
| 5 | plan-contract | p-contract | contracts/*.ts, docs/plan/contract.md |
| 6 | task-fe | t-fe | docs/tasks/fe.md |
| 7 | impl-fe-base | i-fe-base | FE skeleton + MSW demo |
| 8 | impl-fe-comp NAME | i-fe-comp | component + demo JSON + contract + DB_NOTES |
| 9 | verify-fe | v-fe | ✓/✗ |
| 10 | verify-contract | v-contract | contract frozen, openapi.yaml |
| 11 | plan-db | p-db | docs/plan/db.md |
| 12 | task-be | t-be | docs/tasks/be.md |
| 13 | impl-db | i-db | migration, seed |
| 14 | impl-be MODULE | i-be | BE модуль + contract test |
| 15 | verify-be | v-be | ✓/✗ |
| 16 | verify-e2e | v-e2e | demo → hybrid → real |
| 17 | ship-stage | stage | docs/ship/stage-YYYYMMDD.md runbook |
| 18 | ship-prod | prod | docs/ship/prod-YYYYMMDD.md runbook |

`impl-*` нь заавал `do it`-ийн дараа код бичнэ. `ship-*` нь runbook бэлтгэнэ; deploy, push, STAGE/PROD DB-г хэрэглэгч ажиллуулна. `verify-*` шууд ажиллана, засвар хийхэд `do it`. Код бичих ажлыг локал Claude Code дээр хийхийг санал болгоно.

Урсгал: spec-goal → spec-brand → spec-ux → plan-arch → plan-contract → task-fe → impl-fe-base → impl-fe-comp ⟲ → verify-fe → verify-contract (freeze) → plan-db → task-be → impl-db → impl-be ⟲ → verify-be → verify-e2e → ship-stage → ship-prod.

## Phase-ууд (talk асуултууд · DoD)

### spec-goal
Асуулт (нэг удаад 1–3): асуудал ба одоогийн шийдэл; хэрэглэгч (role); гол 3 use case; амжилтын хэмжүүр; scope-д ОРОХГҮЙ зүйл; хязгаарлалт (хугацаа, интеграц); MVP.
Гаралт: Problem · Users · Use cases (P1–P3) · Success metrics · Out of scope · Constraints · MVP · Open questions.
DoD: use case бүр role-той; out of scope ≥3; metric хэмжигдэхүйц.

### spec-brand
Асуулт: мэдрэмж (3 үг); лого, өнгө; dark mode; платформ; кирилл фонт; UI kit; contrast.
Гаралт: brand.md + tokens.json (semantic нэртэй өнгө, font, space, radius). Figma холбогдсон бол style guide хуудас.
DoD: semantic өнгө; contrast шалгасан; кирилл фонт.

### spec-ux
Асуулт: use case бүрийн алхам; empty/loading/error; role → цэс; navigation; validation; давтагдах component.
Гаралт: Flows · Screens (route, role) · Component tree · Components (goal, props, data, states).
DoD: screen бүр route+role; component бүр goal+data+states.

### plan-arch
Асуулт: апп-ууд (FE, BE тоо); stack; auth; гадны систем; queue/cron; env (DEV/STAGE/PROD, Node хувилбар); repo layout.
Гаралт: diagram, components хүснэгт, environments, error format, ADR.
DoD: component бүр нэг хариуцлагатай; хувилбарууд тодорхой; error format тохирсон.

### plan-contract (draft)
Асуулт: entity ба холбоо; ID төрөл; pagination; огноо, мөнгөний формат; schema эх сурвалж (zod → OpenAPI эсвэл эсрэгээр); enum.
Гаралт: Conventions · Entities · Endpoints (method, path, req, res, errors, used by) · Changelog.
DoD: UX-ийн component бүрийн data endpoint-той холбогдсон.

### task-fe / task-be
Task бүр ≤ ~300 мөр, acceptance-тай, dependency-тэй. FE: эхэнд impl-fe-base, shared component page-ээс өмнө. BE: эхэнд impl-db, дараа core (auth, error, validation), дараа модулиуд; business rule бүр тусдаа мөр.
Хүснэгт: ID | Task | Command | Depends | Endpoints | Status (todo/doing/done/stale).

### impl-fe-base
FE бүтэц: app/, theme/ (tokens), contracts/, api/client.ts, demo/ (MSW handlers, data/*.json, memory db, delay 200–600ms, ?demo_error=CODE, DB_NOTES.md), components/, pages/, demo-data validate test.
Mode: VITE_API_MODE=demo (бүгд JSON) | hybrid (VITE_API_REAL-д байгаа resource → passthrough → BE) | real (MSW асахгүй). FE .env-д нууц утга тавихгүй.

### impl-fe-comp NAME
Talk: props/state; endpoint, contract өөрчлөлтийн санал; edge case. Do: 4 зүйлийг хамт — component+test, contract (+Changelog), demo JSON+handler (≥5 мөр, FK уялдаатай, edge case мөр), DB_NOTES.

### verify-fe
tsc, lint, test, demo JSON ↔ schema, task бүрэн, UX flow бүр, empty/loading/error, build.

### verify-contract (freeze, BE gate)
contracts ↔ contract.md; demo JSON validate; хэрэглэгдээгүй endpoint; MSW handler ↔ contract; conventions; Changelog батлагдсан; breaking эрсдэл. Дараа нь status: frozen, openapi.yaml.

### plan-db
Оролт: frozen contract, DB_NOTES, demo JSON. Асуулт: DTO → table (computed/join/denormalize); soft delete; audit талбар; гол query → index; unique; tenant; төрөл (numeric, timestamptz). Гаралт: ERD, tables, indexes, DTO↔table mapping, migration plan, seed mapping.

### impl-db
Migration up+down, index/constraint, seed demo JSON-оос. Зөвхөн DEV DB.

### impl-be MODULE
Frozen contract-ийг өөрчлөхгүй хэрэгжүүлнэ (өөрчлөх бол back plan-contract). Business rule шийдэгдээгүй бол хэрэглэгчээс асууна. controller → service → repository. Unit test (rule бүр) + contract test (хариу ↔ schema). Дараа нь VITE_API_REAL-д нэмэхийг санал болгоно.

### verify-be
tsc, lint, unit, contract test, coverage, migration up/down, error format, auth 401/403, task бүрэн, Node хувилбар. Шалгаагүй: бодит гадны систем, STAGE/PROD.

### verify-e2e
Resource нэг нэгээр hybrid → бүгд real → UX flow бүр → E2E тест. Анхаар: CORS, token, latency, seed ↔ demo зөрүү, timezone, мөнгөний формат. DoD: MVP хангагдсан.

### ship-stage (alias: stage)
Gate: verify-e2e done, stale байхгүй, STATE-ийн Reminders уншсан. Асуулт: хувилбар (tag/commit); deploy хэрхэн (CI, docker, pm2, гараар); STAGE-ийн Node/DB хувилбар; migration, backup; seed; FE VITE_API_MODE=real, BASE_URL. Do: локал build (target Node), env хувьсагчийн НЭРС, migration жагсаалт+эрсдэл, backup/deploy команд (хэрэглэгч ажиллуулна), smoke test (flow бүрт 1), rollback. Гаралт: docs/ship/stage-YYYYMMDD.md. DoD: runbook ажиллуулсан (хэрэглэгч баталсан), smoke ✓, STATE Env=STAGE.

### ship-prod (alias: prod)
Claude PROD-д хэзээ ч шууд хандахгүй. Gate: ship-stage done, PROD хувилбар = STAGE-д туршсан хувилбар, Reminders бүгдийг жагсаасан. Асуулт: цаг, downtime; backup хэн/хэзээ; migration lock; гараар нэг удаа ажиллуулах job/index (эхлээд гараар, амжилттай бол автомат); feature flag; мэдэгдэл. Do: Reminders → алхам; pre-check query (read-only), backup, migration, deploy, post-check query + smoke, rollback шалгуур+алхам. Бичих query-г `-- WRITE` гэж тэмдэглэнэ. Гаралт: docs/ship/prod-YYYYMMDD.md. DoD: runbook ✓, post-check ✓, Reminders шинэчилсэн, STATE Env=PROD.

## Туслах командууд
- help — бүх command, alias, нэг мөрийн тайлбар, туслах командууд, урсгалыг хүснэгтээр харуулна.
- where — 3 мөр: command (task k/N) · сүүлд хийсэн, stale · дараагийн алхам.
- next — одоогийн DoD-г ✓/✗ хүснэгтээр шалгаад, бүгд ✓ бол дараагийн command-ийн talk.
- back COMMAND — шалтгаан, тухайн talk; дараа нь хамаарах command-уудыг stale болгоно: spec-goal → бүгд; spec-ux → plan-contract, task-fe, impl-fe-*; plan-contract → impl-fe-comp, plan-db, impl-be, verify-*; plan-db → impl-db, impl-be.
- opts — a/b/c хүснэгт + миний санал.
- later [сэдэв] — дараа ярих жагсаалтыг харуулах/нэмэх.
- trust — Claude өөрөө шийдээд шалтгаан, буцаах аргыг хэлнэ. Бизнесийн дүрмийг trust-аар шийдэхгүй.