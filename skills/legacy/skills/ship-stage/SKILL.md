---
name: ship-stage
description: STAGE орчин руу гаргах — бэлтгэл шалгалт, env хувьсагчийн нэрс, migration, build, deploy runbook, smoke test, rollback. Хэрэглэгч "ship-stage", "stage" гэж дуудсан үед л.
disable-model-invocation: true
---
# ship-stage (alias: `stage`)

**Зорилго:** DEV-д `verify-e2e` давсан хувилбарыг STAGE руу аюулгүй гаргах **runbook** бэлтгэх, локал шалгалтуудыг ажиллуулах.
Claude deploy, push, STAGE DB-д бичих үйлдлийг **өөрөө хийхгүй** — командуудыг бэлтгэж өгнө, хэрэглэгч ажиллуулна.

## Gate (эхлэхээс өмнө)
- [ ] `verify-e2e` done (STATE)
- [ ] stale command байхгүй
- [ ] `docs/STATE.md` → Reminders хэсгийг уншсан

## Talk — асуултууд
1. Ямар хувилбар (tag, branch, commit) гаргах вэ?
2. STAGE хаана host-логддог, deploy хэрхэн хийгддэг (CI, docker, pm2, гараар)? → project CLAUDE.md-д байхгүй бол бичүүлэх
3. STAGE-ийн Node, DB хувилбар arch.md-тэй таарч байна уу?
4. Migration байгаа юу? Backup авах уу?
5. Seed/test data STAGE-д хэрэгтэй юу (demo JSON-оос)?
6. FE: `VITE_API_MODE=real`, `VITE_API_BASE_URL` = STAGE BE?

## Do (`do it`) — локал шалгалт + runbook
| # | Алхам | Хэн |
|---|---|---|
| 1 | Build: FE `npm run build`, BE build — target Node хувилбараар | Claude (локал) |
| 2 | Env: `.env.example` ↔ STAGE-д хэрэгтэй хувьсагчийн **нэрс** жагсаалт (утга биш) | Claude |
| 3 | Migration: шинэ migration-уудын жагсаалт, `up`/`down`, эрсдэл (lock, удаан index) | Claude |
| 4 | Backup команд | Хэрэглэгч ажиллуулна |
| 5 | Deploy команд (дараалалтай) | Хэрэглэгч ажиллуулна |
| 6 | Smoke test: гол flow бүрт 1 шалгалт (curl / browser алхам) | Claude бэлтгэнэ, хэрэглэгч эсвэл Claude (хандалт байвал, read-only) |
| 7 | Rollback: өмнөх хувилбар руу буцах + migration `down` | Бэлтгэнэ |

## Гаралт — `docs/ship/stage-YYYYMMDD.md`
```markdown
# Ship STAGE — <version>
## Gate ✓/✗
## Changes (FE / BE / DB)
## Env vars (нэрс): шинэ / өөрчлөгдсөн
## Migration list + risk
## Runbook (1..N, команд бүр)
## Smoke test (flow → шалгалт → хүлээгдэх үр дүн)
## Rollback
## Result (хэрэглэгч бөглөнө)
```

## DoD
- [ ] Runbook-ийн бүх алхам ажиллуулагдсан (хэрэглэгч баталсан)
- [ ] Smoke test ✓
- [ ] STATE: Env = STAGE, ship-stage done, Log мөр

## Дараа
STAGE дээр асуудал → `back <command>`. Тогтвортой бол `ship-prod`.
