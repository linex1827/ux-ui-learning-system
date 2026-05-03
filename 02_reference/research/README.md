# 02_reference/research — master index

## TL;DR

152 файла knowledge base для backend-dev (10 yrs) → middle/senior UX/UI designer за 10 недель. Структура: 15 секций (foundation → research → UX/UI craft → systems → a11y → tools → libraries → AI → analytics → workflow → specializations → career → resources → pipeline). Этот README = карта навигации. Для нового пользователя — читать [`START_HERE.md`](START_HERE.md). Для week-by-week reading — [`INDEX_BY_WEEK.md`](INDEX_BY_WEEK.md).

---

## 1. Структура (visual tree)

```
02_reference/research/
│
├── START_HERE.md                    ← entry point для нового пользователя (3 reading modes)
├── INDEX_BY_WEEK.md                 ← per-week reading map (week 1-10 + post)
├── README.md                        ← этот файл (master index)
│
├── 01_foundation/ (10)              Mental models, frameworks
├── 02_ux_research/ (8)              Research methods + Baymard
├── 03_ux_design/ (8)                IA, flows, patterns, microinteractions
├── 04_ui_design/ (7)                Visual craft + icon libraries
├── 05_design_systems/ (14)          Atomic, tokens, DTCG, vendor systems
├── 06_accessibility/ (7)            WCAG, EAA, screen readers, tools
├── 07_design_tools/ (14)            Figma, prototyping, motion, handoff
├── 08_reference_libraries/ (10)     Mobbin, Page Flows, Refero, etc.
├── 09_ai_design_tools/ (19)         Claude, Figma AI, v0, Bolt, MCP
├── 10_analytics_experimentation/ (10) PostHog, Amplitude, A/B, funnels
├── 11_practice_workflow/ (10)       Daily, agile, critique, senior patterns
├── 12_specializations_and_components/ (12) Mobile, dashboards, travel apps
├── 13_career/ (7)                   Case study, portfolio, interview, DE path
├── 14_learning_resources/ (15)      Books, blogs, courses, communities
└── 15_pipeline_technical/ (2)       PLAN.md tech support (NOT for learning)
```

**Total: 152 файла + 3 entry points = 155 markdown files.**

---

## 2. Counts per section

| # | Section | Files | Coverage | Tier (when needed) |
|---|---|---|---|---|
| 01 | foundation | 10 | Mental models: roles, design thinking, UX laws, psychology, gestalt, AI 4-layer | Tier 1 (week 1) |
| 02 | ux_research | 8 | Methods overview, interviews, JTBD, journey, usability testing, Baymard, GOV.UK | Tier 6 (week 7-8) |
| 03 | ux_design | 8 | IA, flows, wireframing, patterns, forms, edge states, onboarding, microinteractions | Tier 3 (week 7-8) |
| 04 | ui_design | 7 | Typography, color, layout, hierarchy, iconography, design principles, icon libraries | Tier 2 (week 1-4) |
| 05 | design_systems | 14 | Atomic, tokens, DTCG, components, theming, governance + Carbon/Polaris/Fluent/Atlassian/GOV.UK/Spotify Encore/Airbnb DLS, Code Connect | Tier 4 (week 5-6) |
| 06 | accessibility | 7 | WCAG, contrast, keyboard/ARIA, screen readers, inclusive, EAA 2025, testing tools | Tier 5 (week 7-8, mandatory) |
| 07 | design_tools | 14 | Figma mastery, Dev Mode, prototyping (ProtoPie), Framer, Rive, Lottie, Storybook, Zeroheight, FigJam/Miro/Whimsical/Overflow/FlowMapp | Tier 7 (week 1+) |
| 08 | reference_libraries | 10 | Mobbin, Page Flows, Refero, UX Archive, Nicelydone, SaaSFrame, Screenlane, Design Vault, Awwwards, Dribbble caveat | Daily habit (all weeks) |
| 09 | ai_design_tools | 19 | Claude Design+Skills, Figma AI, Stitch, Uizard, Relume, Visily, UX Pilot, Framer AI, v0, Bolt, Lovable, prompts, MCP | Tier 8 (week 5+) |
| 10 | analytics_experimentation | 10 | PostHog, Amplitude, Mixpanel, Hotjar, FullStory, Contentsquare, Statsig, Optimizely, A/B methodology, booking funnels | DE differentiator |
| 11 | practice_workflow | 10 | Daily process, agile, critique, stakeholders, handoff, senior patterns + Linear, Stripe, education path | Tier 9 (ongoing) |
| 12 | specializations_and_components | 12 | Mobile (iOS/Material), responsive, dashboards, SaaS B2B, brand + Airbnb/Booking/Vrbo/Agoda/Expedia/Tripadvisor/Hopper breakdowns + travel components × 2 + capstone playbook | Capstone (week 9-10) |
| 13 | career | 7 | Case study writing, portfolio structure, interview, ladder + DE-specific portfolio, interview, career path | Tier 11 (week 10) |
| 14 | learning_resources | 15 | Books canonical 20, by topic, authors, blogs, NN/g top 50, courses, communities, podcasts, conferences, newsletters, GOV.UK, Apple/Material, Smashing, A List Apart, pattern libraries | Reference (lookup) |
| 15 | pipeline_technical | 2 | video_understanding, asr_landscape (PLAN.md tech, NOT learning) | Pipeline only |

**Master research file:** [`01_foundation/UI_UX_AI_TOOLS_2026_RESEARCH.md`](01_foundation/UI_UX_AI_TOOLS_2026_RESEARCH.md) (1099 строк) — 4-layer AI model (Ideation → Grounding → Handoff → QA), Anthropic Skills catalog, recommended stacks. **Read first if AI ecosystem questions.**

---

## 3. Decision tree — куда идти за каким знанием

```
┌─ "Я только начал, с чего начать?"
│   → START_HERE.md → Quick wins → Mode 1 (linear)
│
├─ "Я на week N LEARNING_PATH, что читать?"
│   → INDEX_BY_WEEK.md → твоя неделя
│
├─ "Хочу понять UX-теорию"
│   → 01_foundation/ → laws_of_ux.md, user_psychology.md, visual_perception_gestalt.md
│
├─ "Делаю research / интервью / journey map"
│   → 02_ux_research/ + Baymard для transactional UX
│
├─ "Делаю IA / flows / wireframes"
│   → 03_ux_design/ → information_architecture.md → user_flows.md → wireframing_prototyping.md
│
├─ "Хочу понять visual craft"
│   → 04_ui_design/ → typography.md → color_theory.md → layout_grids_spacing.md
│   → 04_ui_design/design_principles.md (CRAP)
│
├─ "Создаю design system"
│   → 05_design_systems/ → atomic_design.md → design_tokens.md → component_architecture.md
│   → vendor systems (Carbon/Polaris/Fluent) для inspiration
│
├─ "Accessibility / WCAG / EAA"
│   → 06_accessibility/ → wcag_principles.md → contrast_typography_a11y.md
│   → eaa_2025_compliance.md (mandatory June 2025)
│
├─ "Какой инструмент использовать?"
│   → 07_design_tools/ + 08_reference_libraries/ + 09_ai_design_tools/ai_tools_comparison_2026.md
│
├─ "Где искать UX-паттерны / inspiration?"
│   → 08_reference_libraries/mobbin_deep_dive.md → page_flows_user_journeys.md
│
├─ "Как использовать AI в дизайне?"
│   → 09_ai_design_tools/ai_augmented_workflow.md → ai_tools_comparison_2026.md
│   → claude_design_skills_extended.md (для Claude Code users)
│   → mcp_for_design_2026.md (MCP инфраструктура)
│
├─ "Хочу measure UX (analytics, A/B)"
│   → 10_analytics_experimentation/ → posthog_all_in_one.md (free, all-in-one)
│   → funnel_design_for_booking_apps.md (для capstone)
│
├─ "Senior workflow / production patterns"
│   → 11_practice_workflow/ → senior_workflow_patterns.md → linear_design_culture.md
│   → stripe_design_engineering.md (Design Engineer)
│
├─ "Делаю capstone (travel/housing app)"
│   → 12_specializations_and_components/travel_housing_app_playbook.md (PRIMARY)
│   → airbnb_app_breakdown_2026.md, booking_com_app_breakdown_2026.md (references)
│   → travel_app_components_part1.md, part2.md (component specs)
│
├─ "Готовлюсь к interview / portfolio"
│   → 13_career/ → portfolio_structure.md → case_study_writing.md → interview_prep.md
│   → DE specific: portfolio_for_design_engineer.md, interview_for_backend_to_designer.md
│
└─ "Какие книги / курсы / communities?"
    → 14_learning_resources/ → books_canonical_top_20.md → courses_and_certifications.md
    → key_authors_thought_leaders.md, communities_and_mentorship.md
```

---

## 4. Quick navigation

### По функциональной роли

**Mental models / theory:** [`01_foundation/`](01_foundation/) (10 files)
**Research craft:** [`02_ux_research/`](02_ux_research/) (8 files)
**UX design:** [`03_ux_design/`](03_ux_design/) (8 files)
**UI design:** [`04_ui_design/`](04_ui_design/) (7 files)
**Design systems:** [`05_design_systems/`](05_design_systems/) (14 files)
**Accessibility:** [`06_accessibility/`](06_accessibility/) (7 files)
**Tools:** [`07_design_tools/`](07_design_tools/) (14 files)
**Inspiration libraries:** [`08_reference_libraries/`](08_reference_libraries/) (10 files)
**AI tools:** [`09_ai_design_tools/`](09_ai_design_tools/) (19 files)
**Analytics:** [`10_analytics_experimentation/`](10_analytics_experimentation/) (10 files)
**Workflow:** [`11_practice_workflow/`](11_practice_workflow/) (10 files)
**Specializations:** [`12_specializations_and_components/`](12_specializations_and_components/) (12 files)
**Career:** [`13_career/`](13_career/) (7 files)
**Learning resources:** [`14_learning_resources/`](14_learning_resources/) (15 files)
**Pipeline tech:** [`15_pipeline_technical/`](15_pipeline_technical/) (2 files, NOT for learning)

### По learning phase

| Phase | Weeks | Sections |
|---|---|---|
| Foundation | 1-2 | 01, 04 (visual basics) |
| Visual craft | 3-4 | 04 (typography, color), 06 (a11y basics) |
| Systems | 5-6 | 05 (DS), 07 (Figma mastery), 09 (AI intro) |
| UX flow | 7-8 | 02 (research), 03 (UX design), 06 (a11y full), 09 (AI integration) |
| Capstone | 9-10 | 12 (travel/housing playbook), 10 (analytics), 13 (case study) |
| Post-10 | Job hunt | 11 (workflow), 13 (DE career), 09 (advanced AI) |

---

## 5. Правила работы с research/

1. **Snapshot character:** все файлы — datasets на момент создания (apr-may 2026). AI-инструменты меняются каждые 2-4 недели. **Re-verify через 2 месяца.**
2. **Cross-references mandatory:** при переименовании файла — `grep -r "old_name"` по всему проекту. Внутренние cross-refs (`../NN_section/file.md`) ломаются молча — не валидируются Markdown.
3. **Confidence markers:** на спорных утверждениях используются `<!-- CONFIDENCE: HIGH/MEDIUM/LOW -->` маркеры.
4. **Master docs special:** [`UI_UX_AI_TOOLS_2026_RESEARCH.md`](01_foundation/UI_UX_AI_TOOLS_2026_RESEARCH.md), `01_plan/LEARNING_PATH.md`, `01_plan/PLAN.md` — read-first, edit только по explicit запросу.
5. **Format:** TL;DR → numbered sections → Further reading (3-5 URL) → Cross-references (2-4) → Changelog. Target 400-700 строк per file.

---

## 6. Sources & methodology

Knowledge base построена из:

- **Apr 2026 web research** (Mobbin, Baymard, NN/g, Smashing, vendor docs)
- **Vendor-specific research** (Airbnb DLS, Spotify Encore, Carbon, Polaris, Fluent — direct sources)
- **AI tools real-time testing** (Claude Design preview, Figma Make, v0, Bolt, Lovable)
- **Production case studies** (Linear, Stripe, Notion, Airbnb, Booking deep-dives)
- **Backend-dev calibration** (analogies к React/TypeScript/distributed systems)

**Не Wikipedia copies, не AI-slop.** Каждый файл должен иметь:
- Specific numbers (cents, sec, %, dimensions)
- Named tools и cross-vendor comparisons
- Real product examples (not hypothetical)
- Working URLs in Further reading

---

## Cross-references

- [`START_HERE.md`](START_HERE.md) — entry point для нового пользователя
- [`INDEX_BY_WEEK.md`](INDEX_BY_WEEK.md) — per-week reading map
- [`../../01_plan/LEARNING_PATH.md`](../../01_plan/LEARNING_PATH.md) — 10-недельный план
- [`../../01_plan/PLAN.md`](../../01_plan/PLAN.md) — пайплайн 16 видео
- [`../../01_plan/study_system/README.md`](../../01_plan/study_system/README.md) — operational layer (active recall, spaced repetition)
- [`../../INDEX.md`](../../INDEX.md) — project-level master navigation
- [`../../CLAUDE.md`](../../CLAUDE.md) — правила работы

## Changelog

- 2026-05-03 — переписан в Phase 1 reorg. Старый README перемещён в `_old_README.md`. Новая структура — 15 секций × 152 файла + 3 entry points (START_HERE, INDEX_BY_WEEK, этот README).
