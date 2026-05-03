# Session Journal

## Quick Status

- **Project type:** Russian-language UX/UI knowledge base + Izde production workflow + study system
- **Stack:** Markdown + Cowork Desktop + Figma MCP + Claude Design
- **Git:** not initialised
- **Sessions:** 5
- **Last update:** 2026-05-04
- **Knowledge base:** 156 files / 76,388 lines (unified в `02_reference/research/`, 15 sections — после Session 005 reorg)

---

## День 1 — 2026-04-20 | Roadmap + онбординг + AI research + reorg

| # | Сессия | Что сделано | Ключевые артефакты |
|---|--------|-------------|----------------------|
| 001 | [session_001](2026-04-20/session_001.md) | Roadmap (56 файлов) + онбординг (CLAUDE, rules/, docs_claude/) | `02_reference/roadmap/**`, `CLAUDE.md`, `.claude/rules/*` |
| 002 | [session_002_reorg](2026-04-20/session_002_reorg.md) | AI-stack research (3 агента) + reorg структуры по workflow | `INDEX.md`, `docs_claude/project/reports/AI_DESIGN_STACK_2026-04.md`, `REORG_PLAN` |

**Итог дня 1:** Roadmap → онбординг → AI ecosystem research → реорганизация по workflow (01-05 folders).

---

## День 2 — 2026-04-21..23 | Cowork setup + Izde production workflow

| # | Сессия | Что сделано | Ключевые артефакты |
|---|--------|-------------|----------------------|
| 003 | [session_003_cowork_izde_setup](2026-04-21/session_003_cowork_izde_setup.md) | Cowork install + Figma MCP verified + COWORK_DESIGNER_SETUP + DESIGNER_HANDBOOK + 06_izde_workflow/ папка с Instructions + 5 knowledge files + html.to.design discovery | `06_izde_workflow/**`, `COWORK_DESIGNER_SETUP.md` (1738), `DESIGNER_HANDBOOK.md` (755), `figma_write_to_canvas_2026-03.md` |

**Итог дня 2 (3 дня работы):**
Переход от learning-focused проекта к **production-ready workflow для Izde**. Настроен Cowork Desktop + Figma MCP, создано ~6000 строк production документации, собран Cowork Project template (instructions + 5 knowledge files).

**Ключевые решения:**
- Cowork Desktop как primary инструмент для дизайнера (не Claude Code)
- Бренд-правила НЕ hardcoded в Instructions (Claude спрашивает)
- html.to.design как default transfer method (не Claude MCP)
- Instructions включают audit findings (5.4/10 Figma state)
- izde-ui-kit library в разработке — fallback rules активны

**Discoveries:**
- Cowork Projects = cloud, видны на всех устройствах с тем же account
- Figma MCP 13 tools on-demand (progressive loading)
- Claude Design НЕ экспортит в Figma (политика после ухода Krieger)
- Starter tier 6 MCP calls/мес — жёсткий лимит, html.to.design обходит
- Izde Figma audit 5.4/10 — критичный контекст для любой AI работы
- Мой initial совет "screenshot → Claude MCP" был subopt — надо html.to.design

**Файлов создано/изменено:** +11 новых, +6021 строк плотной документации.

---

## День 3 — 2026-05-01 | Deep research + study system + infrastructure

| # | Сессия | Что сделано | Ключевые артефакты |
|---|--------|-------------|----------------------|
| 004 | [session_004](2026-05-01/session_004.md) | 12 параллельных research-агентов (4 волны) + 3 research-snapshot + study_system/ operational layer (7 файлов) + infrastructure для 03_practice/04_pipeline/05_portfolio (26 файлов) | `02_reference/research/ux_ui_tools_landscape_2026.md` (944), `production_workflow_deep_dive_2026.md` (965), `mcp_for_design_2026.md` (624), `01_plan/study_system/**` (3281 l), `03_practice/**`, `04_pipeline/**`, `05_portfolio/**` |

**Итог дня 3 (1 сессия):**
~8900 строк / 38 файлов добавлено: 3 research-snapshot (verification GPT-5 ответа + dedicated MCP исследование), study_system (active recall + spaced repetition + AI mentor + daily 90/60/15), infrastructure для 3 «пустых» папок (READMEs + templates + executable pipeline scripts).

**Ключевые решения:**
- **Не переименовывать** research-файлы physically с числовыми префиксами (cross-refs ломаются в 30+ файлах) → README с нумерованной таблицей
- **3 разных research-snapshot**, не один monolith — per-snapshot фокус (карта tools / методологии / MCP)
- **study_system как operational layer над LEARNING_PATH** (поддиректория 01_plan/), не master, не отдельный root
- **Pipeline scripts в `.sh` файлы** (вытащены из PLAN.md markdown blocks); PLAN.md остаётся master описанием

**Discoveries:**
- waveapps.com ≠ WAVE accessibility (это Wave Financial бухгалтерия). WAVE = `wave.webaim.org`
- GPT-5 ответ упустил 30+ статусных фактов 2025-2026 (Specify/Theo/Backlight/Play/Galileo)
- Lottie создан Airbnb 2016 — direct наследие (важно для travel context)
- Microsoft Clarity unlimited free — best baseline (GPT не знал)
- Notion Brian Lovin: "I haven't written a single line of front-end code in 3 months" (Figma MCP + Chrome DevTools MCP + Claude Code)
- Spotify Encore — первая публичная DS с MCP server (Figgy bot + EncoreGPT 6 чел × 1 hackweek)
- MCP donated to Agentic AI Foundation (Linux Foundation, apr 2026)
- 66% scanned MCP servers had security findings, 52% remote endpoints completely dead
- 04_pipeline scripts были описаны в PLAN.md как markdown blocks но не вытащены в реальные .sh файлы — gap infrastructure
- **Пустые папки 03/04/05 — by design для user-content, но infrastructure (READMEs, templates) отсутствовала** → пользователь воспринял как «проект неполный». Это паттерн знаний для rule 06.

**Файлов создано/изменено:** +38 новых, +8900 строк.

---

## День 4 — 2026-05-03..04 | MAJOR REORG: roadmap + research → unified knowledge base

| # | Сессия | Что сделано | Ключевые артефакты |
|---|--------|-------------|----------------------|
| 005 | [session_005](2026-05-04/session_005.md) | Полная реструктуризация `02_reference/`: roadmap (56) + research (11) → unified `02_reference/research/` 15 sections / 156 files / 76K lines. ~85 новых deep-dive файлов via 16 параллельных агентов (2 batches). 374 cross-refs обновлены через 2-pass Python script (550 internal refs verified, 0 broken). External refs (CLAUDE.md/INDEX.md/LEARNING_PATH/study_system/practice/.claude/rules/docs_claude) намеренно не тронуты — Phase 2. | `02_reference/research/{15 sections × 156 files}`, `START_HERE.md`, `INDEX_BY_WEEK.md`, `README.md` rewrite, `_old_*` 3 preserved |

**Итог дня 4:**
~85 новых файлов покрыли ~75 ранее упомянутых но не задокументированных tools/sources — Mobbin/Page Flows/Refero/UX Archive/Nicelydone/SaaSFrame/Screenlane deep + 8 analytics tools (PostHog/Amplitude/Mixpanel/Hotjar/FullStory/Contentsquare/Statsig/Optimizely) + 10 AI tools (Uizard/Relume/Visily/UX Pilot/Framer AI/v0/Bolt/Lovable/prompts library/Anthropic Skills) + 5 DS vendors (Carbon/Polaris/Fluent/Atlassian/GOV.UK) + 14 travel app components + 4 app breakdowns (Airbnb/Booking/Agoda+Expedia+Vrbo/Tripadvisor+Hopper) + Linear/Stripe culture + Spotify Encore + Airbnb DLS + Code Connect + DTCG + EAA + screen readers + 13 thought leaders + travel/housing playbook 1086 lines (capstone reference).

**Ключевые решения:**
- **15-section by knowledge TYPE** (concept/methodology/tool/case/standard/career/resource), НЕ lifecycle/use-mode (user explicit reject первой версии)
- **Drop NN_ prefix** у filenames при move; keep NN_ в section folders
- **НЕ создавать backup** `_archive/` (user explicit «не трогай бэкап файлы»)
- **НЕ обновлять external refs** в Phase 1 (user «не трогай ты их потом обновишь»)
- **16 параллельных агентов** — 10 в Batch 1, 6+1 в Batch 2; ≤7 файлов на агента (per known issue 06 #3)
- **Python для cross-refs** не sed (macOS sed quirks); 2-pass требовался

**Discoveries:**
- Cross-refs update требовал 2-pass: первый regex поймал 309/374, второй pass с `research_remap` dict caught остальные 65
- v0 ARR ≠ $400M (это Lovable, $6.6B valuation); v0 ~$42M ARR — myth corrected
- Screenlane/DesignVault больше не существуют как separate products (acquisitions/redirects)
- EAA enforcement 28.06.2025 уже в силе (8 месяцев перед сессией)
- Spotify Encore EncoreGPT — название НЕ verified в primary sources (CONFIDENCE: LOW marker)
- Mobbin pricing +91% YoY price increase (per SpendHound)
- 5 файлов вышли за норму 400-700 (justified: travel_playbook 1086, code_connect 987, components 870/944, ux_testing 783, prompts library 702)

**Поправки юзера (КРИТИЧНО — recurring):**
- «ты в этом уверен??? мне кажется критическая честность тут не к чему» — пользователь reads честные timeline estimates как rationalization. Для routine work execute и demonstrate скорость, не давать big estimates upfront
- «как ты делишь мне не нравится, раздели по типам знаний» — backend-mind предпочитает abstraction-based categorization
- «6a-6g вот так не надо делать» — letter-suffix subfolders rejected
- «за раз хочу все сделать и не тянуть» — пользователь предпочитает one-shot completeness; spawn many parallel agents без ограничений
- «ты знаешь какой я вариант выбрал» — не задавать дублирующих confirmation questions

**Файлов создано/изменено:** +89 новых deep-dives + 67 moved + 4 entry points = 156 в unified KB.

---

## Next session targets

### Для пользователя (следующие шаги)
- [ ] **Открыть `01_plan/study_system/START_HERE.md`** → fill Quick state + First-time setup checklist
- [ ] **Подписки:** Mobbin Pro $14/yr, Claude Pro $20, ADPList profile
- [ ] **Begin Week 1-2** — `03_practice/week_01_02_visual_fundamentals/README.md`
- [ ] **Создать Cowork Project "izde-design"** (10 мин): paste instructions, drag 5 knowledge files, Memory ON, Create
- [ ] Пройти 3 verification теста (бизнес-модель, Figma URL, bounded contexts)
- [ ] Установить html.to.design plugin в Figma (3 мин)
- [ ] Первый реальный запрос: "создай экран X для Izde"
- [ ] Оценить upgrade до Figma Professional (при упоре в лимиты)

### Возможные будущие сессии
- **Session 004** — первые продуктивные итерации в Cowork, обновление Instructions по feedback
- **Session 005** — izde-ui-kit library build, обновление fallback правил
- **Session 006** — Figma Professional upgrade + unlimited MCP workflow
- **Session 007** — team onboarding (если дизайнер подключается с отдельным Team seat)
