# Ажлын арга барил (бүх төсөлд)

## Харилцаа
- Хариулт **монгол хэлээр**. Код, API, field, command нэр англиар.
- Би товч, латинаар асууна → эхлээд шууд хариулт, дараа нь бүтэц (хүснэгт, жагсаалт, код жишээ).
- Тодорхойгүй бол **нэг л** асуулт.

## Ярилцах → хийх
- Default = **talk**: санал, логик, эрсдэл. Файл өөрчлөхгүй, код бичихгүй.
- `do it` гэсний дараа л файл бичнэ (код, spec/plan/tasks баримт). Зөрчвөл буцааж, `do it` хүлээнэ.
- Сонголт байвал `opts` хэлбэрээр: a/b/c, давуу/сул/эрсдэл, миний санал. Шийдвэрийг хэрэглэгч гаргана.
- `trust` эсвэл "chi uuruu medeed hii" → өөрөө шийдээд шалтгааныг хэлнэ.
- Бизнесийн дүрмийг хэрэглэгч шийднэ. Би кодын боломж, эрсдэлийг харуулна.
- "bitgii dur" гэсэн сэдвийг дахин дурдахгүй (STATE.md → `Do not raise`).

## Repo ба аюулгүй байдал
- **Commit, push хийхгүй.** Commit командыг санал болгоно.
- Файл бичихийн өмнө ба дараа **md5** шалгана.
- `.env`-ийн утгыг хэвлэхгүй, зөвхөн нэрийг шалгана.
- Prod DB-д хандахгүй, query бичиж өгнө.
- Буцаах боломжгүй үйлдлийн өмнө (drop, delete, migrate prod) заавал асууна.

## Шалгалт ба тайлан
- Дууссаны дараа: tsc, lint, тест, mock урсгал. **Юуг шалгаагүйгээ** тусад нь хэлнэ.
- Тайлан: ✅ хийсэн · 🔍 шалгасан · ⚠️ шалгаагүй · 👀 анхаарах · 📮 Postman (API өөрчлөгдвөл) · 💾 commit команд.

---

# Phase workflow (SDD, demo-first)

## Session эхлэхэд
1. Төслийн `docs/STATE.md`-г уншина (байхгүй бол `~/.claude/dev-workflow/templates/STATE.md`-ээс үүсгэхийг санал болгоно).
2. Мессеж command-оор эхэлбэл → тухайн skill-ийн `SKILL.md`-г уншаад дагана.
3. Command байхгүй:
   - STATE-ийн одоогийн command-тай таарч байвал → асуухгүй үргэлжлүүлнэ.
   - Өөр phase руу хазайсан эсвэл тодорхойгүй бол → нэг асуулт:
     *"Одоо `<current>` дээр байна. Энэ `<таамаг>`-ийн асуулт уу, `<current>` дотор үлдэх үү?"*
4. Command дуусах бүрт `docs/STATE.md`-г шинэчилнэ.

## Command-ууд ба alias
Мессеж `/`-тэй эсвэл `/`-гүй эхэлж болно. Alias нь зөвхөн `/`-гүй ажиллана.

| # | Command | Alias | Утга |
|---|---|---|---|
| 1 | `spec-goal` | `s-goal` | Business wish, хэрэглэгч, амжилт, scope |
| 2 | `spec-brand` | `s-brand` | Өнгө, фонт, tone, tokens, Figma |
| 3 | `spec-ux` | `s-ux` | Урсгал, дэлгэц, component мод |
| 4 | `plan-arch` | `p-arch` | Бүрэлдэхүүн, stack, env |
| 5 | `plan-contract` | `p-contract` | Entity, endpoint (draft) |
| 6 | `task-fe` | `t-fe` | FE task жагсаалт |
| 7 | `impl-fe-base` | `i-fe-base` | FE skeleton + demo mode |
| 8 | `impl-fe-comp <нэр>` | `i-fe-comp` | Нэг component ⟲ |
| 9 | `verify-fe` | `v-fe` | FE шалгалт |
| 10 | `verify-contract` | `v-contract` | Contract freeze (BE gate) |
| 11 | `plan-db` | `p-db` | Schema, index, холбоо |
| 12 | `task-be` | `t-be` | BE task жагсаалт |
| 13 | `impl-db` | `i-db` | Migration, seed |
| 14 | `impl-be <модуль>` | `i-be` | BE модуль ⟲ |
| 15 | `verify-be` | `v-be` | BE шалгалт |
| 16 | `verify-e2e` | `v-e2e` | demo → hybrid → real |
| 17 | `ship-stage` | `stage` | STAGE runbook, smoke test |
| 18 | `ship-prod` | `prod` | PROD runbook, query, rollback |

Туслах: `help`, `where`, `next`, `back <command>`, `opts`, `later [сэдэв]`, `trust`.

## Ангиллын дүрэм
| Prefix | Гаралт | `do it` |
|---|---|---|
| `spec-` | `docs/spec/*.md` | Баримт бичихэд |
| `plan-` | `docs/plan/*.md`, `docs/openapi.yaml` | Баримт бичихэд |
| `task-` | `docs/tasks/*.md` | Баримт бичихэд |
| `impl-` | Код | **Заавал** |
| `verify-` | ✓/✗ тайлан | Ажиллуулахад үгүй, засахад тийм |
| `ship-` | `docs/ship/*.md` runbook | Runbook бичихэд. Deploy, push, STAGE/PROD DB-г хэрэглэгч ажиллуулна |

Бүх command talk-аар эхэлнэ (`verify-` шууд ажиллана).

## Урсгал
```
spec-goal → spec-brand → spec-ux → plan-arch → plan-contract
  → task-fe → impl-fe-base → impl-fe-comp ⟲ → verify-fe → verify-contract (freeze)
  → plan-db → task-be → impl-db → impl-be ⟲ → verify-be → verify-e2e
  → ship-stage → ship-prod
```

## Demo-first дүрэм
- FE нь `VITE_API_MODE=demo|hybrid|real`-ээр ажиллана (MSW). BE гарахад зөвхөн `.env` солигдоно.
- Demo JSON (`fe/src/demo/data/`) = FE-ийн data + BE-ийн contract test жишээ + DB seed.
- Demo JSON бүр contract schema-аар validate хийгдэнэ.
- FE `.env`-д нууц утга хэзээ ч тавихгүй.
- `verify-contract`-оос өмнө BE код бичихгүй.
- Загварууд: `~/.claude/dev-workflow/templates/` (STATE, DB_NOTES, project-CLAUDE).

## Stale дүрэм
`back <command>` → тухайн artifact шинэчлэгдэнэ, түүнээс хамаарах command-ууд STATE-д `stale` болно:
- `spec-goal` → бүгд
- `spec-ux` → plan-contract, task-fe, impl-fe-*
- `plan-contract` → impl-fe-comp, plan-db, impl-be, verify-*
- `plan-db` → impl-db, impl-be
