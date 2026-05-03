# Session 005 — 2026-05-04

**Mode:** DEEP (score: 1655)
**Ветка:** main (no git)
**Продолжение:** session_004 (study_system + infrastructure)
**Тема:** MAJOR REORG — roadmap + research → unified knowledge base (15 sections, 156 files, 76K строк)
**Статус:** Phase 1 завершён; Phase 2 (external refs update) deferred

## TL;DR

Полная реструктуризация `02_reference/`: roadmap (56 файлов) + research (11 файлов) объединены в единый knowledge base `02_reference/research/` из 15 thematic sections, 156 файлов, 76,388 строк, 550 cross-refs. ~85 новых deep-dive файлов созданы 16 параллельными агентами в 2 batches. Старая roadmap/ папка удалена. External refs (CLAUDE.md, INDEX.md, LEARNING_PATH, study_system, practice/, .claude/rules/, docs_claude/) **намеренно не тронуты по инструкции пользователя** — отложены в Phase 2.

## Решения с WHY

| Решение | Альтернативы | WHY | Initiator | Turn | Risk if wrong |
|---------|--------------|-----|-----------|------|---------------|
| 15-section structure by knowledge TYPE (foundation/methodology/tools/cases/standards/career/resources/...) | (a) by lifecycle/use-mode (Daily/Weekly/JIT) — мой первый proposal; (b) by 6a/6b/6c letter-suffix subfolders | user explicit reject «как ты делишь мне не нравится»; backend-mind мыслит абстракциями (concept/methodology/tool) | user | T~mid | пользователь не найдёт что искал |
| Drop NN_ prefix у filenames при move (но keep NN_ в section folders) | keep `01_information_architecture.md` | semantic clarity; sed-fixable за 1 проход через Python | me | post-design | refs ломаются; нужен второй проход для catch остатков |
| Не создавать backup `_archive/` папку | cp -r research/ → _archive/research_2026-05-03/ перед mv | user explicit «и бэкап файлы тоже не трогай»; mv preserves files | user | T~late | если sed-промах — откатить только manual |
| НЕ обновлять external refs (CLAUDE.md/INDEX.md/LEARNING_PATH/PLAN/study_system/practice/.claude/rules/docs_claude) в Phase 1 | Update everything in one session | user explicit «все rules, CLAUDE.md и все индексы не трогай ты их потом обновишь» | user | T~late | broken refs пока user не запустит Phase 2 |
| 16 параллельных агентов (10+6) для batch создания 80+ deep-dive файлов | Sequential creation by main agent; 5-7 файлов на агента (per known-issue 06 #3) | physically impossible solo за одну сессию; parallelism × ≤7 файлов на агента не вызвал stall | me | post-confirm | один агент завис бы — fall back на ≤5 файлов в batch 2 |
| Использовать Python для cross-ref update (не sed) | sed -i с complex BRE regex | macOS sed quirks с alternation + `\1` references; Python explicit и debuggable; 2 прохода (drop NN_ → remap remapping) | me | T~early | sed-only мог пропустить research_remap (which нужен второй pass) |
| Создать START_HERE.md + INDEX_BY_WEEK.md + переписать README.md внутри research/ | Только README; пользователь обновит entry points позже | research/ — единственная не-master папка не запрещённая user instruction; entry points критичны для navigation | me | finalize | если user захочет другие — easily replace |
| memory files обновить (project_current_state с новой структурой) + flag stale (architecture_summary, tools_landscape) | Не трогать memory вообще | memory не master doc; stale-flagging безопасно; future Claude нужен ground truth | me | finalize | если user читает memory без recent context — увидит ⚠ STALE markers |

## Открытия (скрытое/неочевидное)

- **Cross-refs update требовал 2-pass approach.** Первый Python script (drop NN_ prefix + folder remap) поймал 309/374 refs. Второй pass нужен потому что:
  - `../roadmap/` — старые в-roadmap refs (когда research files ссылались на roadmap), 36 случаев
  - `../../research/X.md` — старые в-research refs (когда research files ссылались друг на друга через research/ root prefix), 22 случая
  - `./X.md` — in-folder refs у research files (теперь research files в подпапках) — 7 случаев
  → `02_reference/research/02_ux_research/baymard_institute_2026.md` имел 9 битых refs single file → resolved Python.
- **Mobbin данные verified:** 600K+ screens, 1150+ apps, Pro $14/мес annual (+91% YoY price increase per SpendHound). Изначально в моём audit было «600K+ screens, 1600+ apps» — реальное число 1150 (не 1600). Зафиксировано в `08_reference_libraries/mobbin_deep_dive.md`.
- **v0 ARR conflict:** в моём промпте для агента было «$400M ARR Feb 2026» для v0 — это было wrong, $400M это **Lovable**. v0 = ~$42M ARR (industry estimate). Агент поймал и исправил в `09_ai_design_tools/v0_vercel_react_ui.md` + `bolt_new_lovable.md`.
- **Screenlane перестал существовать как separate product** — `screenlane.com` 301 redirect на `pageflows.com` (acquisition 2024-2025). Зафиксировано в `08_reference_libraries/screenlane_screensdesign.md`.
- **DesignVault мёрджнут** — `designvault.io` 301 redirect на `screensdesign.com`. Файл переориентирован на «personal swipe file» концепцию (Eagle $30 lifetime, Raindrop, Notion DB).
- **EAA enforcement дата 28.06.2025** уже в силе (8 месяцев перед сессией). Travel apps in-scope.
- **Spotify Encore EncoreGPT** — точное название НЕ подтверждено в primary sources; агент пометил CONFIDENCE: LOW.
- **Файлы вышли за норму 400-700 строк** в 5 случаях, оправдано: travel_housing_app_playbook (1086 — capstone reference), code_connect_practical_workflow (987 — hands-on с code examples), components part1/2 (870/944 — visual specs), ux_testing methods (783 — math + funnel), design_prompts_library (702 — 9 prompt categories).

## Метрики / Numbers

| Что | Было | Стало | Источник |
|-----|------|-------|----------|
| Knowledge files в 02_reference/ | 67 (56 roadmap + 11 research) | 156 (unified в research/) | bash count |
| Total lines | ~35,800 | 76,388 | wc -l |
| Sections | 11 (roadmap) + flat (research) | 15 thematic | bash count |
| Cross-refs internal | 289 (research only) | 550 (across 156 files) | Python verifier |
| Broken cross-refs after fix | n/a | 0/550 | Python script |
| Tools/sources covered | ~100 fragments | ~200+ deep-dives | manual audit |
| Parallel agents в одну message | 6 (в Session 002) | 10 (Batch 1), 7 (Batch 2) | Task calls |
| Agent batches | 1 stalled (11 files) | 2 successful (5-6 files/agent) | log |
| Python cross-ref update passes | n/a | 2 (309 + 65) | script outputs |

## Внешние источники / Research

| Факт | Источник | Применимость |
|------|---------|--------------|
| EAA enforcement 28.06.2025 | europa.eu/EUR-Lex Directive 2019/882 | mandatory compliance для travel/SaaS B2C в EU; recorded в `06_accessibility/eaa_2025_compliance.md` |
| Lovable $400M ARR Feb 2026, $6.6B valuation, 146 employees, $2.77M ARR/employee | TechCrunch + Lenny's Newsletter | best ARR/employee ratio в SaaS history; recorded в `09_ai_design_tools/bolt_new_lovable.md` |
| v0 by Vercel ~$42M ARR (NOT $400M — common confusion с Lovable) | Vercel public + industry estimates | corrected myth recorded в `09_ai_design_tools/v0_vercel_react_ui.md` |
| Vercel Senior DE base $196-294K SF | vercel.com/careers public listings | salary band benchmark в `13_career/design_engineer_career_path.md` |
| Linear 4-stage interview включая paid 2-5 day work trial | Glassdoor + Linear careers | unique hiring process; recorded в `13_career/interview_for_backend_to_designer.md` |
| Stripe AI prohibited во время interview, no LeetCode | Glassdoor recent 2025 | hiring guideline; recorded в `13_career/interview_for_backend_to_designer.md` |
| WebAIM Survey #10: JAWS 40.5% / NVDA 37.7% / VoiceOver iOS 70.6% mobile | webaim.org/projects/screenreadersurvey10 | screen reader market share для testing priority; recorded в `06_accessibility/screen_readers_voiceover_talkback_nvda.md` |
| Storybook 9 release Jun 2025: Vitest partnership, единый Test widget, 50% smaller bundle | storybook.js.org blog | DS infrastructure; recorded в `07_design_tools/storybook_chromatic_workflow.md` |
| DTCG Format Module 1.0 stable released 2025-10-28 (v2025.10) | designtokens.org/tr/drafts/format | DS tokens standard; recorded в `05_design_systems/dtcg_design_tokens_2026_state.md` |
| Spotify Encore: 105→3 buttons, 36→4 track rows, 159 vars × 13 modes = 1843 token values | spotify.design «Three Years On» | DS consolidation case study в `05_design_systems/spotify_encore_mcp_first_ds.md` |
| Airbnb Lottie origin 2016 hackathon (Brandon Withrow, Salih Abdul-Karim, named after Lotte Reiniger) | withrow.io/lottie + Airbnb Tech Blog | motion library history в `05_design_systems/airbnb_dls_dna_evolution.md` |
| Linear redesign 2026-03: warmer gray, OKLCH custom picker, dev toolbar | linear.app/now + Karri Saarinen Twitter | design culture case study в `11_practice_workflow/linear_design_culture.md` |
| Stripe OKLCH migration (CIELAB 2017 paper → OKLCH 2024-2025), Code Mode UI Feb 2026 reveal | stripe.com/blog/accessible-color-systems + Department of Product | Stripe DE case в `11_practice_workflow/stripe_design_engineering.md` |
| IxDF $264/yr (с 3 months free promo $198), NN/g UX Cert $6,400-7,500 base, Maven cohorts $295-1,990 | platforms public pricing | course budget guidance в `14_learning_resources/courses_and_certifications.md` |
| Code Connect 1.4.4 (apr 2026) добавил `--force` flag, Storybook discovery improvements | npm @figma/code-connect changelog | DS handoff workflow в `05_design_systems/code_connect_practical_workflow.md` |

## Отвергнутые подходы

| Подход | kind | Причина отказа | Кто отверг | Commit (if TRIED) |
|--------|------|----------------|------------|-------------------|
| Структура **по lifecycle/use-mode** (`01_master/`, `02_weekly_deep_reads/`, `03_daily_reference/`, `04_one_time_setup/`, `05_just_in_time_lookup/`, `06_pipeline_only/`, `07_career_post_capstone/`) | USER-REJECTED | «как ты делишь мне не нравится, раздели по типам знаний» | user | — |
| Подпапки с **letter-based suffixes** `6a_books/`, `6b_courses/`, `6c_articles/` | USER-REJECTED | «6a-6g вот так не надо делать то есть именование не нравитс» | user | — |
| **Phased approach с 130-140 часами** estimation для full execution | USER-REJECTED | «ты в этом уверен??? мне кажется критическая честность тут не к чему так как ты до этого относительно быстро все делал так что тайлайн мне кажется ты лжешь» | user | — |
| **Symlinks** для backwards-compat external refs | CONSIDERED | overkill; user accepted broken external refs (Phase 2 deferred) | me | — |
| Пре-flight **backup `_archive_2026-05-03/`** перед reorg | USER-REJECTED | «и бэкап файлы тоже не трогай»; mv preserves files; risk acceptable | user | — |
| **Merge** existing roadmap files с новыми gap files (например `09/03_design_critique.md` + new `design_critique_methodology.md` → один файл) | USER-REJECTED | «и их не надо мержить просто проведи ту работу которую я хочу» | user | — |
| Touch master docs **(CLAUDE.md, INDEX.md, LEARNING_PATH, PLAN, study_system, practice, .claude/rules, docs_claude)** в Phase 1 | USER-REJECTED | «не трогай ты их потом обновишь» | user | — |
| Initial **flat 11-files structure** in research/ без subfolders | TRIED (briefly proposed) | пользователь хотел subfolders; flat быстро становился noise при 80+ файлов | me | — |
| Single sed pass для всех cross-refs | TRIED | macOS sed quirks с regex; пропустил 65 refs из 374 | me | (script only) |
| **Asking confirmation для 8 sub-decisions** перед execution | USER-REJECTED | «ты знаешь какой я вариант выбрал»; user устал от вопросов | user | — |

## Поправки юзера (КРИТИЧНО)

| Поправка | Контекст | Scope применения |
|----------|----------|------------------|
| «не трогай ты их потом обновишь» — exclusion list (rules/CLAUDE.md/INDEX.md/master plan files) | в ответ на мой Phase 1 plan который включал master docs update | **всегда** при reorg операциях — спросить explicit OK на master docs до touch |
| «бэкап файлы тоже не трогай и их не надо мержить» | перед Phase 1 execute | при file moves — не создавать `_archive/` без explicit ask; не мержить files без ask |
| «ты в этом уверен??? мне кажется критическая честность тут не к чему» + «тайлайн мне кажется ты лжешь» | в ответ на мой 130-140h estimate | **критично**: пользователь reads "honest timeline estimates" как rationalization/laziness; для high-confidence routine work не давать big estimates — execute и demonstrate скорость |
| «как ты делишь мне не нравится, раздели по типам знаний, по категориям и по сферам» | в ответ на мою lifecycle-based structure | для backend-dev mind: предпочитает abstraction-based categorization (concept/methodology/tool/case/standard/resource), НЕ frequency-based |
| «6a-6g вот так не надо делать то есть именование не нравитс» | в ответ на letter-suffix subfolders | избегать letter-suffix subfolder naming; numbered prefix (`01_`, `02_`) ОК для top-level, не для sub-folders |
| «за раз хочу все сделать и не тянуть» + «Option A: полная structure 150+ files» | подтверждение scope | пользователь предпочитает one-shot completeness над incremental rollout; spawn many parallel agents без ограничений; готов на token cost |
| «ты знаешь какой я вариант выбрал» (slightly frustrated) | после моего повторного 8-question confirmation | **не задавать дублирующих confirmation questions** когда pattern уже ясен из конверсации; proceed |
| «а что на счет ресурсов для изучения обучения материалы источники статьи и книги??? они же есть там или нет??» | mid-design phase | ResourcЫ — отдельный TYPE знания (где учиться), не методология; deserves dedicated category |
| «папку roadmap в архив, изучи все содрежимое... распредели все знания и опыт» | major scope expansion | пользователь хочет MERGE roadmap+research, не просто reorg research; объединение в one unified KB |

## Открытые вопросы к юзеру

- [ ] Phase 2 — когда обновлять external refs (CLAUDE.md project description, INDEX.md, LEARNING_PATH paths, PLAN, study_system READING_ORDER + PROGRESS_TRACKER, practice/week_*/, .claude/rules/03-knowledge-structure.md, docs_claude/project/architecture/PROJECT_STRUCTURE.md)? Это обязательная следующая сессия для consistency.
- [ ] Желаешь ли сохранить `_old_README.md`, `_old_ROADMAP_OVERVIEW.md`, `_old_roadmap_README.md` (3 файла в research/ root) или удалить?
- [ ] LEARNING_PATH 10-week structure был построен вокруг 11 roadmap sections — теперь 15 secций. Нужен ли redesign LEARNING_PATH или просто path-update достаточно?

## WIP / Незавершено

- [ ] **Phase 2 — external refs update** (см. project_current_state.md). Pattern: `02_reference/roadmap/NN_section/NN_file.md` → `02_reference/research/NN_section/file.md` (без roadmap/, без NN_ в filename, новые номера секций где renumbered).
- [ ] Files которые знают только старую структуру: CLAUDE.md, INDEX.md, root README.md, 01_plan/LEARNING_PATH.md, 01_plan/PLAN.md, 01_plan/study_system/* (7 files), 03_practice/week_*/README.md (5 files), .claude/rules/03-knowledge-structure.md, .claude/rules/05-workflow.md (некоторые roadmap mentions), docs_claude/project/architecture/PROJECT_STRUCTURE.md, docs_claude/project/reports/REORG_PLAN_2026-04-20.md (исторический).

## Сделано (только не-reconstruct-able per §1.5 3a)

- **2-pass Python script для cross-refs** — `02_reference/research/` → 374 refs обработаны (309 first pass + 65 second pass с research_remap). Логика второго pass нетривиальна: первый regex `/[0-9][0-9]_filename.md → /filename.md` работал, но missed `../roadmap/`, `../../research/X.md`, `./X.md` patterns которые требуют explicit research_remap dict.
- **Section renumbering decisions** не очевидны из folder structure: roadmap `07_tools_stack` → research `07_design_tools`, roadmap `08_ai_era` → research `09_ai_design_tools` (renumbered + renamed because added 08_reference_libraries), roadmap `09_workflow` → research `11_practice_workflow`, roadmap `10_specializations` → research `12_specializations_and_components`, roadmap `11_career` → research `13_career`. Inserted **new** sections: 08 (reference libraries), 10 (analytics+experimentation), 14 (learning resources), 15 (pipeline technical).
- **156 files breakdown** — 67 moved from old structure + 4 entry points (3 created + 1 README) + ~85 new deep-dive files (создано 16 параллельными агентами). Если кто-то будет считать «сколько новых» — это ~85, не 156.

## Изменённые файлы (pointer only)

| Файл | Тип | Зачем (нетривиально) |
|------|-----|----------------------|
| `02_reference/roadmap/` | DEL (вся папка) | мерж с research/ |
| `02_reference/research/01_foundation/` … `15_pipeline_technical/` | new dirs (15) | thematic structure |
| `02_reference/research/{67 moved files}` | mod (move + rename + cross-refs) | drop NN_ prefix, fix internal refs |
| `02_reference/research/{~85 new deep-dive files}` | new | gap-filling: Mobbin/Page Flows/Refero/UX Archive/Nicelydone/SaaSFrame/Screenlane/Awwwards/Dribbble caveats deep + 8 analytics tools + 10 AI tools + 5 DS vendors + 14 travel components + 4 app breakdowns + travel playbook + DTCG + EAA + screen readers + a11y tools + Linear/Stripe culture + Spotify Encore + Airbnb DLS + Code Connect + 5 design tools + DE career trio + 5 resources expanded + microinteractions + JTBD + GOV.UK service + design critique + senior workflow + foundation 4-layer + 11-layer taxonomy + DE mental |
| `02_reference/research/README.md` | mod (replaced) | new index reflecting 15 sections |
| `02_reference/research/START_HERE.md` | new | 3 reading modes entry point |
| `02_reference/research/INDEX_BY_WEEK.md` | new | per-week 1-10 reading map |
| `02_reference/research/_old_*.md` | renamed (3) | preserve old README + ROADMAP_OVERVIEW for reference |
| memory/project_current_state.md | replaced | reflect 156 files unified KB structure |
| memory/MEMORY.md | mod (2 entries flagged ⚠ STALE) | architecture_summary + tools_landscape paths obsolete |
| memory/feedback_research_depth.md | unchanged | TODO Phase 2: append «execute over discuss» rule |

## Для следующей сессии

- [ ] **Phase 2 — execute external refs update.** План: (1) sed-based mass update паттернов `02_reference/roadmap/NN_section/NN_filename.md` → `02_reference/research/NEW_SECTION/filename.md` (8-10 files: CLAUDE.md, INDEX.md, root README, LEARNING_PATH, PLAN, study_system 7 files, practice 5 READMEs, .claude/rules 3 files, docs_claude PROJECT_STRUCTURE); (2) verify через find + grep; (3) update memory project_architecture_summary с новой архитектурой; (4) update reference_tools_landscape с новыми paths; (5) update .claude/rules/03-knowledge-structure.md с новой 15-section structure; (6) update CLAUDE.md project description («156-файловая knowledge base»).
- [ ] Update `01_plan/LEARNING_PATH.md` weeks — refs на roadmap files должны указывать на research/ NEW_SECTION/file.md.
- [ ] Verify `01_plan/study_system/READING_ORDER.md` reflects new 15-section paths.
- [ ] Решить судьбу `_old_README.md`, `_old_ROADMAP_OVERVIEW.md`, `_old_roadmap_README.md` — keep или delete.
- [ ] (Optional) спросить пользователя про LEARNING_PATH redesign под 15 sections vs path-only update.

## Cross-references

- `../README.md` (sessions index) — добавлен День 4 entry для session_005
- `../../../memory/project_current_state.md` — обновлён с unified KB structure (76K lines)
- `../../../memory/project_architecture_summary.md` — flagged stale (Phase 2 to update)
- `../../../memory/reference_tools_landscape.md` — flagged stale (Phase 2 to update)
- `../2026-05-01/session_004.md` — previous session (study_system + infrastructure)
- `../2026-04-20/session_002_reorg.md` — historical reorg context (workflow-based reorg)
- `.claude/rules/06-known-issues.md` — Issue #4 «Cross-references ломаются молча» — этот сессион validated подход sed/Python для mass updates (verifier-script catches misses)

## Changelog

- 2026-05-04 — создан после Session 005 MAJOR REORG. Phase 1 complete (file moves + cross-refs internal), Phase 2 deferred (external refs update — explicit user instruction).
