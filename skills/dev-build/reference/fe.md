# dev-build · FE component

> **Үндэс:** `dev-build/SKILL.md` · skill#1 `impl-fe-comp`-ээс

**Зорилго:** Нэг component-ийг бүрэн хийх. Component бүр contract, demo data, DB санааг **хамт** өсгөнө.

## Оролт
- `docs/tasks/fe.md` → тухайн task (acceptance)
- `docs/spec/ux.md` → component-ийн goal, props, states
- `docs/plan/contract.md`, `fe/src/contracts/`

## Talk (кодоос өмнө)
1. Props, state, event-ууд
2. Ямар endpoint дуудах вэ? Contract-д байхгүй/өөр талбар хэрэгтэй юу? → **contract өөрчлөлтийн санал**
3. Edge case: empty, loading, error, урт текст, олон мөр, permission
4. Нөлөөлөх файлууд
→ нэг мессежээр хэлээд шууд үргэлжлүүлнэ. Contract өөрчлөлтийг Changelog-д бичиж, хүн дараа харна.

## Do — 4 зүйлийг хамт
| # | Зүйл | Хаана |
|---|---|---|
| 1 | Component + story/test | `src/components/` эсвэл `src/pages/` |
| 2 | Contract өөрчлөлт (байвал) | `src/contracts/*.ts` + `docs/plan/contract.md` Changelog |
| 3 | Demo JSON + handler | `src/demo/data/`, `src/demo/handlers/` — ID, FK уялдаатай, ≥ 5 мөр, edge case мөр (урт нэр, null талбар) |
| 4 | DB санаа | `src/demo/DB_NOTES.md` — шинэ хүснэгт, холбоо, index-ийн санаа |

md5: бичихийн өмнө ба дараа.

## Verify
- [ ] `tsc`, lint ✓
- [ ] demo-data validate test ✓
- [ ] Task-ийн acceptance бүр ✓
- [ ] empty / loading / error гараар шалгасан (`?demo_error=`)
- [ ] Contract өөрчлөгдсөн бол — хамаарах өөр component-ууд эвдрээгүй
