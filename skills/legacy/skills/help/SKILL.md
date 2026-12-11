---
name: help
description: Dev workflow-ийн бүх command, alias, нэг мөрийн тайлбар, урсгалыг харуулна. Хэрэглэгч "help" гэж бичихэд ашиглана.
---
# help

Доорх жагсаалтыг **яг энэ хэлбэрээр** харуулна. `docs/STATE.md` байвал одоогийн command-ийн мөрийг 📍-ээр тэмдэглэнэ.

## Phase command-ууд
| # | Command | Alias | Утга |
|---|---|---|---|
| 1 | `spec-goal` | `s-goal` | Business wish, хэрэглэгч, use case, scope |
| 2 | `spec-brand` | `s-brand` | Өнгө, фонт, tone, tokens, Figma |
| 3 | `spec-ux` | `s-ux` | Урсгал, дэлгэц, component мод |
| 4 | `plan-arch` | `p-arch` | Бүрэлдэхүүн, stack, env, ADR |
| 5 | `plan-contract` | `p-contract` | Entity, endpoint (draft) |
| 6 | `task-fe` | `t-fe` | FE task жагсаалт |
| 7 | `impl-fe-base` | `i-fe-base` | FE skeleton + MSW demo mode |
| 8 | `impl-fe-comp <нэр>` | `i-fe-comp` | Нэг component + demo JSON + contract ⟲ |
| 9 | `verify-fe` | `v-fe` | FE шалгалт |
| 10 | `verify-contract` | `v-contract` | Contract freeze (BE gate) |
| 11 | `plan-db` | `p-db` | Schema, index, холбоо |
| 12 | `task-be` | `t-be` | BE task жагсаалт |
| 13 | `impl-db` | `i-db` | Migration, seed |
| 14 | `impl-be <модуль>` | `i-be` | Нэг BE модуль + contract test ⟲ |
| 15 | `verify-be` | `v-be` | BE шалгалт |
| 16 | `verify-e2e` | `v-e2e` | demo → hybrid → real |
| 17 | `ship-stage` | `stage` | STAGE руу гаргах бэлтгэл, runbook, smoke test |
| 18 | `ship-prod` | `prod` | PROD руу гаргах runbook, rollback, query |

## Туслах
| Command | Утга |
|---|---|
| `help` | Энэ жагсаалт |
| `where` | Одоо хаана, юу хийгдсэн, дараагийн алхам |
| `next` | Gate шалгаад дараагийн phase |
| `back <command>` | Өмнөх phase руу буцах, stale тэмдэглэх |
| `opts` | a/b/c + санал |
| `later [сэдэв]` | Дараа ярих жагсаалт |
| `trust` | Claude өөрөө шийдээд шалтгааныг хэлнэ |
| `do it` | Ярилцсанаа хэрэгжүүлэх |

## Урсгал
```
s-goal → s-brand → s-ux → p-arch → p-contract → t-fe → i-fe-base → i-fe-comp ⟲
  → v-fe → v-contract → p-db → t-be → i-db → i-be ⟲ → v-be → v-e2e → stage → prod
```
Локал Claude Code: `/command`. claude.ai: `/`-гүй.
