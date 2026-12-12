---
name: plan-arch
description: SDD plan phase — системийн архитектур (FE, BE, DB, auth, queue), stack, env-үүд, ADR. "plan-arch", "p-arch" гэж бичихэд ашиглана.
---
# plan-arch (alias: `p-arch`)

**Зорилго:** Ямар бүрэлдэхүүн хэсэг, ямар технологи, хоорондоо яаж холбогдох вэ.

## Оролт
- `docs/spec/goal.md` (constraints), `docs/spec/ux.md`

## Talk — асуултууд
1. Апп-ууд: хэдэн FE (admin, client …), хэдэн BE (monolith / service)?
2. Stack: FE (React+Vite / Next), BE (Node/Nest/Express, Go …), DB (Postgres/Mongo)?
3. Auth: Keycloak, JWT, session? Role хаана хадгалагдах вэ?
4. Гадны систем: төлбөр, eBarimt, SMS, файл хадгалалт?
5. Async ажил: queue, cron хэрэгтэй юу?
6. Env: DEV / STAGE / PROD — хаана host хийх вэ? Node хувилбар?
7. Repo: monorepo (`fe/`, `be/`, `contracts/`) эсвэл тусдаа?

Сонголт бүрийг `opts` хэлбэрээр (a/b/c) гаргаж санал өгнө.

## Гаралт
- `docs/plan/arch.md`:
```markdown
# Architecture
## Diagram (mermaid)
## Components
| Name | Type | Stack | Responsibility | Talks to |
## Environments
| Env | Host | Node | DB | Note |
## Repo layout
## Cross-cutting: auth, logging, error format, i18n
```
- `docs/plan/adr/NNN-<title>.md` — чухал шийдвэр бүр (Context / Decision / Consequences)

## DoD (gate)
- [ ] Component бүр нэг хариуцлагатай
- [ ] Stack-ийн хувилбарууд тодорхой (Node major, DB major)
- [ ] Error response-ийн нэгдсэн формат тохирсон
- [ ] Чухал шийдвэр бүр ADR-тай

## Дараа
`next` → `plan-contract`.
