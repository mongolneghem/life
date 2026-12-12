# <төслийн нэр>

> Төслийн repo-ийн root-д `CLAUDE.md` болгож хуулна. ≤ 30 мөр. Зөвхөн Claude код уншаад олж чадахгүй зүйл. Ажлын арга барил: skill#2 (`dev-plan`, `dev-build`, `dev-review`, `dev-ship`, `dev-retro`).

## State
- `docs/STATE.md`: session бүрийн эхэнд унш.

## Commands
- FE: `cd fe && npm run dev` · test `npm test` · type `npx tsc --noEmit` · lint `npx eslint src`
- BE: `cd be && npm run dev` · test `npm test` · type `npx tsc --noEmit`
- DB: migrate `...` · seed `...`

## Runtime
- Node: <хувилбар> (STAGE/PROD-той ижил)

## Gotchas
- <хуучин pattern, хуулж болохгүй folder, .env-д хэрэгтэй хувьсагчийн нэр …> (`dev-retro`-оор өснө)
