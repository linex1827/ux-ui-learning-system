# Session 002 — AI Research + Reorganisation

**Date:** 2026-04-20
**Duration:** ~3 часа (research + reorg)
**Preceded by:** Session 001 (roadmap + onboarding)

## Что сделано

### Phase A — AI-stack deep research (3 параллельных агента)

Исследованы все URL из запроса пользователя:
- `claude-skills.org` (browse-skills, mcp-hub, learn) — оказался SEO-каталогом третьей стороны
- `github.com/anthropics/skills` — 17 официальных Skills (7 релевантны дизайну)
- `claude.com/plugins`, `/plugins/design`, `/solutions/agents`, `/solutions/coding`, `/product/cowork`
- `claude.com/skills`
- `openclaw.ai` — **не Claude**, автор ушёл в OpenAI; отвергнут как ложный lead
- `design.google/` — narrative resource; хорош для AI-UX паттернов, не замена m3.material.io

Результаты собраны в [docs_claude/project/reports/AI_DESIGN_STACK_2026-04.md](../../project/reports/AI_DESIGN_STACK_2026-04.md) — 450 строк action-plan.

**Ключевые находки:**
- **Claude Design** launched 2026-04-17 (3 дня назад на момент research). Research preview в Cowork. Читает codebase → автоматически извлекает design system → killer feature для backend-dev.
- **Galileo AI → Google Stitch** — приобретён Google 2025-05-21, теперь бесплатный в Google Labs (350 generations/мес на Gemini 2.5 Flash).
- **Figma ↔ Claude Code bidirectional** — production-код → editable Figma layers через Figma MCP + Code Connect.
- **Core stack** решён: Figma Pro ($16) + Claude Pro annual ($17) + v0 Premium ($20) + Google Stitch (free) + Mobbin ($25) = $78/мес.

### Phase B — Reorganisation (группировка по workflow)

Предложен детальный план в [docs_claude/project/reports/REORG_PLAN_2026-04-20.md](../../project/reports/REORG_PLAN_2026-04-20.md) с 3 вариантами (A/B/C). Пользователь выбрал C (aggressive) + no git + one-pass.

**Выполнено:**
1. Создана новая структура: `01_plan/`, `02_reference/`, `03_practice/week_*`, `04_pipeline/*`, `05_portfolio/`
2. Перенесены файлы:
   - `LEARNING_PATH.md`, `PLAN.md` → `01_plan/`
   - `roadmap/` → `02_reference/roadmap/`
   - `research/` → `02_reference/research/`
   - `UI_UX_AI_TOOLS_2026_RESEARCH.md` → `02_reference/research/`
3. Обновлены cross-refs в ~40 файлах:
   - 56 roadmap-файлов (bulk sed)
   - `PLAN.md` (internal paths + tree diagram)
   - `CLAUDE.md` (PROJECT_STRUCTURE + triggers)
   - `INDEX.md` (полностью переписан)
   - `.claude/rules/` (01, 03, 05, 06)
   - `docs_claude/` архив-файлы (PROJECT_STRUCTURE, ROADMAP_INVENTORY, LEARNING_GOALS, sessions)
4. Удалена пустая `docs_claude/knowledge/` (сирота)
5. `.gitkeep` файлы в новых пустых директориях

## Ключевые решения

### 1. Group-by-workflow структура
Нумерованные top-level папки (01–05) отражают естественный порядок:
- **01_plan** — что делать (LEARNING_PATH + PLAN)
- **02_reference** — чем вооружиться (roadmap + research)
- **03_practice** — где работать (еженедельные deliverable)
- **04_pipeline** — откуда данные (видео → KB)
- **05_portfolio** — куда публиковать (capstone results)

### 2. Master docs позиция
Все master docs теперь в `01_plan/` или `02_reference/research/` (UI_UX_AI_TOOLS). Из корня убрано, остались только entry points (CLAUDE.md + INDEX.md + README.md).

### 3. Historical vs live docs
- Session 001 файлы (session_001.md, session_001_REPORT.md) оставлены with old path refs — они historical snapshots.
- REORG_PLAN_2026-04-20.md оставлен as-is — документирует move FROM → TO.
- Live docs (PROJECT_STRUCTURE, ROADMAP_INVENTORY, LEARNING_GOALS) обновлены.

## Файлы созданы/изменены

**Создано:**
- Директории: `01_plan/`, `02_reference/`, `03_practice/*` (5), `04_pipeline/*` (4), `05_portfolio/`
- Файлы: `docs_claude/project/reports/AI_DESIGN_STACK_2026-04.md`, `docs_claude/project/reports/REORG_PLAN_2026-04-20.md`, этот session
- `.gitkeep` в новых пустых папках

**Перенесено:**
- LEARNING_PATH.md, PLAN.md → `01_plan/`
- roadmap/ → `02_reference/roadmap/`
- research/ → `02_reference/research/`
- UI_UX_AI_TOOLS_2026_RESEARCH.md → `02_reference/research/`

**Изменено (path updates):**
- INDEX.md (полный rewrite)
- CLAUDE.md (PROJECT_STRUCTURE section + decision tree)
- `.claude/rules/01, 03, 05, 06` (bulk path refs)
- `PLAN.md` (internal bash paths + tree diagram)
- `docs_claude/project/architecture/PROJECT_STRUCTURE.md` (full rewrite)
- `docs_claude/project/architecture/ROADMAP_INVENTORY.md` (cross-ref path)
- `docs_claude/project/business/LEARNING_GOALS.md` (one path ref)
- `docs_claude/sessions/README.md` (добавлена session 002)

**Не изменено (intentional):**
- Session 001 файлы (historical snapshots)
- REORG_PLAN_2026-04-20.md (документ о самом переносе)
- Cross-refs внутри roadmap/ sibling (relative paths остались валидны)
- Cross-refs между roadmap ↔ research внутри 02_reference/ (оба в одном parent — relative sохранился)

## Discoveries

1. **Cross-refs внутри roadmap не сломались** — потому что все они относительные (`../04_ui_design/01_typography.md`) и roadmap/ переехал целиком как папка. То же для roadmap ↔ research (оба внутри 02_reference/, relative path `../research/` остался).
2. **`replace_all: true` в Edit** удобен для bulk path updates в одном файле, когда все вхождения нужно заменить одинаково.
3. **Без git — риск реален.** Один неправильный sed и файлы тихо повреждены. Митигация: проверять ОДИН файл перед bulk, делать verify grep после каждой фазы.

## Open questions

- [ ] Запустить PLAN.md pipeline сейчас или после Week 1?
- [ ] Git init когда?
- [ ] Need `.gitignore` прямо сейчас или при git init?
- [ ] Публичный портфолио-сайт — на чём (Next.js / Astro / Framer / Read.cv)?

## Stats

- Новых файлов: 4 (2 report + 1 session + 1 README root)
- Новых dirs: 13 (5 top-level + 5 practice + 4 pipeline - 1 удалена)
- Перенесено файлов: 64 (2 root + 58 roadmap + 5 research + UI_UX_AI_TOOLS)
- Обновлено файлов с path refs: ~12 (INDEX + CLAUDE + 4 rules + 4 docs_claude + PLAN + 1 sessions)
- Duration: ~3 часа (research 1.5h + reorg 1.5h)

## Cross-references
- `../../project/architecture/PROJECT_STRUCTURE.md` — текущая карта
- `../../project/reports/AI_DESIGN_STACK_2026-04.md` — action plan по AI-стеку
- `../../project/reports/REORG_PLAN_2026-04-20.md` — план этой реорганизации
- `./session_001.md` — предыдущая сессия (до reorg, historical)

## Changelog
- 2026-04-20 — создано при завершении Session 002
