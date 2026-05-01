# Session 004 — 2026-05-01

**Mode:** DEEP (score: 233)
**Ветка:** n/a (git not initialized)
**Продолжение:** session_003 (2026-04-21..23)
**Тема:** UX/UI tools deep research + study system + infrastructure для пустых папок
**Статус:** завершено

## TL;DR

3 research-snapshot (~2.5K строк) + study_system/ operational layer (7 файлов, 3281 строк) + infrastructure для 03_practice/04_pipeline/05_portfolio (26 файлов) = **38 файлов / ~8900 строк** добавлено за одну сессию. Project structure теперь **complete from infrastructure perspective**, готов к user-content (Week 1 LEARNING_PATH).

## Решения с WHY

| Решение | Альтернативы | WHY | Initiator | Turn | Risk if wrong |
|---------|--------------|-----|-----------|------|---------------|
| Создал `02_reference/research/ux_ui_tools_landscape_2026.md` как research-snapshot, не roadmap-файл | Положить в `02_reference/roadmap/07_tools_stack/07_*.md` | Roadmap уже имеет `01_stack_by_seniority.md` (мaтрица seniority); новый файл — карта 11 слоёв с travel/housing-фокусом, более универсальный → research/ fits лучше | me | T18 | duplicate content между roadmap и research |
| 3 отдельных research-snapshot вместо 1 monolith | Один файл `tools_complete_2026.md` (3000+ строк) | Per-snapshot фокус: tools_landscape (карта), production_workflow (методологии+кейсы), mcp_for_design (MCP servers); каждый ~600-1000 строк, читается по необходимости | me | T34 | поиск через 3 файла vs 1, но cross-refs обновлены |
| **Не переименовывать research-файлы physically** с числовыми префиксами (01_, 02_, ...) → создал `research/README.md` с нумерованной таблицей | Physically rename + update 30+ cross-references в `.claude/rules/`, `01_plan/`, `02_reference/roadmap/`, `docs_claude/`, `INDEX.md` | Cross-refs ломаются молча (rule 06 issue #4); 30+ ссылок — большой риск; Master doc UI_UX_AI_TOOLS_2026_RESEARCH.md protected (CLAUDE.md правило); README.md решает «нет нумерации» без destructive rename | me (after user pushback) | T-rename | нумерация в README может потеряться, но cross-refs целые |
| `study_system/` как поддиректория `01_plan/`, не root и не отдельная top-level | `00_start_here/`, root-level files, отдельная `study/` | study_system это **operational layer над LEARNING_PATH** (мета-слой); LEARNING_PATH живёт в `01_plan/` → study_system физически рядом = ближайшие cross-refs (`../LEARNING_PATH.md`); не master (edit-friendly правом) | me | T34-design | navigation менее очевидна |
| 7 файлов в study_system вместо 1 monolith | Один файл `STUDY_SYSTEM.md` (3000+ строк) | Single responsibility: START_HERE (daily entry, обновляется), METHODOLOGY (techniques), CONCEPTS_MAP (DAG), READING_ORDER (порядок), PROGRESS_TRACKER (operational), PRACTICE_DRILLS (упражнения), README (manifest); update isolated | me | T42 | navigation через 7 файлов сложнее, но decision tree в README закрывает |
| `04_pipeline/scripts/*.sh` — реальные executable файлы | Оставить только в `01_plan/PLAN.md` markdown blocks | PLAN.md остаётся master описанием; scripts должны быть runnable (`chmod +x`); пользователь не должен copy-paste из markdown | me | T-pipeline | sync drift между PLAN.md и scripts при changes |
| Capstone placeholder `05_portfolio/capstone_travel_housing/README.md` создан до week 9-10 | Создать только когда capstone готов | Filesystem structure теперь reflectает план; user видит, куда финал переедет; PORTFOLIO_CHECKLIST готов pre-emptively | me | T-portfolio | dead placeholder если weeks 9-10 не дойдёт |

## Открытия (скрытое/неочевидное)

- **`waveapps.com` — это Wave Financial (бухгалтерия)**, не WAVE accessibility checker. Правильный URL для accessibility — `wave.webaim.org`. Пользователь дал неверный URL в списке `nngroup/baymard/.../waveapps.com/...` → у него scope confusion с другим продуктом.
- **GPT-5 ответ упустил 30+ статусных фактов 2025-2026:** Specify discontinued 2025, Theo (Salesforce) archived 2025-06-09, Backlight.dev shut down 2025-06-01, Play (prototyping) EOL 2026-04-20, Galileo AI поглощён Google → стал Stitch (mid-2025). Microsoft Clarity (бесплатный unlimited) и GrowthBook OSS (5× дешевле LaunchDarkly) GPT не упомянул вообще.
- **Lottie создан Airbnb в 2016** — прямое наследие, **критично для travel context**. Не tech-агностичный tool, а от прямого конкурента.
- **Hotjar потерял 58,705 компаний** после Contentsquare acquisition — хороший пример "наследие vendor lock-in" pattern.
- **Spotify Encore — первая публичная DS с MCP server** (2025-2026): Figgy bot syncs кода в тысячи Figma файлов "in minutes"; EncoreGPT построен 6 человек × 1 hackweek; 220K+ shared style uses (50% YoY), 93% dev satisfaction.
- **Notion Brian Lovin (Lenny's Newsletter, mar 2026):** *«I haven't written a single line of front-end code in 3 months»* — Figma MCP + Chrome DevTools MCP + Claude Code + 3-pane setup + custom `/figma` skill. Ярчайший production-кейс MCP в дизайне.
- **Affirm:** Figma MCP с mature DS — *«orders of magnitude»* speedup, **major product flows в <2 дня**.
- **MCP token economics:** 5-server setup = ~55K tokens **до** первого сообщения. Anthropic admit: *«people hit Claude Code limits faster than expected»*. Practical: ≤3 MCP активных одновременно.
- **MCP security crisis (apr 2026):** 66% scanned servers had security findings, 200K+ servers at risk per Register, 52% remote MCP endpoints **completely dead**, **only 9% healthy**. OWASP MCP Top 10 published apr 2026.
- **MCP donated to Agentic AI Foundation (Linux Foundation, apr 2026)** — Anthropic + Block + OpenAI передали governance. Больше не vendor-locked.
- **NN/g formula для usability testing:** N(1-L)^n, L≈0.31 → 5 users find 85% problems, **3 rounds × 5 = 99% problems found**. Microsoft RITE Method применяет это: 3-5 users, fix after each.
- **Booking.com:** ~1000 одновременных A/B тестов, deploy 75 стран/43 языка <1 час, conversion lift 2-3× индустрии. Centralized experimentation team + in-house платформа.
- **Airbnb Interleaving:** 50× быстрее A/B (0.5% времени, 4% трафика), 82% consistency с A/B результатами. 6% трафика на interleaving, 94% обычные A/B. Применение: ranker assessment, hyperparameter tuning.
- **Stripe accessible color systems:** custom CIELAB tool, rule *«any two colors guaranteed sufficient contrast for small text if at least 5 levels apart»*. После audit — все default text/icon colors pass WCAG 2.0.
- **Notion Statsig:** signup button change → **2.5× lift in conversions** (Lauryn Motamedi). Single-digit experiments/quarter → 300+ experiments.
- **Linear philosophy:** *«Tests don't drive decisions, taste does»*. Feature flags from day 1, no formal design reviews.
- **04_pipeline scripts уже описаны в `01_plan/PLAN.md` §6** (PHASE 0-2) — markdown blocks с готовым bash-кодом. Не были вытащены в реальные `.sh` файлы — gap infrastructure, не дизайна. Извлечение в реальные executable scripts заняло ~10 мин.
- **Папки `03_practice/`, `04_pipeline/`, `05_portfolio/` пустые by design** (для user-content), но **infrastructure отсутствовала** (READMEs, templates, executable scripts). Пользователь воспринял пустые папки как «проект неполный» — это валидное perception. Решение: infrastructure files (READMEs + templates + scripts) — **не user-content**, а скелет для него.

## Метрики / Numbers

| Что | Было | Стало | Источник |
|-----|------|-------|----------|
| Files в `02_reference/research/` | 7 (после session 003) | 10 + README.md | `ls 02_reference/research/` |
| Lines в research/ | ~2,344 | ~4,881 | `wc -l 02_reference/research/*.md` |
| Files в `01_plan/` | 2 (master) | 2 + study_system/ × 7 | `find 01_plan -type f -name '*.md'` |
| Files в `03_practice/` | 5 .gitkeep | 11 (.md + journals + 5 weekly) | `find 03_practice -type f -name '*.md'` |
| Files в `04_pipeline/` | 4 .gitkeep | 9 (3 .sh + 6 .md) | `find 04_pipeline -type f` |
| Files в `05_portfolio/` | 1 .gitkeep | 6 (README + _template/4 + capstone/1) | `find 05_portfolio -type f -name '*.md'` |
| Memory pointers | 4 (после session 003) | 6 (added reference_tools_landscape, reference_study_system) | `ls memory/*.md` |
| Total session output | 0 | **~8900 lines в 38 файлах** | manual count |
| Parallel research agents fired | 0 | 12 (6 initial + 4 deep-dive + 1 MCP + 1 structural sweep) | conversation log |
| Research agents WebSearch usage | 0 | 12/12 fired | Task tool calls |

## Внешние источники / Research

Все 4-волны параллельных research agents (apr-may 2026 verification):

| Volna | Agents | Topics | Lines synthesized |
|-------|--------|--------|-------------------|
| 1 (initial) | 6 | inspiration libs, DS infra, UX testing+analytics, senior workflow, motion+prototyping, AI design+a11y | ~947 → tools_landscape |
| 2 (deep-dive) | 4 | education+methodology, UX testing methods, prototyping production, DS production case studies | ~965 → production_workflow_deep_dive |
| 3 (MCP focus) | 1 | MCP servers для дизайна (Figma/Penpot/Sketch/Adobe + DS MCPs + Refero/Mobbin + Dovetail/axe + Linear/Notion) | ~624 → mcp_for_design |
| 4 (structural) | 1 | Полный sweep 56 roadmap файлов: TL;DR, lines, time, difficulty, prerequisites | informed READING_ORDER |

Top primary sources verified: anthropic.com, figma.com/blog, spotify.design, vercel.com/blog, lennysnewsletter.com (Brian Lovin), chatprd.ai, linear.app/now, modelcontextprotocol.io, refero.design, shopify.dev, carbondesignsystem.com, deque.com, nngroup.com, baymard.com.

## Отвергнутые подходы

| Подход | kind | Причина отказа | Кто отверг | Commit (if TRIED) |
|--------|------|----------------|------------|-------------------|
| Physical rename research files (`01_*.md`, `02_*.md`, ...) с обновлением cross-refs в 30+ файлах | USER-REJECTED | После demo riskа («cross-refs ломаются молча в `.claude/rules/06-known-issues.md` issue #4», 30+ files affected, master doc protected) пользователь сказал «достаточно в принципе» | user | n/a |
| Single monolith `STUDY_SYSTEM.md` ~3000 строк | CONSIDERED | Update любой части (e.g. daily START_HERE) перепишет всё; navigation хуже (Cmd+F vs file tree); responsibility не isolated | me | n/a |
| Отдельная top-level папка `study/` или `00_start_here/` | CONSIDERED | study_system — это **operational layer** над LEARNING_PATH (master); cross-refs в study_system frequently указывают на `../LEARNING_PATH.md` — physical proximity упрощает paths и signal'ит depend-on relationship | me | n/a |
| Дублировать pipeline scripts content в PLAN.md и в `.sh` файлах | CONSIDERED | Sync drift гарантирован при первом change. Решение: PLAN.md описание + scripts реальные runnable, scripts cite PLAN.md как source | me | n/a |
| Создать `memory/project_session004.md` | NOT TRIED (rule §2.6) | save-session v3 запрещает per-session memory files (anti-pattern, к session_100 даст 40+ мёртвых файлов). Evergreen memory обновляется, history живёт в `docs_claude/sessions/` | rule | n/a |

## Поправки юзера

| Поправка | Контекст | Scope применения |
|----------|----------|------------------|
| **«разобрал эти слои детально и тчательно?? каждый инструмент изучил и сравил?? перепроверил???»** | После initial research пользователь требовал explicit per-tool validation против списка GPT-5 (8 слоёв × 4-10 tools). Я сделал systematic table «GPT inструмент × где у меня × verdict» — пользователь принял | После большого research всегда делать systematic check каждого item из user explicit list, не сразу synthesis. Validation table — формат |
| **«ты провел глубокое исследование на эти темы??? запусти всех агентов»** | После initial 6 research agents — пользователь сказал что test methodology + DS handoff + prototyping недостаточно глубоко. Запустил 4 ещё deep-dive agents | При research request с **explicit list тем** — каждая тема заслуживает dedicated agent, не общий agent. User attention к specific topics — high signal |
| **«где нумерация файлов??? и где мсп файл??»** | Пользователь не видел нумерации (она была только в моих ответах taблицами). MCP файл существовал, но без видимого индекса | Если делаю нумерацию — visible в filesystem (README.md numbered index или physical rename), не только в текстовых ответах |
| **«03_practice 04_pipeline 05_portfolio почему эти папки пустые??? проект не полный чтоле???»** | Папки имели только `.gitkeep`. По дизайну — для user-content, заполняются по weeks. Но visually выглядит «abandoned project» | Даже если папки by design пустые для user-content, **infrastructure (README, templates, executable scripts) должна присутствовать**. Иначе пользователь видит «неполный проект». Это паттерн знаний для rule 06-known-issues |
| **«достачно в принципе»** (про physical rename) | После demo риска cross-refs (30 files affected) — accept compromise | При destructive operation с cross-impact >5 файлов — всегда demo risk сначала, дать выбор |
| **«запусти всех агентов глубоко и высокоинтенсивно»** | Trigger для DEEP research mode | Когда user явно просит «всех агентов» — это сигнал на parallel deep-dive, не sequential |

## Открытые вопросы к юзеру

- [ ] Cowork Project "izde-design" не создан (placeholder в `06_izde_workflow/` готов с 3 sessions назад, но user action pending)
- [ ] Запуск 04_pipeline scripts (готовы executable, но требуют `brew install ffmpeg yt-dlp jq` + `pip install mlx-whisper`)
- [ ] LEARNING_PATH Week 1 не начат — `03_practice/week_01_02_visual_fundamentals/` infrastructure готова, deliverable не создан

## WIP / Незавершено

- [ ] Mobbin Pro / Claude Pro / ADPList подписки — не активны (`01_plan/study_system/START_HERE.md` § First-time setup checklist)
- [ ] Daily journal entries (`03_practice/journal/daily.md`, `active_recall.md`, `critique_log.md`) — templates готовы, реальных entries 0
- [ ] First ADPList session не забронирована
- [ ] Git не инициализирован (rule 06-known-issues issue #1; explicit user decision pending)

## Сделано (только не-reconstruct-able факты)

(reconstruct-able из filesystem listing — see Метрики; здесь только decisions/discoveries не видные из `ls`)

- 3 research-snapshot **дополняют, не дублируют** master research `UI_UX_AI_TOOLS_2026_RESEARCH.md` (1099 строк) + roadmap `07_tools_stack/01_stack_by_seniority.md`. Делегация: master = 4-layer AI model; landscape = карта 11 слоёв с travel/housing focus; production_deep = методологии+кейсы; mcp_for_design = MCP servers по 5 категориям. Этот разделение знаний написано в `02_reference/research/README.md:1-30`.
- study_system/ построен как **operational layer над LEARNING_PATH**, не дубликат. LEARNING_PATH = что делать (10-week plan); study_system = как делать эффективно (active recall + spaced repetition + AI mentor + daily routine). 4 механики методологии — `01_plan/study_system/METHODOLOGY.md:1-30`.
- pipeline scripts вытащены **из markdown blocks PLAN.md в реальные `.sh` файлы** в `04_pipeline/scripts/`, executable (`chmod +x`). PLAN.md остаётся master описанием; scripts — runnable реализация. Cross-ref в `04_pipeline/scripts/README.md:5-15`.
- portfolio infrastructure включает **reusable template** (`05_portfolio/_template/`), не пустую папку. Workflow создания: `cp -r _template my_project`. PORTFOLIO_CHECKLIST с 35+ acceptance gates — `05_portfolio/_template/PORTFOLIO_CHECKLIST.md:1-50`.

## Изменённые файлы

| Файл | Тип | Зачем (нетривиально) |
|------|-----|----------------------|
| `02_reference/research/ux_ui_tools_landscape_2026.md` | new (944 l) | Карта 11 слоёв, не дубль master research |
| `02_reference/research/production_workflow_deep_dive_2026.md` | new (965 l) | Методологии+кейсы Linear/Airbnb/Stripe/Notion |
| `02_reference/research/mcp_for_design_2026.md` | new (624 l) | MCP servers (5 категорий) — отдельно от figma_write_to_canvas (тот про Figma MCP детально) |
| `02_reference/research/README.md` | new (122 l) | Нумерованный индекс (compromise vs physical rename) |
| `01_plan/study_system/*.md` | new (7 files, 3281 l) | Operational layer над LEARNING_PATH |
| `03_practice/README.md` + `journal/*` + 5 weekly READMEs | new (10 files, ~1100 l) | Infrastructure для user-content |
| `04_pipeline/*.sh` + `*.md` | new (9 files, ~900 l) | Executable scripts вытащены из PLAN.md + READMEs |
| `05_portfolio/README.md` + `_template/*` + capstone/README | new (6 files, ~750 l) | Reusable template + checklist |
| `INDEX.md` | mod | Updated empty-folder sections с реальной структурой; статус "Готово" расширен |
| `02_reference/roadmap/07_tools_stack/01_stack_by_seniority.md` | mod | Cross-ref на ux_ui_tools_landscape_2026 + Changelog |
| `memory/project_current_state.md` | mod | Session 004 milestones, scale counters |
| `memory/reference_tools_landscape.md` | mod | 2 → 3 research-snapshots |
| `memory/reference_study_system.md` | new | Pointer на 7-file study_system |
| `memory/MEMORY.md` | mod | Added reference_study_system pointer |

## Для следующей сессии

- [ ] User open START_HERE.md → fill Quick state block (current week / day / streak)
- [ ] User: First-time setup checklist (Mobbin Pro $14, Claude Pro $20, ADPList profile, Loom, Anki/Notion для spaced repetition)
- [ ] Begin Week 1-2 Visual Fundamentals — `03_practice/week_01_02_visual_fundamentals/README.md` имеет полный spec
- [ ] При следующем save-session — обновить `memory/project_current_state.md` с прогрессом (week 1 deliverable shipped)
- [ ] Когда user спросит про tools/methodology/MCP/study system — open соответствующий research-snapshot или study_system file через decision tree в `memory/reference_*.md`

## SUPERSEDED от предыдущих sessions

(нет)

## Cross-references (этот файл)

- [`../README.md`](../README.md) — session journal index
- [`../2026-04-21/session_003_cowork_izde_setup.md`](../2026-04-21/session_003_cowork_izde_setup.md) — предыдущая (Izde production workflow)
- [`../../../01_plan/study_system/START_HERE.md`](../../../01_plan/study_system/START_HERE.md) — daily entry для следующих сессий
