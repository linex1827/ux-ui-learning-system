# Atlassian Design System

## TL;DR

Atlassian DS — дизайн-система для B2B SaaS-продуктов: Jira, Confluence, Bitbucket, Jira Service Management, Compass. История: AUI (HTML/JS, 2010s) → ADG3 + Atlaskit (React, 2016) → текущий Atlassian Design System (2020s+) с разделением «design system component» vs «co-located product component». Технический стек: React + **Compiled CSS-in-JS** (RFC-73 migration 2024-2025), `@atlaskit/tokens` для design tokens, monorepo на Bitbucket → mirror на GitHub. Уникальная governance: ESLint plugin (`@atlaskit/eslint-plugin-design-system` с 40+ rules) + Codemod CLI (`@atlaskit/codemod-cli`) + **Hypermod** (AI-powered codemod generator). Per-component independent versioning (npm publish per package), не lockstep major. Forge платформа для third-party Atlassian apps использует тот же DS. Documentation: atlassian.design (designer-first) + atlaskit.atlassian.com (developer-first). Backend-параллель: Atlassian DS = Kafka topics + schema registry + linter — schema enforced on consumer side, codemods для major schema migrations.

---

## 1. История и mission

### 1.1 Хронология

| Год | Событие |
|-----|---------|
| 2010-2014 | Atlassian UI (AUI) — vanilla HTML/CSS/JS framework, jQuery-based. Использовался в Jira/Confluence server-versions. |
| 2014 | Первая версия Atlassian Design Guidelines (ADG) — статический style guide. |
| 2016 | **ADG 3 + Atlaskit** — большой rebrand, переход с HTML/CSS/jQuery на React. Atlaskit как монорепо UI-компонентов. |
| 2017-2019 | Atlaskit агрессивно растёт: каждая фича-команда добавляет компоненты, fragmentation. |
| 2020 | **Atlassian Design System** формально отделён от Atlaskit. atlassian.design сайт launched. Per-component versioning стандартизован. |
| 2021-2022 | `@atlaskit/tokens` package — design tokens introduced |
| 2022-2023 | ESLint plugin расширяется (40+ rules), `ensure-design-token-usage` strictly enforced |
| 2023 | Codemod CLI v1 — automated migration tool. |
| 2024 | **RFC-73**: миграция компонентов с Emotion (CSS-in-JS) на **Compiled CSS-in-JS** для performance. |
| 2024 | Hypermod tool launched — AI-assisted codemod generation, integrated с Atlassian DS migrations |
| 2025 | Compiled migration ongoing, текущая фаза |
| 2026 (apr) | DS активно используется в Jira / Confluence / Bitbucket / Forge apps |

### 1.2 Mission

Atlassian DS обслуживает three audiences:

1. **Internal Atlassian product teams** (Jira/Confluence/Bitbucket/Compass/Loom) — primary
2. **Third-party Forge developers** (плагины, marketplace apps) — secondary
3. **Open community** (open-source contributors) — tertiary

Mission: «Ensure visual + functional consistency across the Atlassian platform; let product teams focus on business logic, not button styles».

### 1.3 Зачем существует

Atlassian — large B2B SaaS suite, ~ 20-30 продуктов под одной крышей. Без DS:

- Jira's button ≠ Confluence's button (даже хотя оба синие)
- Forge app developers переизобретают каждый компонент
- Migration между продуктами (Jira → Confluence) — UX shock пользователю
- Accessibility — каждая команда reinvents wheel

DS = **shared infrastructure**: одни компоненты, одни паттерны, единый brand.

---

## 2. Архитектура (tokens / components / governance)

### 2.1 Atlaskit vs Atlassian Design System distinction

Важный nuance: **Atlaskit ≠ Atlassian Design System**.

- **Atlassian Design System (ADS)** — formal design system: tokens, components, patterns, governance, ESLint rules. Owned by central team.
- **Atlaskit** — UI component **library/monorepo**, where ADS components AND product team components co-locate. NOT a design system itself.

Atlassian moved DS components out of Atlaskit website specifically «to harden that boundary and clarify which parts belong to the design system». atlassian.design — это ADS portal. atlaskit.atlassian.com — это developer reference для всех packages (DS + product).

### 2.2 Packages structure

`@atlaskit/*` namespace, each component as separate npm package:

```
Foundational
├── @atlaskit/tokens          ← design tokens (colors, spacing, typography)
├── @atlaskit/icon            ← icon library
├── @atlaskit/theme           ← theme provider (light/dark)
├── @atlaskit/css             ← Compiled CSS utilities
└── @atlaskit/eslint-plugin-design-system

Components (DS)
├── @atlaskit/button
├── @atlaskit/textfield
├── @atlaskit/select
├── @atlaskit/checkbox
├── @atlaskit/modal-dialog
├── @atlaskit/dropdown-menu
├── @atlaskit/banner
├── @atlaskit/tabs
├── @atlaskit/tooltip
├── @atlaskit/tag
├── @atlaskit/avatar
├── @atlaskit/empty-state
├── @atlaskit/section-message
├── @atlaskit/calendar
├── @atlaskit/datetime-picker
├── @atlaskit/dynamic-table
├── @atlaskit/pagination
└── ... (~ 100+ components)

Migration tooling
├── @atlaskit/codemod-cli
└── @atlaskit/codemod-utils
```

**Per-package SemVer:**

```bash
@atlaskit/button@^21.0.0    (independent of others)
@atlaskit/tokens@^2.0.0
@atlaskit/modal-dialog@^12.0.0
```

Это противоположность Polaris (один пакет) или Carbon (монорепо c одной версией). Trade-off: гибкость в апгрейде vs сложность dependency graph.

### 2.3 Tokens (`@atlaskit/tokens`)

Two-layer система:

```typescript
// Primitive tokens (raw)
'color.background.brand.bold' = '#0052CC'
'color.text.subtle' = '#42526E'
'space.100' = '8px'
'border.radius' = '3px'

// Semantic tokens (через ESLint rule enforced)
import { token } from '@atlaskit/tokens';

const buttonBg = token('color.background.brand.bold', '#0052CC');
//                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^   ^^^^^^^
//                     token reference                fallback (для legacy)
```

**Critical:** ESLint rule `ensure-design-token-usage` запрещает hardcoded colors. Каждый цвет должен быть `token('...')`. Failing → CI красный.

### 2.4 ESLint plugin: governance в коде

`@atlaskit/eslint-plugin-design-system` — 40+ rules. Examples:

| Rule | Что делает |
|------|-----------|
| `ensure-design-token-usage` | Запрещает hardcoded colors / spacing, требует `token('...')` |
| `no-deprecated-imports` | Запрещает import deprecated компонентов |
| `no-banned-imports` | Запрещает import internal/private модулей |
| `no-direct-use-of-web-platform-drag-and-drop` | Запрещает native HTML5 drag/drop, требует use `@atlaskit/pragmatic-drag-and-drop` |
| `no-html-button` | Запрещает `<button>`, требует `<Button from '@atlaskit/button'>` |
| `no-html-input` | Аналогично для `<input>` |
| `use-heading-counter` | Заставляет использовать accessible heading hierarchy |
| `no-banned-jsx-elements` | Custom list заблокированных JSX элементов |
| `no-empty-styled-expression` | Запрещает empty `styled` calls |
| `no-deprecated-imports` | Migration helper |

Все rules — **enforcement via lint**. Если ваш код не проходит — CI failed, PR не merge'ится.

### 2.5 Codemod CLI (`@atlaskit/codemod-cli`)

Для **major migrations** (e.g., button v20 → v21 changes prop API):

```bash
npx @atlaskit/codemod-cli --parser tsx --transform=button-v21 ./src
```

Делает AST transformation: rename props, restructure JSX, handle edge cases. Замена manual find-and-replace (которое легко ломается в TS).

**Workflow:**

1. Atlassian DS team выпускает major version (e.g., `@atlaskit/button@21.0.0`)
2. В changelog указан codemod: `npx @atlaskit/codemod-cli --transform=button-v21`
3. Внутренние команды запускают codemod, получают automatic migration на 80-90%
4. Manual cleanup для edge cases (~ 10-20%)

Без codemods миграция Jira (1M+ LOC) на новый button заняла бы недели. С codemods — часы.

### 2.6 Hypermod: AI-powered codemod generation

[Hypermod.io](https://www.hypermod.io) — внешний tool, тесно интегрированный с Atlassian DS:

- Описываешь transformation на English («Replace all `<Button color="primary">` with `<Button appearance="primary">`»)
- Hypermod использует LLM + jscodeshift для генерации codemod скрипта
- Запускаешь как обычный codemod

Это **демократизация** AST manipulation — раньше требовалось знать AST + jscodeshift, теперь NL-driven.

Atlassian DS использует Hypermod внутренне для генерации community codemods.

### 2.7 Compiled CSS-in-JS migration (RFC-73)

В 2024 Atlassian начал large RFC-73 миграцию: **Emotion → Compiled**.

**Why:**
- Emotion — runtime CSS-in-JS, slow на больших страницах
- Compiled (in-house Atlassian library) — build-time CSS extraction, atomic classes
- 30-50% быстрее first paint

```tsx
// Before (Emotion)
import { css } from '@emotion/react';

const buttonStyles = css({
  backgroundColor: token('color.background.brand.bold'),
  padding: token('space.100'),
});

// After (Compiled)
import { css } from '@compiled/react';

const buttonStyles = css({
  backgroundColor: token('color.background.brand.bold'),
  padding: token('space.100'),
});
```

API почти identical, миграция через codemods. Цель: complete by end of 2025-2026.

### 2.8 Governance

**Central DS team:**
- ~ 15-20 человек (designers + engineers + content writers)
- Owns: tokens, foundational components, ESLint plugin, codemod CLI
- Reviews: API changes, breaking changes, RFCs

**Federated contributions:**
- Product teams могут добавлять components в Atlaskit (но не в DS proper)
- DS team curates: что переходит в official ADS
- Migration path: «product component» → «ADS candidate» → «ADS official» (~ 6-12 months)

**RFC process:**
- Major changes (новый component, breaking API) — RFC на developer.atlassian.com community
- Public discussion 2-4 weeks
- DS team takes final call

---

## 3. Технический стек

### 3.1 React + Compiled CSS-in-JS

- React 18+
- TypeScript-first
- **Compiled** (in-house, github.com/atlassian-labs/compiled) — build-time CSS-in-JS, atomic CSS extraction
- Babel/SWC plugin для extraction

### 3.2 Bitbucket monorepo + GitHub mirror

Atlassian internal monorepo на Bitbucket (eat your own dog food). Public GitHub mirror для community visibility (atlassian/atlaskit-mk-2 + various forks).

Why Bitbucket: Atlassian sells Bitbucket, must use it internally.

### 3.3 Per-package npm publish

Each `@atlaskit/*` package — separate npm publish, independent semver. CI tooling (Lerna-like, but custom) handles publishing affected packages on merge.

### 3.4 Storybook + dedicated docs

- atlaskit.atlassian.com — Storybook-like reference, с code examples
- atlassian.design — designer-first portal, foundations + patterns
- Каждая packageимеет own Storybook story file

### 3.5 Forge integration

Forge — Atlassian's serverless platform для third-party apps. Forge UI Kit использует Atlassian DS компоненты internally:

```tsx
// Forge app
import { Button, TextField } from '@forge/react';

// Под капотом - те же @atlaskit/* компоненты, но sandboxed
```

Это даёт third-party apps native look без install dependencies manually.

---

## 4. Ключевые принципы

### 4.1 Independent versioning

Каждый компонент — своя версия. Trade-off:
- **Pro:** team может upgrade button independently от modal
- **Pro:** breaking change в одном — не блочит остальные
- **Con:** dependency graph complex, version conflicts возможны
- **Con:** harder to «sync» entire DS до конкретной даты

Atlassian's bet: гибкость > simplicity для large monorepo.

### 4.2 Lint-enforced consistency

`ensure-design-token-usage` ESLint rule — символ governance philosophy: «не trust developer to follow guidelines, **enforce guidelines in code**». Это **shift-left governance** — issues caught на лоу-cost этапе (lint), а не в code review или production.

### 4.3 Codemod-first migrations

Никогда не выпускать breaking change без codemod. Это **commitment to consumers**. Если codemod невозможен — переосмыслить change.

### 4.4 Federation over centralization

Не каждый component должен быть в central DS. Product teams могут maintain own components в Atlaskit. DS team **curates**, не controls. Это масштабируется на 30+ products лучше, чем strict gatekeeping.

### 4.5 Eat your own dog food

Atlassian uses Bitbucket internally. Forge apps use Atlassian DS. Это создаёт tight feedback loop: bug в DS → попадает в Jira → fix immediately.

---

## 5. Notable patterns (5 уникальных)

### 5.1 ESLint plugin как governance

Уникальный для DS-индустрии level энфорсмента. Большинство DS полагаются на documentation + code review. Atlassian: **lint-enforced**.

```json
// .eslintrc.json
{
  "extends": ["plugin:@atlaskit/design-system/recommended"],
  "rules": {
    "@atlaskit/design-system/ensure-design-token-usage": "error",
    "@atlaskit/design-system/no-deprecated-imports": "error",
    "@atlaskit/design-system/no-direct-use-of-web-platform-drag-and-drop": "warn"
  }
}
```

CI рдит rules как `error` → cannot merge with hardcoded colors.

### 5.2 Hypermod AI-powered codemods

Уникальный workflow — natural language → AST transformation:

```
User: «In all .tsx files, replace `<Button color="primary">` with `<Button appearance="primary">`»

Hypermod: [generates jscodeshift code]
> Apply transformation? [y/N]

User: y

> Modified 247 files in src/
```

Это **дешевизна migration tooling**: раньше DS engineer 2-3 дня писал codemod, теперь Hypermod сгенерирует за 5-10 минут.

### 5.3 Pragmatic drag-and-drop library

Atlassian был known for `react-beautiful-dnd` (kanban DnD library). Они deprecated её в favor of `@atlaskit/pragmatic-drag-and-drop` — низкоуровневая, framework-agnostic библиотека на vanilla web platform APIs:

```typescript
import { draggable } from '@atlaskit/pragmatic-drag-and-drop/element/adapter';

const cleanup = draggable({
  element: cardElement,
  onDragStart: () => {...},
});
```

Pragmatic DnD выигрывает у `react-beautiful-dnd` (deprecated): faster, smaller bundle, framework-agnostic, works in Web Components / Svelte / Vue. ESLint rule `no-direct-use-of-web-platform-drag-and-drop` enforces use of pragmatic over native.

### 5.4 Per-component changelog + migration guides

Каждый `@atlaskit/*` package имеет own CHANGELOG.md + migration guides:

```
@atlaskit/button/
├── CHANGELOG.md
├── MIGRATION.md       ← v20 → v21 migration guide + codemod
└── ...
```

Releases come с explicit migration paths. Большинство DS этого не делают (поленились).

### 5.5 Compiled CSS-in-JS choice (over Tailwind, Emotion)

Atlassian — один из немногих, кто разработал own CSS-in-JS engine (Compiled), потому что existing solutions:
- **Tailwind** — too verbose в JSX, hard to enforce tokens
- **Emotion** — runtime overhead
- **styled-components** — same issue
- **Vanilla Extract** — type-safety good, но separate file structure не fits Atlassian patterns

**Compiled trade-offs:**
- Compile-time atomic CSS (Tailwind-like performance)
- TypeScript-friendly API (Emotion-like DX)
- Build complexity higher

См. RFC-73 discussion threads (link in Further reading).

---

## 6. Что брать в свой проект (lessons)

### 6.1 ESLint plugin для governance

Если у тебя growing team + DS, обязательно настрой ESLint rules для:
- Hardcoded colors → error
- Deprecated imports → error
- Inline styles → warn
- `<button>` instead of DS Button → warn/error

Это shift-left, дёшево, scales.

### 6.2 Codemod tooling — investment

Любая mature DS должна иметь codemod tooling. Без этого major migrations превращаются в «3-year hell» (Atlassian's RFC-73 был такой before tooling).

**Минимум:**
- Set up jscodeshift / babel-plugin-tester
- Документировать каждую breaking change с codemod
- Опционально: Hypermod для NL-driven generation

### 6.3 Independent per-package versioning (если scale)

Для small DS (< 30 components) — не надо, one package. Для large DS (Atlassian-scale, 100+ components) — independent versioning даёт flexibility, но требует tooling investment.

Trade-off: гибкость vs complexity.

### 6.4 Federation > strict gatekeeping

Не пытайся control всё центрально. Позволяй product teams build own components, curate best ones into central DS over time. Strict gate = bottleneck, никто не contributes.

### 6.5 RFC process для major changes

Public RFCs (community.developer.atlassian.com style) дают:
- Early feedback от users
- Surface edge cases до commitment
- Documentation rationale (для future maintainers)

Не делай major API change без RFC если у тебя > 50 consumer teams.

### 6.6 Pragmatic > opinionated для cross-framework needs

Если ты выбираешь между React-only library (e.g., react-beautiful-dnd) и framework-agnostic (pragmatic-drag-and-drop), смотри в направлении pragmatic. Будущий React 19 / Vue 4 / Svelte 5 — пусть библиотека их переживёт.

### 6.7 Compiled CSS-in-JS если у тебя perf bottleneck

Если CSS-in-JS медленный, не переписывай в Tailwind (DX regression). Смотри на atomic CSS-in-JS: Compiled, Vanilla Extract, Linaria. Build-time extraction = Tailwind speed + JS DX.

---

## 7. Documentation site walkthrough

**atlassian.design** — designer-first portal:

```
Home
├── Brand (logo, colors, voice)
├── Foundations
│   ├── Color, Typography, Iconography, Spacing, Elevation
│   └── Tokens
├── Content design (writing guidelines)
├── Components
│   ├── Actions (Button, Link)
│   ├── Forms (TextField, Select, Checkbox, Radio, ...)
│   ├── Navigation (Tabs, Breadcrumbs, SideNavigation)
│   ├── Feedback (Banner, Spinner, EmptyState)
│   └── ...
├── Patterns
│   ├── Empty states, Errors, Onboarding, Forms
└── Develop
    ├── Code basics
    ├── ESLint plugin
    └── Codemod CLI
```

**atlaskit.atlassian.com** — developer-first reference:

```
Packages (alphabetical)
├── @atlaskit/avatar
│   ├── About
│   ├── Examples (Storybook-like)
│   ├── API reference
│   └── Changelog
├── @atlaskit/button
└── ... (one entry per package)
```

Split: designers → atlassian.design, developers → atlaskit.atlassian.com. Common DS подход (как Polaris).

---

## 8. Сравнение с другими DS

| Параметр | Atlassian DS | Polaris (Shopify) | Carbon (IBM) | Material 3 (Google) |
|----------|--------------|-------------------|--------------|---------------------|
| **Стек** | React + Compiled CSS-in-JS | Web Components (CDN) | React + WC + SCSS | Multi-platform |
| **Versioning** | Per-package independent SemVer | Auto-update CDN | Monorepo locked | Semantic versioning |
| **Tokens** | `@atlaskit/tokens` proprietary | DTCG-compliant | `@carbon/themes` | Material tokens |
| **Migration tools** | @atlaskit/codemod-cli + Hypermod | Polaris Migrator | @carbon/upgrade | — |
| **ESLint enforcement** | 40+ rules, strict | Limited | Limited | — |
| **Audience** | Internal Atlassian + Forge apps | Shopify app developers | IBM internal + open enterprise | Mobile + web devs |
| **Governance** | Central + federated | Shopify-controlled | IBM + open | Google-controlled |
| **License** | Apache 2.0 | MIT | Apache 2.0 | Apache 2.0 |
| **Documentation split** | Designer portal + dev reference | Yes | Yes (3 sites) | One site |

### Когда Atlassian DS > альтернатив

- Forge app для Atlassian Marketplace (обязательно)
- B2B SaaS suite с multiple products (учиться у их federation model)
- Команда любит ESLint-enforced patterns
- React + сильный TypeScript

### Когда Atlassian DS ≠ выбор

- Не Atlassian-related продукт (heavy npm dependency tree)
- Need Web Components (Atlassian React-only в core)
- Consumer-facing app (DS feel B2B-corporate)

### Когда «вдохновляться»

- ESLint plugin для DS governance → **must adopt**
- Codemod CLI + Hypermod для migrations
- Per-package independent versioning (если scale)
- Federation + curation pattern для multi-product orgs
- Compiled CSS-in-JS если perf-critical
- Pragmatic drag-and-drop как replacement react-beautiful-dnd

---

## Further reading

- [Atlassian Design System (atlassian.design)](https://atlassian.design) — designer portal.
- [Atlaskit (atlaskit.atlassian.com)](https://atlaskit.atlassian.com) — developer reference (per-package).
- [@atlaskit/eslint-plugin-design-system docs](https://atlassian.design/components/eslint-plugin-design-system/) — все rules.
- [@atlaskit/codemod-cli reference](https://atlaskit.atlassian.com/packages/design-system/codemod-cli) — usage CLI.
- [Hypermod blog: Automating Design System Evolution with Codemods](https://www.hypermod.io/blog/7-automating-design-system-evolution) — case study.
- [Hypermod blog: ESLint Fixers vs. Codemods](https://www.hypermod.io/blog/5-eslint-vs-codemods) — when to use each.
- [RFC-73: Migrating components to Compiled CSS-in-JS](https://community.developer.atlassian.com/t/rfc-73-migrating-our-components-to-compiled-css-in-js/85953) — public discussion.
- [Compiled CSS-in-JS (atlassian-labs/compiled)](https://compiledcssinjs.com) — официальная библиотека Atlassian.
- [Pragmatic drag-and-drop](https://atlassian.design/components/pragmatic-drag-and-drop/) — replacement react-beautiful-dnd.
- [Atlassian DS — Reshaped interview](https://www.reshaped.so/blog/interviews/atlassian) — внутренний look на team.

---

## Cross-references

- [`design_tokens.md`](design_tokens.md) — `@atlaskit/tokens` как реализация semantic layer.
- [`component_architecture.md`](component_architecture.md) — Compiled CSS-in-JS, per-package versioning.
- [`documentation_governance.md`](documentation_governance.md) — RFC process, ESLint enforcement, federation.
- [`theming_versioning.md`](theming_versioning.md) — codemod CLI + Hypermod как infrastructure для major migrations.
- [`ibm_carbon_design_system.md`](ibm_carbon_design_system.md) — другой enterprise DS, контраст governance models.
- [`shopify_polaris_evolution.md`](shopify_polaris_evolution.md) — другой migration tooling case (Polaris Migrator).
- [`microsoft_fluent_2.md`](microsoft_fluent_2.md) — атомарный CSS-in-JS comparison (Griffel vs Compiled).
- [`../11_practice_workflow/production_workflow_deep_dive_2026.md`](../11_practice_workflow/production_workflow_deep_dive_2026.md) — Atlassian как case study production DS workflow.

---

## Changelog

- 2026-05-03 — создан. Покрывает Atlassian DS history (AUI → ADG3 → ADS), packages structure, ESLint plugin governance (40+ rules), codemod CLI + Hypermod, Compiled CSS-in-JS migration RFC-73, per-package versioning, federation model, lessons для middle/senior B2B teams.
