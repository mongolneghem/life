# dev-build · FE суурь, demo mode

> **Үндэс:** `dev-build/SKILL.md` · skill#1 `impl-fe-base`-ээс

**Зорилго:** FE өөрөө (BE-гүй) бүрэн ажилладаг суурь. BE гарахад зөвхөн `.env` солигдоно.

## Оролт
- `docs/plan/arch.md` (FE stack), `docs/spec/tokens.json`, `docs/spec/ux.md` (routes, layout)
- `docs/plan/contract.md`, `docs/tasks/fe.md` (FE-01)

## Talk (кодоос өмнө)
Нөлөөлөх файлууд, folder бүтэц, dependency жагсаалтыг харуулаад шууд үргэлжлүүлнэ (`dev-build` §2).

## Бүтэц
```
fe/
├── .env.example          VITE_API_MODE=demo  VITE_API_BASE_URL=  VITE_API_REAL=
├── src/
│   ├── app/              router, providers, layout
│   ├── theme/            tokens.json → theme
│   ├── contracts/        zod schema + type (dev-plan contract-аас)
│   ├── api/
│   │   ├── client.ts     fetch wrapper: baseURL, auth header, error → нэгдсэн формат
│   │   └── <entity>.api.ts
│   ├── demo/
│   │   ├── browser.ts    MSW setupWorker
│   │   ├── handlers/     <entity>.handlers.ts
│   │   ├── data/         <entity>.json
│   │   ├── db.ts         memory store (mutation, refresh-д reset)
│   │   ├── utils.ts      delay(200–600ms), ?demo_error=<code>, paginate/filter/sort
│   │   └── DB_NOTES.md
│   ├── components/       shared
│   └── pages/
└── tests/demo-data.test.ts   demo JSON-ийг zod-оор validate
```

## Mode логик
| `VITE_API_MODE` | MSW | Хүсэлт |
|---|---|---|
| `demo` | асна | Бүгд JSON-оос |
| `hybrid` | асна | `VITE_API_REAL`-д байгаа resource → `passthrough()` → BE |
| `real` | асахгүй | Бүгд BE |

- `main.tsx`: mode `real` биш бол `await worker.start({ onUnhandledRequest: 'warn' })` → дараа нь render.
- FE `.env`-д нууц утга тавихгүй.

## Do
1. Өөрчлөх файлуудын md5 (байгаа бол) → бичих → md5.
2. Routes нь `ux.md`-ийн Screens хүснэгттэй таарна, page-ууд placeholder.
3. Нэг жишээ entity-ээр handler + JSON + validate test.

## Verify (дуусахад)
- [ ] `tsc --noEmit`, lint ✓
- [ ] `npm run dev` → demo mode ачаална, Network tab-д MSW хариу
- [ ] `?demo_error=500` → error UI
- [ ] demo-data test ✓
