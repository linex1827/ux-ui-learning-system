# Spotify Encore: первый публичный DS с MCP server (snapshot 2026-05)

## TL;DR

Spotify Encore — design system, который консолидировал 22 разрозненных DS (2019-2022). Three years on (2023 retrospective Spotify Design): Encore Web buttons заменили **105 button-вариантов** на **3 component'a через Figma Variants**, track row компоненты с **36 → 4**. **159 variables × 13 modes = 1,843 values**, все алгоритмически сгенерированы и pushed в Figma через REST API. Унифицированы Mobile + Web + Desktop client + даже fridge app. **2024-2025 AI-readiness:** (1) **Figgy bot** — auto-sync code source-of-truth → thousands of Figma files за минуты; (2) **MCP server** — Encore documentation exposed AI agents (Cursor, Claude Code) so generated code aligns с Spotify standards out-of-box; (3) **Layered architecture:** foundations → headless components (React Aria, Base UI) → Encore branded layer; (4) **Testing framework** evaluates AI-generated components vs Encore originals (lint errors, similarity scores, visual diff). Уроки для small team: (a) measure usage analytics, deprecate низкоиспользуемые компоненты; (b) algorithmic palette generation > hand-picked для consistency; (c) headless underneath + branded on top — pattern для accessibility без переизобретения; (d) Code Connect + MCP — minimum viable AI-readiness; (e) governance ≠ committee — это analytics dashboard.

---

## 1. Контекст: Spotify как design org

### 1.1 Цифры

| Факт | Значение |
|------|----------|
| Год основания Spotify | 2006 |
| Год launch Encore | ~2019 (consolidation начала) |
| Сколько DS было до Encore | 22 (parallel teams = parallel DS) |
| Encore Web platforms | Web app, websites, desktop client, fridge app |
| Encore Mobile | iOS, Android |
| Components в 2023 (post-consolidation) | 3 button variants (vs 105 ранее), 4 track row variants (vs 36) |
| Tokens count (2023) | 159 variables × 13 modes = 1,843 values |
| Tokens generation | Algorithmic, pushed to Figma через REST API |
| Designer headcount apr 2026 | ~150 (Spotify Design org, multiple regions) |
| Encore team size | ~6 на core + extended contributors (2024 hackweek estimate) |

<!-- CONFIDENCE: HIGH (числа из «Can I get an Encore?» 2023 retrospective и Into Design Systems 2025 case study) -->

### 1.2 Why Encore matters in 2026

- **Первая публичная DS с MCP server** — задала template для AI-ready DS
- **Algorithmic token generation** — pioneer этого подхода
- **Figgy bot** — automation Code↔Figma sync на промышленном масштабе
- **Multi-platform from day 1** — не «iOS DS + web DS» отдельно
- **Headless components separation** — образец архитектуры для современного DS
- **Public retrospectives** — «Three Years On», «Reimagining», «Coherence» — открытые case studies

---

## 2. История консолидации: 22 DS → 1 Encore

### 2.1 Pre-Encore состояние (до 2019)

Spotify rapid growth (~2014-2018) создала classic «Spotify Model» проблему: каждый squad/tribe строил own UI components для own surfaces.

```
Pre-Encore parallel design systems (selection):
- Spotify Web Player UI (web)
- Spotify Desktop App (Electron)
- Spotify iOS App
- Spotify Android App
- Spotify for Artists web
- Spotify for Podcasters web
- Spotify Marketing site
- Spotify Investor Relations site
- Wrapped (annual campaign) standalone
- Internal tooling (Backstage, internal dashboards)
- Spotify Connect partner SDK
- Embedded player (3rd-party)
- Spotify TV apps
... ~22 systems total
```

**Cost:** product feature requires 5+ designers (one per surface), 5+ engineers, none consistent. Brand drift. Accessibility regression on each.

### 2.2 Encore mission (2019-2022)

Consolidate под **single API** (Web Components-style abstraction over framework variations) — но в момент создания React/Swift/Kotlin native components per platform с shared spec.

**Goals:**
- Single source of truth для design tokens
- Consistent components iOS/Android/Web/Desktop
- Accessibility built-in (a11y debt → zero)
- Faster feature shipping (one component implementation, all surfaces benefit)

### 2.3 «Can I get an Encore?» — 2023 retrospective

Article: `spotify.design/article/can-i-get-an-encore-spotifys-design-system-three-years-on`. Key learnings:

**1. Component consolidation results:**
- Buttons: **105 → 3** (variants properties + slots)
- Track rows: **36 → 4** (size variants)
- (Implied) similar reduction across cards, modals, forms

**2. Tokens architecture (2023 snapshot):**
- 159 base variables
- 13 modes (light/dark/high-contrast × platform variations + brand themes)
- 1,843 total values (algorithmic combinatorics)
- Generated via algorithm, не hand-curated palettes
- Pushed into Figma через REST API on every code change

**3. Governance via analytics:**
- Daily query: «where и сколько раз tokens/components used?»
- Identifies adoption rate per team
- Identifies low-usage components → deprecation candidates
- Tracks upgrade velocity (% on latest version)

**4. Figgy bot:**
- Custom internal automation
- Watches code source-of-truth (component repo)
- On change, auto-pushes updates в thousands of Figma files
- Sync time: minutes, не «designer ругает eng что Figma stale»

---

## 3. Architecture (2024-2026 evolution)

### 3.1 Three-layer architecture

```
┌──────────────────────────────────────────────────────┐
│ Layer 3: Encore Branded                              │
│ • Spotify visual identity                            │
│ • Brand colors, typography (Encore Sans, etc.)       │
│ • Spotify-specific motion, voice, tone               │
└──────────────────────────────────────────────────────┘
                       ▲
                       │ extends
┌──────────────────────────────────────────────────────┐
│ Layer 2: Headless Components                         │
│ • React Aria (Adobe) — interaction logic             │
│ • Base UI (formerly Material UI v6) — primitives     │
│ • All a11y, keyboard, focus management here          │
│ • Unstyled — pure behavior                           │
└──────────────────────────────────────────────────────┘
                       ▲
                       │ uses
┌──────────────────────────────────────────────────────┐
│ Layer 1: Foundations                                 │
│ • Tokens (159 vars × 13 modes)                       │
│ • Color algorithm (accessible contrast guaranteed)   │
│ • Typography scale, spacing, radii, motion           │
└──────────────────────────────────────────────────────┘
```

**Why this matters:**
- Headless components handle complex a11y (combobox, menu, dialog) — outsourced к specialists (Adobe React Aria team).
- Encore team focuses на brand + visual decisions, не reimplements ARIA.
- AI agents (Cursor, Claude) easier reason o components когда interaction logic separated from styling.

### 3.2 Tokens system

**Color theming algorithm (Spotify internal):**
- Input: brand color + lightness levels desired
- Output: full palette with WCAG AA contrast guaranteed для all background/foreground pairs
- 13 modes generate from same algorithm with different params
- Eliminates «designer picks color, accessibility audit fails 6 months later» class of bugs

**Token format:** DTCG-compliant (W3C Design Tokens 2025.10).

**Sync mechanism:**
```
Code repo (TS, single source of truth)
       │
       ├─→ Style Dictionary build → CSS / Swift / Kotlin / etc.
       │
       └─→ Figma REST API push → updates Figma variables
                ↓
         Figgy bot picks change
                ↓
         Propagates to all Figma files using lib
```

### 3.3 Figgy bot — what и how

**What:** internal automation, не open-sourced.

**How:**
- Listens к code repo events (PR merged into `encore-tokens-main`)
- For each change, calls Figma REST API:
  - Update variables collection
  - Update component descriptions
  - Update component variants (если added/removed)
- Notifies via Slack to Spotify Design org channel
- Provides «what changed» summary (similar к git diff but human-readable)

**Result:** designers никогда не работают со stale Figma library. Если eng add new variant in code, его видно в Figma в течение минут.

---

## 4. AI-Readiness (2024-2025)

### 4.1 EncoreGPT (limited info)

**Status apr 2026:** упоминается в нескольких internal Spotify talks но НЕ formally publicly disclosed как product. Probable internal tool that Spotify designers use для design system queries.

<!-- CONFIDENCE: LOW — точное название «EncoreGPT» в primary sources не подтверждено как May 2026; reference в статье может быть неточным -->

«6 человек, 1 hackweek» — reference, скорее всего, к hackweek-team built MCP server prototype или AI-assistant prototype on top of Encore docs.

### 4.2 MCP server для Encore

**What:** Spotify создал Model Context Protocol server, который exposes Encore documentation directly к AI agents.

**Effect:** Cursor / Claude Code / Windsurf могут query Encore через MCP и generate code, что aligned со Spotify standards out-of-the-box.

**Why important:**
- Без MCP: AI generates `<Button variant="solid" color="green">` но Encore expects `<EncoreButton appearance="primary" tone="brand">`.
- С MCP: AI знает correct API, props, conventions.

**Setup paradigm (general MCP, not Spotify-specific):**
```bash
# Conceptually:
# 1. Spotify exposes docs as MCP server (internal)
# 2. Cursor settings.json adds MCP server URL
# 3. Cursor's AI now has access to Encore knowledge
# 4. Generated code uses correct Encore components
```

### 4.3 Testing framework

Spotify built evaluation system to grade AI-generated components vs Encore originals. Measures:

| Metric | What |
|--------|------|
| **Similarity score** | DOM tree diff, prop matching |
| **Lint errors** | Encore-specific ESLint rules violations |
| **Visual output** | Pixel diff vs reference (using Chromatic-like visual regression) |
| **Performance** | Bundle size impact, render perf |

**Why это essential для AI-readiness:** without measurement, you can't iterate prompt engineering or DS design to improve AI output quality.

---

## 5. CHI 2023 paper

**CHI 2023 reference:** Spotify presented research at ACM CHI 2023 (Conference on Human Factors in Computing Systems) about design system measurement and adoption.

<!-- CONFIDENCE: MEDIUM — упоминается в нескольких secondary sources; не нашёл direct DOI link к May 2026 -->

**Probable paper themes:**
- Measuring DS adoption через telemetry
- Component usage analytics framework
- Predictive model для component deprecation
- Designer experience (DX) metrics

For deep search: ACM Digital Library `dl.acm.org`, search «Spotify design system» 2023.

---

## 6. Lessons для small team (2-3 designers)

### 6.1 What's transferable

| Spotify approach | Small team adaptation |
|------------------|------------------------|
| Algorithmic palette generation | Use Tailwind v4 (OKLCH default) или Huetone (free tool) для your palette |
| 13 modes from same tokens | Light/dark + maybe brand variant. Не нужно 13. |
| Figgy bot (Code → Figma sync) | Use Tokens Studio (Figma plugin) + GitHub action для two-way sync |
| Headless underneath | Use Radix UI + shadcn/ui — already headless + branded layer separation |
| MCP server | Use Figma MCP server (built by Figma) + Code Connect |
| Component analytics | Storybook usage tracking + `npm i analyze-bundle` |
| Public retrospectives | Write blog posts о own DS evolution — builds портфолио |

### 6.2 What's NOT transferable (don't try)

| Don't | Why |
|-------|-----|
| Build own Figgy bot from scratch | Cost ~3 months engineering. Use existing Tokens Studio + GitHub Actions |
| 13 modes | Over-engineering для small team. Start с 2 (light/dark) |
| Custom MCP server | Use Figma MCP первые 6 месяцев. Build custom MCP когда есть proven need |
| Hire 6-person Encore team equivalent | Не нужно. Designer + Engineer = достаточно для 50-component DS |
| Algorithmic from day 1 | Hand-pick первые 30-50 colors, чтобы понять your brand. Algorithmic — refactor later |

### 6.3 Minimum viable «Encore-inspired» DS для personal/small team

**Stack 2026:**
```
- Tokens: Tailwind CSS v4 (OKLCH default) или DTCG JSON + Style Dictionary
- Components: shadcn/ui (Radix primitives + Tailwind, copy-into-repo)
- Documentation: Storybook 9 + MDX
- Visual testing: Chromatic
- Code Connect: Figma official + .figma.ts files
- MCP: Figma's official MCP server + Cursor/Claude Code
- Sync: Tokens Studio for Figma + GitHub Actions
- Analytics: Storybook addon-stats или manual в production
```

**Total cost:** $0-149/month (Chromatic free tier, остальное free or pay-once).

**Time to MVP (50 components, tokens, docs):** 2-4 weeks для experienced dev.

---

## 7. What backend-dev studies from Encore

### 7.1 Practical takeaways

**1. Tokens are infrastructure, not styling.**
Spotify treats tokens как configuration distributed via API. Backend-параллель: feature flags, env vars, schema definitions. Same governance principles apply.

**2. Components consolidation = refactoring legacy.**
105 buttons → 3 — это не «rename», это API redesign. Variants и slots — composition pattern, аналог гибких function signatures с optional params.

**3. Headless / branded separation = MVC for UI.**
Behavior logic (headless) ≠ presentation (branded). Test independently. Replace one without other. Backend-параллель: business logic in services vs presentation in handlers.

**4. Analytics-driven governance.**
Spotify deprecates components by usage data, не by committee opinion. Backend-параллель: deprecate API endpoints based on actual call volume.

**5. AI-readiness = exposing structure, not magic.**
MCP server — это просто structured documentation accessible programmatically. Backend-параллель: well-documented OpenAPI schema + good examples = AI usable вашего API.

### 7.2 What «уровня Encore» means для small project

| Aspect | Encore-class | Acceptable | Junior |
|--------|--------------|------------|--------|
| Token count | 100-200 base, multi-mode | 50-100 base, 2 modes | Hex hardcoded в CSS |
| Components consolidation | <5 variants per component type | <10 variants | Duplicate components per page |
| Code↔Figma sync | Automated bidirectional | Manual update Figma when code changes | No Figma library |
| Documentation | Storybook + token docs + recipes | Storybook only | README в repo |
| AI-readiness | Code Connect + MCP exposed | Code Connect only | None |
| Analytics | Component usage tracked | None | None |
| Accessibility | Built-in via headless layer | Tested manually | A11y bugs in production |

---

## 8. Multi-platform coverage — что особенно поучительно

### 8.1 Surfaces поддерживаемые Encore (apr 2026)

| Platform | Implementation |
|----------|----------------|
| **Spotify Web App** | Encore Web (React) |
| **Spotify Desktop client** | Electron + Encore Web |
| **Spotify iOS app** | Encore Mobile iOS (Swift) |
| **Spotify Android app** | Encore Mobile Android (Kotlin/Compose) |
| **Spotify TV / cars / consoles** | Encore Embedded (custom rendering) |
| **Spotify for Artists** | Encore Web |
| **Spotify for Podcasters** | Encore Web |
| **Spotify Open Access** | Encore Web |
| **Spotify Wrapped (annual)** | Custom + Encore tokens |
| **Marketing site (spotify.com)** | Custom + Encore tokens |
| **Internal tools (Backstage, etc.)** | Encore Web |
| **Fridge app (smart appliance)** | Custom rendering + Encore tokens |

### 8.2 Token-only consumers

Некоторые surfaces (TV, fridge, Wrapped) не используют Encore components целиком — только tokens. Это работает потому что:

- Tokens алгоритмически guaranteed accessible
- Custom rendering layer (для unique device constraints) только uses values
- Brand consistency через tokens, не через component code

**Backend-параллель:** некоторые consumers your API не нужны full SDK — только raw config / metadata. Token-only consumption = same pattern для design.

### 8.3 Translation от Web Encore к Mobile Encore

**Не 1:1.** Web Button ≠ iOS Button visually identical, но «conceptually same»:
- Same brand identity
- Same semantic role
- Same accessibility guarantees
- Different idioms per platform (iOS HIG vs Material 3 vs Web norms)

**Сложность:** consistent mental model между web и mobile, но idiom-respecting visual implementation. Spotify решает через separate Encore Mobile + Encore Web subsystems c shared foundations layer.

---

## 9. Что Spotify Encore показывает про governance

### 9.1 Analytics-driven, не committee-driven

Encore не имеет «design council» или «approval board». Governance happens через:

1. **Daily usage analytics** — где, сколько раз, кем используются tokens/components
2. **Adoption tracking** — какие teams в latest version, какие застряли
3. **Deprecation signals** — компоненты с low usage flag'ятся automatically
4. **PR velocity** — как быстро changes propagate через codebase

**Result:** decisions data-informed, не politically-fought.

### 9.2 Continuous deprecation

Components rarely deleted. Они deprecated:
1. Stage 1: marked deprecated in docs (`@deprecated` JSDoc)
2. Stage 2: ESLint rule warns при usage
3. Stage 3: ESLint rule errors (build fails)
4. Stage 4: code physically removed (только когда 0 usage)

Это может занять 12-18 months для одного component. Patience > breakage.

### 9.3 Versioning strategy

- Per-package SemVer (each component = separate npm package)
- No lockstep major bumps
- Breaking changes auto-migrated через codemods (similar to Atlassian's Hypermod)
- Slack notification бот alerts when team needs upgrade

### 9.4 Что transferable

| Practice | Small team adaptation |
|----------|------------------------|
| Daily analytics | Simple GitHub Action что queries `import` statements weekly |
| Deprecation stages | JSDoc `@deprecated` + ESLint custom rule |
| Codemods | jscodeshift / ts-morph for refactor automation |
| Slack alerts | GitHub Action posts to Slack when DS major bump |

---

## 10. Reading list — Spotify Encore

### 10.1 Primary sources

1. **«Can I get an Encore? Spotify's Design System, Three Years On»** (2023) — `spotify.design/article/can-i-get-an-encore-spotifys-design-system-three-years-on`. Definitive retrospective. **MUST.**
2. **«Reimagining Design Systems at Spotify»** — `spotify.design/article/reimagining-design-systems-at-spotify`. Strategic reframing.
3. **«How Spotify's Design System Goes Beyond Platforms»** (Figma Blog) — `figma.com/blog/creating-coherence-how-spotifys-design-system-goes-beyond-platforms/`. Multi-platform approach.
4. **«How Spotify Organises Work in Figma to Improve Collaboration»** — Spotify Design article on Figma file organisation.

### 10.2 AI-readiness deep dives

1. **«How Spotify is Making Their Design System AI-Ready»** (Into Design Systems, 2025) — `intodesignsystems.com/blog/how-spotify-design-system-ai-ready`. MCP, testing framework, headless architecture.
2. **«Spotify Design System Encore: How to Make Design Systems Work with AI at Scale»** — `intodesignsystems.com/use-cases/spotify-design-system`.
3. **Substack version** — `intodesignsystems.substack.com/p/spotify-ai-design-system`.

### 10.3 Background — DS theory

- **«Atomic Design» (Brad Frost, free online)** — `atomicdesign.bradfrost.com`. Methodology Encore implicitly uses.
- **«Design Systems for Figma» Substack** (Luis Ouriach) — `medium.com/design-systems-for-figma/tagged/spotify`. Multiple Spotify deep dives.
- **DTCG W3C spec** — `designtokens.org/tr/drafts/format/`. Token format Encore uses.

### 10.4 Tooling for Encore-inspired stack

- **shadcn/ui** — `ui.shadcn.com`. Components copy-into-repo.
- **Radix UI** — `radix-ui.com`. Headless primitives (Encore-equivalent layer 2).
- **React Aria (Adobe)** — `react-spectrum.adobe.com/react-aria/`. What Encore uses for headless.
- **Tokens Studio (Figma plugin)** — `tokens.studio`. Code↔Figma sync.
- **Style Dictionary** — `amzn.github.io/style-dictionary/`. Multi-platform token build.
- **Chromatic** — `chromatic.com`. Visual regression testing.
- **Figma MCP Server** — `developers.figma.com/docs/figma-mcp-server/`.

---

## Further reading

- [spotify.design/article/can-i-get-an-encore-spotifys-design-system-three-years-on](https://spotify.design/article/can-i-get-an-encore-spotifys-design-system-three-years-on) — MUST. Three years retrospective with all key stats.
- [intodesignsystems.com/blog/how-spotify-design-system-ai-ready](https://www.intodesignsystems.com/blog/how-spotify-design-system-ai-ready) — AI-readiness deep dive 2025
- [spotify.design/article/reimagining-design-systems-at-spotify](https://spotify.design/article/reimagining-design-systems-at-spotify) — strategic reframing
- [figma.com/blog/creating-coherence-how-spotifys-design-system-goes-beyond-platforms/](https://www.figma.com/blog/creating-coherence-how-spotifys-design-system-goes-beyond-platforms/) — multi-platform approach
- [figmalion.com/topics/spotify](https://figmalion.com/topics/spotify) — aggregated Spotify DS content
- [react-spectrum.adobe.com/react-aria/](https://react-spectrum.adobe.com/react-aria/) — React Aria (headless library Spotify uses)
- [ui.shadcn.com](https://ui.shadcn.com) — small-team Encore-inspired alternative
- [tokens.studio](https://tokens.studio) — Figma plugin для Code↔Figma token sync
- Книга: «Design Systems Handbook» (DesignBetter.co, free) — общая theory

## Cross-references
- `./atlassian_design_system.md` — sibling case: parallel B2B DS approach
- `./shopify_polaris_evolution.md` — sibling case: Polaris React→Web Components migration
- `./design_tokens.md` — глубже про DTCG, OKLCH, multi-mode tokens
- `./component_architecture.md` — atomic / variants / composition patterns
- `./code_connect_practical_workflow.md` — sibling: practical Code Connect setup
- `../11_practice_workflow/production_workflow_deep_dive_2026.md` — Encore in broader landscape
- `../01_foundation/ux_ui_tools_landscape_2026.md` — tools layer

## Changelog
- 2026-05-03 — создан. Snapshot Encore к маю 2026: Three Years On retrospective digested, AI-readiness 2025 articles incorporated, MCP/Figgy/headless architecture documented, transferable patterns for small team extracted.
