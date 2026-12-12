# Skill#1 · dev-workflow 📦

> **Төлөв:** 📦 архив · skill#2 (`skills/dev-*`) бэлэн болтол claude.ai account skill болон Claude Code-д ажиллана. Шинэ өөрчлөлтийг skill#2-д хийнэ (`skills/README.md`).

---

Хувийн төслүүдэд зориулсан Claude-тай ажиллах арга барил: **SDD (spec-driven), demo-first** phase workflow.

## Бүтэц
```
CLAUDE.md          ажлын арга барил + command routing + alias  → ~/.claude/CLAUDE.md
install.sh         ~/.claude руу symlink хийнэ
skills/            command бүр нэг skill                         → ~/.claude/skills/<name>
templates/         STATE.md, DB_NOTES.md, project-CLAUDE.md       → ~/.claude/dev-workflow/templates
claudeai/          dev-workflow/SKILL.md — claude.ai-д зориулсан нэгдсэн skill (17 skill-ийн хураангуй)
```

## Суулгах (Claude Code)
```bash
cd ~/Documents/Work/claude
./install.sh
```
- Байгаа `~/.claude/CLAUDE.md` эсвэл ижил нэртэй skill байвал `*.bak-<огноо>` болгож хадгална.
- Symlink тул энэ repo-д хийсэн өөрчлөлт шууд бүх төсөлд хүрнэ.
- Шалгах: Claude Code-д `/context` (CLAUDE.md ачаалсан эсэх), `/` бичээд skill-үүд харагдах эсэх.

## Шинэ төсөл эхлүүлэх
```bash
mkdir -p docs && cp ~/.claude/dev-workflow/templates/STATE.md docs/STATE.md
cp ~/.claude/dev-workflow/templates/project-CLAUDE.md CLAUDE.md   # засаад ≤30 мөр
```
Дараа нь Claude-д: `spec-goal` (эсвэл `s-goal`).

## Command-ууд
| Ангилал | Command (alias) |
|---|---|
| spec | `spec-goal` (s-goal) · `spec-brand` (s-brand) · `spec-ux` (s-ux) |
| plan | `plan-arch` (p-arch) · `plan-contract` (p-contract) · `plan-db` (p-db) |
| task | `task-fe` (t-fe) · `task-be` (t-be) |
| impl | `impl-fe-base` (i-fe-base) · `impl-fe-comp <нэр>` (i-fe-comp) · `impl-db` (i-db) · `impl-be <модуль>` (i-be) |
| verify | `verify-fe` (v-fe) · `verify-contract` (v-contract) · `verify-be` (v-be) · `verify-e2e` (v-e2e) |
| ship | `ship-stage` (stage) · `ship-prod` (prod) |
| helpers | `help` · `where` · `next` · `back <command>` · `opts` · `later` · `trust` |

- `/spec-goal` → skill-ээр. `s-goal` (`/`-гүй) → CLAUDE.md-ийн routing-оор.
- `impl-*`, `ship-*` skill-ууд `disable-model-invocation: true` — Claude өөрөө эхлүүлэхгүй.
- `ship-*`: Claude runbook бэлтгэнэ, deploy/push/PROD DB-г хэрэглэгч ажиллуулна.

## Урсгал
```
spec-goal → spec-brand → spec-ux → plan-arch → plan-contract
  → task-fe → impl-fe-base → impl-fe-comp ⟲ → verify-fe → verify-contract (freeze)
  → plan-db → task-be → impl-db → impl-be ⟲ → verify-be → verify-e2e
  → ship-stage → ship-prod
```

## claude.ai дээр
- `claudeai/dev-workflow/SKILL.md` нь account skill болж хадгалагдсан (`dev-workflow`).
- Command-уудыг `/`-гүй бичнэ: `s-goal`, `where`, `i-fe-comp LoginForm`.
- ⚠️ `skills/` дахь phase-ийг өөрчилбөл `claudeai/dev-workflow/SKILL.md`-г мөн шинэчилж, claude.ai дээр дахин хадгална.

