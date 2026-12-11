---
name: impl-be
description: SDD implement — нэг BE модуль (endpoint, business logic, validation, contract test). Хэрэглэгч "impl-be <модуль>", "i-be <модуль>" гэж дуудсан үед л.
disable-model-invocation: true
---
# impl-be <модуль> (alias: `i-be`)

**Зорилго:** Frozen contract-ийг яг хэрэгжүүлэх. Contract өөрчлөхгүй — хэрэгтэй бол `back plan-contract`.

## Оролт
- `docs/plan/contract.md` (**frozen**) — үгүй бол зогсоод `verify-contract` санал болгоно
- `docs/plan/db.md`, `docs/tasks/be.md` (тухайн task, business rules)
- `fe/src/demo/data/*.json` (тестийн жишээ)

## Talk (кодоос өмнө)
1. Business rule бүр — шийдэгдсэн үү? Шийдэгдээгүйг хэрэглэгчээс асууна (Claude шийдэхгүй).
2. Validation: request schema (contract-ийн zod/OpenAPI-ийг дахин ашиглах)
3. Transaction, concurrency, idempotency хэрэгтэй юу?
4. Алдааны кодууд (contract-ийн Errors багана)
5. Нөлөөлөх файлууд
→ `do it`.

## Do (`do it`)
- Layer: route/controller → service (business rule) → repository (DB).
- Request validate → contract schema. Response → contract schema-тай таарна.
- Unit test: business rule бүр. Contract test: endpoint бүрийн хариуг schema-аар шалгана, demo JSON-ийг жишээ болгоно.
- md5: өмнө ба дараа.
- Node хувилбар arch.md-тэй нийцэнэ.

## Verify
- [ ] `tsc`, lint ✓
- [ ] Unit test ✓, contract test ✓
- [ ] Mock (гадны service) урсгал ✓
- [ ] ⚠️ Шалгаагүй: бодит гадны систем, STAGE/PROD DB — тайланд заавал бичнэ
- [ ] API өөрчлөлт → Postman path + body текстээр

## Дараа
Task → done. FE `.env`: `VITE_API_REAL`-д энэ resource-ийг нэмэхийг санал болгоно (hybrid).
Бүгд done → `verify-be`.
