# CONCEPTS_MAP — DAG ключевых концепций UX/UI

> Не глоссарий. **Граф зависимостей**: какие концепции нужно понять перед какими. Используй чтобы знать, что учить дальше + не пропустить prerequisites.

## TL;DR

UX/UI содержит ~80 ключевых концепций. Они формируют DAG (directed acyclic graph) с **8 фундаментальных корневых концепций** (без них рушится всё) и расширяющимся деревом до specialized topics. Этот файл показывает иерархию + ключевые слова + где в roadmap + связи с другими концепциями.

**Используй:** перед чтением roadmap-файла найди концепцию здесь → проверь prerequisites → если есть unknown — прочитай их сначала.

---

## 1. Корневые концепции (фундамент, без них рушится)

Эти 8 концепций — обязательны до week 3. Если непонятно — дальше всё мимо.

### 1.1 Visual hierarchy

**Что:** в каждом экране есть ranking важности — что user смотрит first, second, third.

**Ключевые слова:** F-pattern, Z-pattern, focal point, emphasis, squint test.

**Where:** [`04_ui_design/04_visual_hierarchy.md`](../../02_reference/roadmap/04_ui_design/04_visual_hierarchy.md)

**Backend analog:** log levels (ERROR > WARN > INFO > DEBUG) — visual emphasis is the same idea.

**Зависит от:** —
**Влияет на:** typography, color, layout, all UI design files

### 1.2 Contrast / Repetition / Alignment / Proximity (CRAP)

**Что:** 4 принципа Robin Williams — основа любого хорошего дизайна.

**Ключевые слова:** CRAP, Williams' principles, design fundamentals.

**Where:** [`04_ui_design/06_design_principles.md`](../../02_reference/roadmap/04_ui_design/06_design_principles.md)

**Backend analog:** SOLID principles. Не правила-инструкции, а quality dimensions.

**Зависит от:** Visual hierarchy
**Влияет на:** ВСЁ (typography, color, layout, components)

### 1.3 Affordances / Signifiers (Don Norman)

**Что:** affordance = что объект **может** делать (door has affordance "push"). Signifier = visual hint **как** использовать (door handle shape).

**Ключевые слова:** affordance, signifier, perceived affordance, mental model.

**Where:** [`01_foundation/05_visual_perception_gestalt.md`](../../02_reference/roadmap/01_foundation/05_visual_perception_gestalt.md)

**Backend analog:** API method names + types. `getUserById(id: string)` — type signature is signifier of affordance.

**Зависит от:** —
**Влияет на:** interaction patterns, forms, edge states, microinteractions

### 1.4 Mental models (Don Norman)

**Что:** users have **predictions** of how UI works based on prior experience. Match mental model = intuitive. Break = confusion.

**Ключевые слова:** mental model, conceptual model, system image, gulf of evaluation, gulf of execution.

**Where:** [`01_foundation/04_user_psychology.md`](../../02_reference/roadmap/01_foundation/04_user_psychology.md)

**Backend analog:** API design — `POST /users` user expects to **create**, not **list**.

**Зависит от:** —
**Влияет на:** affordances, IA, navigation patterns, conventions

### 1.5 Cognitive load (Sweller, 1988)

**Что:** mind has limited working memory (~4±1 items). Too much UI = overload = abandonment.

**Ключевые слова:** intrinsic / germane / extraneous load, Miller's Law (7±2 → updated 4±1), chunking.

**Where:** [`01_foundation/04_user_psychology.md`](../../02_reference/roadmap/01_foundation/04_user_psychology.md)

**Backend analog:** complexity budget. Like memory budget, but for user attention.

**Зависит от:** —
**Влияет на:** layout, IA, forms (chunking), onboarding, dashboards

### 1.6 Gestalt principles

**Что:** Brain perceives groups, not isolated elements. 6 principles: proximity, similarity, closure, continuation, figure-ground, symmetry.

**Ключевые слова:** proximity, similarity, closure, continuity, figure-ground, common fate, prägnanz.

**Where:** [`01_foundation/05_visual_perception_gestalt.md`](../../02_reference/roadmap/01_foundation/05_visual_perception_gestalt.md)

**Backend analog:** namespace organization, module boundaries.

**Зависит от:** —
**Влияет на:** layout, spacing, grouping, card design, component composition

### 1.7 Fitts's Law

**Что:** time to acquire target = function of distance and size. Big + close = fast. Small + far = slow + frustrating.

**Ключевые слова:** Fitts, target size, touch target (44pt iOS / 48dp Android), reachability.

**Where:** [`01_foundation/03_laws_of_ux.md`](../../02_reference/roadmap/01_foundation/03_laws_of_ux.md)

**Backend analog:** caching closer to user (CDN edge) — same model: distance × cost.

**Зависит от:** —
**Влияет на:** mobile design, button sizes, navigation placement, form fields

### 1.8 Jakob's Law

**Что:** users spend most time on OTHER apps. Your app should match conventions, not innovate UI.

**Ключевые слова:** convention over innovation, prior experience, recognition over recall.

**Where:** [`01_foundation/03_laws_of_ux.md`](../../02_reference/roadmap/01_foundation/03_laws_of_ux.md)

**Backend analog:** REST conventions over custom RPC — engineers know GET/POST.

**Зависит от:** mental models
**Влияет на:** patterns selection, navigation, naming, icons

---

## 2. Tier 2 — Visual Craft (week 1-4)

### 2.1 Typography

**Concepts:**
- Typeface vs font (Helvetica vs Helvetica Bold 14pt)
- Modular scale (1.125, 1.25, 1.333, 1.5 — типичные ratios)
- Line-height (1.4-1.6 для body)
- Tracking / leading (letter-spacing / line-height)
- x-height
- Cyrillic vs Latin compatibility (важно для travel/housing RU)
- Variable fonts

**Where:** [`04_ui_design/01_typography.md`](../../02_reference/roadmap/04_ui_design/01_typography.md)

**Зависит от:** Visual hierarchy, Cognitive load (readability)
**Влияет на:** layout, color (contrast), all UI

### 2.2 Color theory

**Concepts:**
- HSL / OKLCH (perceptually uniform spaces)
- Brand color + accent + neutrals + semantic
- Color contrast ratio (WCAG 4.5:1 для body, 3:1 для large)
- Dark mode considerations
- Cultural color meanings (red = danger / luck depending on culture)
- Color blindness (8% мужчин deutan)

**Where:** [`04_ui_design/02_color_theory.md`](../../02_reference/roadmap/04_ui_design/02_color_theory.md)

**Зависит от:** Visual hierarchy
**Влияет на:** accessibility, design tokens, theming

### 2.3 Layout, grids, spacing

**Concepts:**
- 8px grid (или 4px sub-grid)
- 12-column adaptive grid
- Breakpoints (360 / 768 / 1024 / 1440)
- Container queries (modern CSS)
- Auto Layout (Figma) ≈ Flexbox
- Vertical rhythm (baseline grid)

**Where:** [`04_ui_design/03_layout_grids_spacing.md`](../../02_reference/roadmap/04_ui_design/03_layout_grids_spacing.md)

**Зависит от:** Gestalt (proximity)
**Влияет на:** responsive design, design tokens (spacing scale), all UI

### 2.4 Iconography

**Concepts:**
- Icon grid (16 / 20 / 24 / 32 px)
- Stroke vs filled
- Icon libraries: Lucide, Heroicons, Phosphor
- Custom set vs library
- Иконки vs labels (always pair on first use)

**Where:** [`04_ui_design/05_iconography_imagery.md`](../../02_reference/roadmap/04_ui_design/05_iconography_imagery.md)

**Зависит от:** Visual hierarchy
**Влияет на:** components, visual language

---

## 3. Tier 3 — UX Process (week 3-7)

### 3.1 User personas / Job stories

**Concepts:**
- Cooper personas (rich narrative)
- Proto-personas (lightweight, no research)
- Jobs-to-be-Done (Christensen / Klement)
- Job stories: «When [situation], I want to [motivation], so I can [outcome]»
- Forces of progress

**Where:** [`02_ux_research/03_personas_jtbd.md`](../../02_reference/roadmap/02_ux_research/03_personas_jtbd.md)

**Зависит от:** User psychology, Mental models
**Влияет на:** user flows, feature prioritization

### 3.2 Information Architecture (IA)

**Concepts:**
- 4 systems: organization, labeling, navigation, search
- Card sorting (open / closed / hybrid)
- Tree testing (validate IA without UI)
- Sitemap

**Where:** [`03_ux_design/01_information_architecture.md`](../../02_reference/roadmap/03_ux_design/01_information_architecture.md)

**Backend analog:** database schema design — 1NF / 2NF / 3NF analog для контента.

**Зависит от:** User personas, Mental models, Cognitive load
**Влияет на:** user flows, navigation patterns

### 3.3 User flows

**Concepts:**
- Task flow vs screen flow vs wireflow
- Happy path + edge cases
- Decision diamonds (yes/no branches)
- Entry / exit points

**Where:** [`03_ux_design/02_user_flows.md`](../../02_reference/roadmap/03_ux_design/02_user_flows.md)

**Backend analog:** state machine + sequence diagram.

**Зависит от:** IA, User personas
**Влияет на:** wireframes, prototypes

### 3.4 Wireframes / Prototypes

**Concepts:**
- Fidelity levels: paper sketch → lo-fi → mid-fi → hi-fi → code prototype
- Когда какой level
- Lo-fi для usability testing (избегаешь pixel-perfect bias)
- Smart Animate, Variables в Figma Prototype

**Where:** [`03_ux_design/03_wireframing_prototyping.md`](../../02_reference/roadmap/03_ux_design/03_wireframing_prototyping.md), [`07_tools_stack/03_prototyping_tools.md`](../../02_reference/roadmap/07_tools_stack/03_prototyping_tools.md)

**Backend analog:** spectrum pseudocode → MVP → production code.

**Зависит от:** User flows, Visual craft (Tier 2)
**Влияет на:** usability testing, hi-fi designs, dev handoff

### 3.5 Edge states (empty / error / loading)

**Concepts:**
- 6 states per screen: empty, loading (skeleton vs spinner), error, success, default, partial
- Skeleton screens > spinners (perceived performance)
- Error message structure: what + why + recovery
- Optimistic UI

**Where:** [`03_ux_design/06_empty_error_loading_states.md`](../../02_reference/roadmap/03_ux_design/06_empty_error_loading_states.md)

**Backend analog:** error handling + null checks + Promise states.

**Зависит от:** Wireframes, User flows
**Влияет на:** all production designs

### 3.6 Onboarding / First-Run Experience (FRE)

**Concepts:**
- Aha-moment / activation metric
- Progressive disclosure
- Empty-state-as-onboarding (best pattern)
- Tutorial = anti-pattern
- Time-to-value (TTV)

**Where:** [`03_ux_design/07_onboarding_user_success.md`](../../02_reference/roadmap/03_ux_design/07_onboarding_user_success.md)

**Зависит от:** User flows, Edge states (empty)
**Влияет на:** retention metrics, capstone

### 3.7 Forms

**Concepts:**
- Single-column layout
- Top-aligned labels
- Inline validation (after blur, не on each keystroke)
- Postel's Law: be liberal in input, strict in output
- Password UX (show/hide toggle, requirements)
- Address autocomplete

**Where:** [`03_ux_design/05_forms_inputs.md`](../../02_reference/roadmap/03_ux_design/05_forms_inputs.md)

**Зависит от:** Cognitive load
**Влияет на:** accessibility, conversion optimization

---

## 4. Tier 4 — Systems Thinking (week 5-8)

### 4.1 Atomic Design

**Concepts:**
- Atoms (button, input, label) → Molecules (search bar = input + button) → Organisms (header) → Templates → Pages
- Brad Frost methodology
- Component reuse hierarchy

**Where:** [`05_design_systems/01_atomic_design.md`](../../02_reference/roadmap/05_design_systems/01_atomic_design.md)

**Backend analog:** function composition / module hierarchy.

**Зависит от:** Visual craft (Tier 2)
**Влияет на:** component architecture, design tokens

### 4.2 Design tokens (W3C DTCG spec)

**Concepts:**
- **Primitive token** (raw): `color.blue.500 = #2563EB`
- **Semantic token** (purpose): `color.action.primary → color.blue.500`
- **Component token** (specific): `button.primary.bg → color.action.primary`
- DTCG 1.0 stable (28.10.2025)
- Style Dictionary v4 build pipeline

**Where:** [`05_design_systems/02_design_tokens.md`](../../02_reference/roadmap/05_design_systems/02_design_tokens.md)

**Backend analog:** env vars (primitive) + config (semantic) + module-specific config (component).

**Зависит от:** Color theory, Typography, Layout
**Влияет на:** theming, theming, dev handoff, dark mode

### 4.3 Component architecture

**Concepts:**
- Props vs variants vs slots
- Compound components
- Polymorphic components (`<Button as={Link}>`)
- Composition over configuration
- Radix / shadcn / Base UI primitives

**Where:** [`05_design_systems/03_component_architecture.md`](../../02_reference/roadmap/05_design_systems/03_component_architecture.md)

**Backend analog:** higher-order functions / dependency injection / strategy pattern.

**Зависит от:** Atomic design, Design tokens
**Влияет на:** component dev (Storybook), Code Connect

### 4.4 Documentation & Governance

**Concepts:**
- Docs platforms: zeroheight / Supernova / Storybook docs
- RFC process для major changes
- Component maturity stages: experimental → stable → deprecated
- Contribution model (federated vs centralized)

**Where:** [`05_design_systems/04_documentation_governance.md`](../../02_reference/roadmap/05_design_systems/04_documentation_governance.md)

**Backend analog:** API versioning + deprecation policy.

**Зависит от:** Atomic, Tokens, Component arch
**Влияет на:** team scaling, DS adoption

### 4.5 Theming / versioning

**Concepts:**
- Light / dark / brand themes through semantic tokens
- SemVer для DS releases
- Deprecation lifecycle (≥2 minor versions before removal)
- Multi-brand support (Slack, Stripe pattern)

**Where:** [`05_design_systems/05_theming_versioning.md`](../../02_reference/roadmap/05_design_systems/05_theming_versioning.md)

**Зависит от:** Tokens (semantic layer обязателен)
**Влияет на:** dark mode, multi-tenant apps

---

## 5. Tier 5 — Accessibility (orthogonal, with day 1)

### 5.1 WCAG POUR (4 principles)

**Concepts:**
- **P**erceivable (visible / hearable / tactile)
- **O**perable (keyboard / time / no-seizures)
- **U**nderstandable (readable / predictable)
- **R**obust (assistive tech)
- WCAG 2.1 AA (current baseline)
- WCAG 2.2 (added: target size, focus appearance)
- WCAG 3.0 Working Draft mar 2026 (174 requirements, Bronze/Silver/Gold)

**Where:** [`06_accessibility/01_wcag_principles.md`](../../02_reference/roadmap/06_accessibility/01_wcag_principles.md)

**Backend analog:** API design principles (REST level / GraphQL spec compliance).

**Зависит от:** —
**Влияет на:** ВСЁ. Применяй с week 1, не в конце.

### 5.2 Contrast & a11y typography

**Concepts:**
- 4.5:1 для body, 3:1 для large (≥18pt or 14pt bold)
- APCA — будущий perceptual contrast (WCAG 3)
- Body 14-16px минимум
- Line-height 1.5+ для readability
- Stark / Polypane tools

**Where:** [`06_accessibility/02_contrast_typography_a11y.md`](../../02_reference/roadmap/06_accessibility/02_contrast_typography_a11y.md)

**Зависит от:** Typography, Color theory
**Влияет на:** all UI

### 5.3 Keyboard / screen reader / ARIA

**Concepts:**
- Tab order = source order (logical)
- Focus indicator (visible, ≥3:1 contrast)
- ARIA roles / labels / live regions
- Semantic HTML > ARIA (use `<button>` not `<div role="button">`)
- VoiceOver / NVDA / TalkBack workflow

**Where:** [`06_accessibility/03_keyboard_screenreader_aria.md`](../../02_reference/roadmap/06_accessibility/03_keyboard_screenreader_aria.md)

**Backend analog:** semantic API contracts + standardized error codes.

**Зависит от:** WCAG POUR
**Влияет на:** form design, modal patterns, navigation

### 5.4 Inclusive design

**Concepts:**
- Microsoft Inclusive Design Toolkit
- Permanent / temporary / situational disabilities (low vision / arm injured / one hand on subway)
- Persona spectrum
- Equity-centered design

**Where:** [`06_accessibility/04_inclusive_design.md`](../../02_reference/roadmap/06_accessibility/04_inclusive_design.md)

**Зависит от:** WCAG POUR
**Влияет на:** product strategy, broader UX thinking

---

## 6. Tier 6 — UX Research (week 7)

### 6.1 Research methods landscape

**Concepts:**
- Quant vs qual (numbers vs stories)
- Attitudinal vs behavioral (что говорят vs что делают)
- Rohrer's landscape (4 quadrants × 20 methods)
- Sample sizes (5 for usability, 30+ for tree testing, 1000+ for A/B)

**Where:** [`02_ux_research/01_methods_overview.md`](../../02_reference/roadmap/02_ux_research/01_methods_overview.md)

### 6.2 User interviews

**Concepts:**
- Recruitment (Respondent, User Interviews, Prolific)
- Interview guide structure (warm-up / core / wrap-up)
- Open-ended questions
- Laddering technique (why → why → why)
- Affinity mapping для synthesis

**Where:** [`02_ux_research/02_user_interviews.md`](../../02_reference/roadmap/02_ux_research/02_user_interviews.md)

### 6.3 Usability testing

**Concepts:**
- Moderated vs unmoderated
- 5-user rule (NN/g formula: N(1-L)^n, L≈0.31)
- RITE Method (Microsoft) — 3-5 users × 3 rounds = 99% problems
- SUS (System Usability Scale, 68 = avg)
- Tasks vs questions

**Where:** [`02_ux_research/05_usability_testing.md`](../../02_reference/roadmap/02_ux_research/05_usability_testing.md)

### 6.4 Journey mapping (CJM)

**Concepts:**
- 7 layers: stages, actions, thoughts, feelings, pain points, opportunities, channels
- Service blueprints (front-stage + back-stage)
- Experience maps (broader than journey)

**Where:** [`02_ux_research/04_journey_mapping.md`](../../02_reference/roadmap/02_ux_research/04_journey_mapping.md)

---

## 7. Tier 7 — Tools (week 5+)

### 7.1 Figma mastery

**Concepts:**
- Auto Layout (≈ Flexbox)
- Variables (4 types: Color/Number/String/Boolean)
- Components + variants + properties + slots
- Dev Mode + Code Connect
- Figma Make (AI prompt-to-code)
- Figma MCP server

**Where:** [`07_tools_stack/02_figma_mastery.md`](../../02_reference/roadmap/07_tools_stack/02_figma_mastery.md)

### 7.2 Handoff pipeline

**Concepts:**
- Dev Mode inspect
- Code Connect 1.4.4 (apr 2026)
- Storybook 9 (Vitest-powered)
- Chromatic visual regression
- Figma MCP server (50-70% dev time reduction)

**Where:** [`07_tools_stack/05_handoff_devmode_storybook.md`](../../02_reference/roadmap/07_tools_stack/05_handoff_devmode_storybook.md)

### 7.3 Motion

**Concepts:**
- Disney 12 principles → UI 8 principles
- Easing functions (cubic-bezier, spring)
- 150-400ms для UI animations
- Lottie vs Rive (when which)
- prefers-reduced-motion

**Where:** [`07_tools_stack/06_motion_rive_lottie.md`](../../02_reference/roadmap/07_tools_stack/06_motion_rive_lottie.md)

---

## 8. Tier 8 — AI Era (week 8-10)

### 8.1 AI-augmented workflow

**Concepts:**
- 70% AI / 30% designer split
- Figma Make / Google Stitch / v0 / Lovable / Bolt
- Claude Design (research preview apr 2026)
- Where AI fails: edge states, motion timing, brand nuance

**Where:** [`08_ai_era/01_ai_augmented_workflow.md`](../../02_reference/roadmap/08_ai_era/01_ai_augmented_workflow.md)

### 8.2 Prompt engineering для дизайна

**Concepts:**
- CRTCEF structure (Context, Role, Task, Constraints, Examples, Format)
- Chain-of-thought
- Few-shot examples
- Что НЕ генерить через AI

**Where:** [`08_ai_era/02_prompt_engineering_for_design.md`](../../02_reference/roadmap/08_ai_era/02_prompt_engineering_for_design.md)

### 8.3 Claude Skills + MCP ecosystem

**Concepts:**
- Skills = procedural knowledge (как делать)
- MCP = connectivity (откуда данные)
- Token economics: skill 30-50 tokens, MCP 1.5-8K/turn
- 3-layer ecosystem (skills + plugins + MCP)

**Where:** [`08_ai_era/03_claude_skills_ecosystem.md`](../../02_reference/roadmap/08_ai_era/03_claude_skills_ecosystem.md)

### 8.4 Design Engineer

**Concepts:**
- DE = дизайн + код в одной роли
- Vercel ($155-215K base), Linear, Stripe — кто нанимает
- Portfolio из production code, не Figma mockups
- Stack: shadcn + Tailwind + v0 + Code Connect + Figma MCP

**Where:** [`08_ai_era/04_design_engineer_future.md`](../../02_reference/roadmap/08_ai_era/04_design_engineer_future.md)

**Зависит от:** Tools (Figma + dev), Component arch
**Влияет на:** career path для backend-dev

---

## 9. Tier 9 — Workflow & Process (week 9-10)

### 9.1 Daily process

**Concepts:**
- 40-50% deep work
- 20-25% comms (Slack, meetings)
- 10-15% critique
- Calendar discipline
- Async-first (Loom > meeting)

**Where:** [`09_workflow/01_daily_process.md`](../../02_reference/roadmap/09_workflow/01_daily_process.md)

### 9.2 Design critique

**Concepts:**
- Observe → Interpret → Suggest framework
- Psychological safety
- Pinup (sync) vs async (Loom)
- Не approval-stamp, а craft elevation

**Where:** [`09_workflow/03_design_critique.md`](../../02_reference/roadmap/09_workflow/03_design_critique.md)

### 9.3 Stakeholder communication

**Concepts:**
- PM / engineer / leadership / client contracts
- Defending decisions: data + principle + user
- Управление вверх (managing up)
- «Disagree and commit»

**Where:** [`09_workflow/04_stakeholder_communication.md`](../../02_reference/roadmap/09_workflow/04_stakeholder_communication.md)

### 9.4 Dev handoff & QA

**Concepts:**
- Handoff = API contract (continuous, не single moment)
- Spec doc structure (overview / states / a11y / edge cases / analytics)
- Code review for design
- Visual QA pipeline (Chromatic + manual)

**Where:** [`09_workflow/05_dev_handoff_qa.md`](../../02_reference/roadmap/09_workflow/05_dev_handoff_qa.md)

---

## 10. Tier 10 — Specializations (optional, week 9-10)

### 10.1 Mobile (iOS HIG / Material 3)

**Where:** [`10_specializations/01_mobile_ios_material.md`](../../02_reference/roadmap/10_specializations/01_mobile_ios_material.md)

**Концепции:** safe areas, tab bar bottom, SF Pro / Roboto, gestures, haptic.

### 10.2 Responsive web

**Where:** [`10_specializations/02_responsive_web.md`](../../02_reference/roadmap/10_specializations/02_responsive_web.md)

**Концепции:** mobile-first, fluid typography (clamp), container queries, srcset, Core Web Vitals.

### 10.3 Dashboards / Data viz

**Where:** [`10_specializations/03_dashboards_data_viz.md`](../../02_reference/roadmap/10_specializations/03_dashboards_data_viz.md)

**Концепции:** Tufte (data-ink ratio), chart types selection, color encoding, Stephen Few.

### 10.4 SaaS / B2B

**Where:** [`10_specializations/04_saas_b2b.md`](../../02_reference/roadmap/10_specializations/04_saas_b2b.md)

**Концепции:** density vs delight, settings IA, tables, permissions UX, billing.

### 10.5 Branding

**Where:** [`10_specializations/05_branding_identity.md`](../../02_reference/roadmap/10_specializations/05_branding_identity.md)

**Концепции:** brand ≠ logo, voice chart, guidelines, rebrand reasons.

---

## 11. Tier 11 — Career (week 10)

### 11.1 Case study writing

**Where:** [`11_career/01_case_study_writing.md`](../../02_reference/roadmap/11_career/01_case_study_writing.md)

**Структура:** Problem → Research → Process → Solution → Outcome. 800-2000 слов. Thinking > pixels.

### 11.2 Portfolio structure

**Where:** [`11_career/02_portfolio_structure.md`](../../02_reference/roadmap/11_career/02_portfolio_structure.md)

**Платформы:** read.cv, Notion, Framer. First impression <5s, 3-4 case studies.

### 11.3 Interview prep

**Where:** [`11_career/03_interview_prep.md`](../../02_reference/roadmap/11_career/03_interview_prep.md)

**4 components:** portfolio review, whiteboard, take-home, behavioral. STAR method.

### 11.4 Seniority

**Where:** [`11_career/04_seniority_career_path.md`](../../02_reference/roadmap/11_career/04_seniority_career_path.md)

**Junior → Mid → Senior fork:** IC track vs management track. Scope меняется.

---

## 12. Master DAG — что после чего

```
Roots (must know first):
┌─────────────────────────────────────────────────┐
│  Visual Hierarchy │ CRAP │ Affordances │ Mental │
│         │            │         │            │   │
│  Cognitive Load │ Gestalt │ Fitts │ Jakob's    │
└─────────────────────────────────────────────────┘
            │           │            │
            ▼           ▼            ▼
       ┌─────────────────────────────────────┐
       │  Tier 2: Visual Craft               │
       │  Typography │ Color │ Layout │ Icon │
       └─────────────────────────────────────┘
                    │              │
                    ▼              ▼
       ┌──────────────────┐  ┌──────────────────┐
       │ Tier 3: UX       │  │ Tier 5: A11y     │
       │ IA→Flows→Wires   │  │ POUR → Contrast  │
       │ →States→Onboard  │  │ → Keyboard/ARIA  │
       └──────────────────┘  └──────────────────┘
                    │              │
                    └──────┬───────┘
                           ▼
       ┌─────────────────────────────────────┐
       │  Tier 4: Systems                    │
       │  Atomic → Tokens → Components       │
       │  → Docs/Governance → Theming        │
       └─────────────────────────────────────┘
                           │
                           ▼
       ┌─────────────────────────────────────┐
       │  Tier 6: Research                   │
       │  Methods → Interviews → Personas    │
       │  → Journey → Usability              │
       └─────────────────────────────────────┘
                           │
                           ▼
       ┌─────────────────────────────────────┐
       │  Tier 7: Tools                      │
       │  Figma → Prototyping → Handoff      │
       │  → Motion → Research tools          │
       └─────────────────────────────────────┘
                           │
                           ▼
       ┌─────────────────────────────────────┐
       │  Tier 8: AI Era                     │
       │  Workflow → Prompts → Skills/MCP    │
       │  → Design Engineer                  │
       └─────────────────────────────────────┘
                           │
                           ▼
       ┌─────────────────────────────────────┐
       │  Tier 9: Workflow                   │
       │  Daily → Agile → Critique           │
       │  → Stakeholder → Handoff/QA         │
       └─────────────────────────────────────┘
                           │
                           ▼
       ┌──────────────────┐  ┌──────────────────┐
       │ Tier 10: Spec    │  │ Tier 11: Career  │
       │ Mobile / Web /   │  │ Case study →     │
       │ Dashboards / B2B │  │ Portfolio →      │
       │ / Branding       │  │ Interview        │
       └──────────────────┘  └──────────────────┘
```

---

## 13. Cyclical concepts (возвращаешься повторно)

Некоторые концепции углубляются с каждым tier'ом:

- **Hierarchy:** typography → DS layers → IA → product strategy
- **Consistency:** spacing → component variants → DS tokens → multi-brand theming
- **Feedback:** affordances → microinteractions → critique → user research
- **Constraints:** WCAG → device sizes → performance budget → business

Не проблема. Это natural — углубление понимания через application.

---

## 14. «Я застрял» protocol

Если конкретная концепция не понятна:

1. **Reread** roadmap-файл на 2x скорости — иногда первый раз был tired/distracted
2. **Feynman** — попробуй объяснить на бумаге через programming аналогию
3. **Claude prompt** (см. [`METHODOLOGY.md`](METHODOLOGY.md) §3.2) — concept explanation
4. **Mobbin example** — найди real-world пример, где эта концепция применена
5. **ADPList session** — если 1-4 не помогло, спроси ментора напрямую

Не пропускай. Каждая корневая концепция — load-bearing.

---

## Cross-references

- [`README.md`](README.md) — карта study system
- [`METHODOLOGY.md`](METHODOLOGY.md) — как учиться (active recall, AI mentor, recovery)
- [`READING_ORDER.md`](READING_ORDER.md) — порядок чтения 56 файлов
- [`PROGRESS_TRACKER.md`](PROGRESS_TRACKER.md) — weekly checkboxes
- [`../LEARNING_PATH.md`](../LEARNING_PATH.md) — 10-week план

## Changelog

- **2026-05-01** — создан как DAG ключевых концепций. 11 tiers от 8 корневых до career-уровня. Каждая концепция: что / ключевые слова / where in roadmap / backend analog / зависит от / влияет на.
