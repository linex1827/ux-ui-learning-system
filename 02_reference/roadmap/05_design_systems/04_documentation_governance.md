# 04 — Documentation & Governance: процесс, платформы, contribution

## TL;DR

DS без документации — набор файлов Figma, который никто не использует через полгода. DS без governance — chaos через 2 квартала: расходятся компоненты, дублируются tokens, теряется ownership. Docs-платформы 2026: **zeroheight** (маркет-лидер, Figma-sync), **Supernova** (docs + tokens end-to-end), **Knapsack** (enterprise, Storybook integration), **Backlight** (dev-first), **Specify** (data-platform). Что документировать: anatomy, usage (do/dont), a11y, code snippets, design rationale. Governance-модели: **centralized** (DS team владеет) / **federated** (product teams контрибьютят under review) / **hybrid** (core + contributions). Contribution workflow: RFC → prototype → review → release. Component maturity: experimental → beta → stable → deprecated.

---

## 1. Зачем docs и governance — теория

Две разные, но связанные задачи:

1. **Docs** отвечают на вопрос «что у нас есть и как этим пользоваться». Без docs DS — файлы Figma + npm-пакет, которые никто не читает. Время онбординга нового дизайнера = недели вместо дней.
2. **Governance** отвечает на вопрос «как меняется система». Без governance каждый правит DS под себя → расходимости, breaking changes без предупреждения, недоверие к DS.

**Backend-аналогия:**
- Docs = API reference + integration guides + ADRs.
- Governance = RFC-процесс + review + versioning + deprecation.

DS без этого = monorepo без CI, без tests, без code review. Короткое время работает, при масштабировании падает.

---

## 2. Что документировать: 7 обязательных разделов

Для каждого компонента DS:

### 2.1 Overview / Anatomy

Что это, какие части имеет. Screenshot с аннотациями.

```
Button anatomy:
┌──────────────────────────────────────┐
│  [↪]  Save changes  [→]              │
│  ◀──────────────────────────────────▶│
│       │                              │
│   Leading   Label         Trailing   │
│    icon    (text)          icon      │
│ (optional)              (optional)   │
└──────────────────────────────────────┘
     Container (padding, radius, bg)
```

### 2.2 Usage: когда использовать

Описание сценариев, для которых компонент предназначен.

```
Use Button when:
- User performs an action (save, submit, delete).
- Action triggers UI change or server operation.

Do not use Button for:
- Navigation → use Link.
- Toggle state → use Switch or Checkbox.
- Compact row actions → use IconButton.
```

### 2.3 Do / Don't

Pair визуальных примеров — правильный и неправильный use.

```
✓ DO: use primary Button for THE main action on the page
✗ DON'T: use 3 primary Buttons on one screen — dilutes hierarchy

✓ DO: keep labels short (1–3 words)
✗ DON'T: write "Click here to save your changes" — just "Save"
```

### 2.4 Variants / Props API

Таблица всех props с типами, defaults, и примерами:

| Prop | Type | Default | Description |
|------|------|---------|-------------|
| `variant` | `'primary' \| 'secondary' \| 'ghost'` | `'primary'` | Visual style |
| `size` | `'sm' \| 'md' \| 'lg'` | `'md'` | Button size |
| `disabled` | `boolean` | `false` | Disable interactions |
| `loading` | `boolean` | `false` | Show spinner |

### 2.5 Accessibility

Требования и встроенное поведение:

```
Keyboard:
- Tab: focus
- Space / Enter: activate
- Disabled: skipped in Tab order

Screen reader:
- Text content of Button is announced as label
- If icon-only, provide aria-label
- loading state announces "Saving" via aria-live

WCAG:
- Contrast: text vs bg ≥ 4.5:1 (AA), 7:1 (AAA)
- Touch target: ≥ 44×44 px
- Focus indicator: 2px outline, color-border-focus
```

См. [`../06_accessibility/01_wcag_principles.md`](../06_accessibility/01_wcag_principles.md).

### 2.6 Code

Snippets для всех платформ, которые поддерживает DS:

**React:**
```tsx
import { Button } from '@acme/ui';

<Button variant="primary" onClick={save}>
  Save
</Button>
```

**Vue:**
```vue
<Button variant="primary" @click="save">Save</Button>
```

**iOS (SwiftUI):**
```swift
AcmeButton(variant: .primary, action: save) {
    Text("Save")
}
```

**Android (Compose):**
```kotlin
AcmeButton(variant = Primary, onClick = ::save) {
    Text("Save")
}
```

### 2.7 Design rationale

Почему компонент устроен именно так. Решения, которые были приняты, что рассматривалось.

```
Why three variants (primary/secondary/ghost)?

- Research 2025-Q3 (ref #R-034) показала, что пользователи
  путаются между 4+ вариантами кнопок на странице.
- Три уровня визуальной важности покрывают 95% use cases.
- Destructive — модификатор, не четвёртый variant: reduces
  combinatorial complexity в коде и в Figma.

Why default size = md?

- 80% use cases — inline внутри форм и content.
- sm — для dense tables, lg — для marketing / mobile-primary.
- Default = наиболее частотный.
```

Rationale экономит часы дискуссий через год.

---

## 3. Docs-платформы 2026

### 3.1 zeroheight

**URL:** zeroheight.com

**Что делает:** документация DS, синхронизированная с Figma.

**Фичи:**
- Pull компонентов из Figma (с variants и properties) в docs.
- Token sync: token values из Figma Variables или Tokens Studio.
- Code tabs: React / Vue / iOS / Android snippets.
- Version history, component status (Draft / Published / Deprecated).
- Search и navigation.
- Custom domain, SSO.
- Figma plugin: комментировать компонент → docs-page.

**Плюсы:**
- Figma-first, дизайнер-friendly.
- Быстро поднять (несколько часов).
- Хороший search.

**Минусы:**
- Code snippets руками, без pull из репо.
- Не очень подходит для dev-first workflow.

**Pricing:** $99/editor/мес Team, Enterprise custom.

**Status 2026:** рыночный лидер в design-facing DS docs.

### 3.2 Supernova

**URL:** supernova.io

**Что делает:** unified DS platform: tokens + docs + code generation.

**Фичи:**
- Импорт из Figma (components, tokens, styles).
- Token management (primitive → semantic → component).
- Export: CSS / Swift / XML / native iOS / Android / Flutter.
- Docs-сайт автогенерация.
- Design Data Sources — sync with React, Storybook.
- Versioning, branching.

**Плюсы:**
- End-to-end: авторинг, docs, code.
- Pipeline включён из коробки (не нужен Style Dictionary отдельно).

**Минусы:**
- Vendor lock-in (формат не 100% portable).
- Кривая обучения выше.
- Dev-experience слабее кастомного setup.

**Pricing:** $30–40/editor/мес Team, Enterprise custom.

### 3.3 Knapsack

**URL:** knapsack.cloud

**Что делает:** enterprise DS platform с deep Storybook integration.

**Фичи:**
- Pulls компоненты из Storybook (live, не скриншоты).
- Multi-brand / multi-framework (один компонент — React + Vue + Angular).
- Figma sync через plugin.
- Collaboration: inline feedback, reviews.
- CI/CD integration.
- Governance workflows.

**Плюсы:**
- Dev-first, live Storybook embeds.
- Сильный fit для enterprise с ML/AI teams.
- Contribution workflows встроены.

**Минусы:**
- Требует Storybook как infrastructure.
- Enterprise pricing ($$$).
- Overkill для <5 команд.

**Pricing:** Enterprise-only, custom (typically $25k+/год).

### 3.4 Backlight

**URL:** backlight.dev

**Что делает:** dev-first DS platform. IDE для DS.

**Фичи:**
- Monorepo structure (Lerna-based), hosted.
- Components + tokens + Storybook + docs в одном месте.
- CI/CD build preview.
- Branching workflow.
- Chromatic-like visual testing.

**Плюсы:**
- Dev-centric, code-first.
- Полный end-to-end для фронтендеров.

**Минусы:**
- Design-facing UI слабее.
- Нишевой product, не mainstream.

**Pricing:** $29/user/мес Team.

### 3.5 Specify

**URL:** specifyapp.com

**Что делает:** design data platform. Фокус на tokens и automated distribution.

**Фичи:**
- Source: Figma / Sketch / Tokens Studio.
- Parsers + distributors (публикует в GitHub, S3, npm).
- API-driven.
- Token drift detection.

**Плюсы:**
- Отличный для tokens pipeline.
- Integrations с десятками destinations.

**Минусы:**
- Не полноценная docs-платформа (нужен zeroheight / Storybook сверху).

**Pricing:** Enterprise, custom.

### 3.6 Storybook + самописные docs

**Что делает:** dev-first docs внутри Storybook (MDX).

```
/stories/
  Button.stories.tsx
  Button.docs.mdx
```

**Плюсы:**
- Бесплатно, под контролем.
- Live component previews.
- Tight dev-workflow.

**Минусы:**
- Design-оf-focus UI (дизайнер не открывает Storybook).
- Нужно отдельно строить navigation / search для non-dev аудитории.

**Используется:** как дополнение к zeroheight / Supernova, не как единственный источник.

### 3.7 Матрица выбора

| Размер команды | Фокус | Платформа |
|---------------|-------|-----------|
| <5 дизайнеров, 1 продукт | дизайнер-first | zeroheight |
| 5–20, multi-product | designer+dev | zeroheight + Storybook |
| 20+, enterprise | governance + docs | Knapsack или Supernova |
| Dev-heavy | dev-first | Backlight или Storybook-only |
| Tokens pipeline priority | automation | Specify + любой docs |
| MVP / startup | quick | zeroheight или Notion (временно) |

### 3.8 Сравнение

| Платформа | Figma sync | Code from repo | Tokens mgmt | Multi-brand | Pricing |
|-----------|-----------|---------------|-------------|-------------|---------|
| zeroheight | ★ | — | partial | ~ | $$ |
| Supernova | ★ | partial | ★ | ★ | $$ |
| Knapsack | ✓ | ★ (Storybook) | ✓ | ★ | $$$$ |
| Backlight | ~ | ★ | ✓ | ~ | $$ |
| Specify | ★ | ~ | ★ | ★ | $$$ |
| Storybook only | — | ★ | — | — | free |

---

## 4. Component lifecycle: maturity stages

Не все компоненты одинаково стабильны. Явная градация — основа доверия к DS.

### 4.1 Статусы

| Статус | Значение | Использовать в проде? | Breaking changes? |
|--------|---------|----------------------|-------------------|
| `Experimental` | Proof-of-concept, API может меняться | Нет | Да, без warning |
| `Alpha` | Ранний prototype, feedback welcome | Только в non-critical | Да |
| `Beta` | Функционально готов, API стабилизируется | Да, с оговоркой | Редкие, с notice |
| `Stable` | Production-ready, API зафиксирован | Да | Только major |
| `Deprecated` | Будет удалён, использовать замену | Существующие — ok, новые — нет | N/A |
| `Archived` | Удалён из активного DS | Нет | N/A |

### 4.2 Visual indication

В zeroheight / Supernova — цветной label рядом с компонентом:

```
Button           [Stable]
Dialog           [Stable]
DateRange picker [Beta]
AI Autocomplete  [Experimental]
Accordion v1     [Deprecated → use Accordion v2]
```

### 4.3 Переход между статусами

```
Experimental → Alpha:
  + 2+ usage in products
  + Basic a11y
  + Initial docs

Alpha → Beta:
  + Feedback cycle
  + Full a11y (WCAG 2.1 AA)
  + Storybook coverage
  + Visual regression in Chromatic

Beta → Stable:
  + 3+ months in production without major bugs
  + API stability confirmed by team review
  + Full docs (anatomy, usage, a11y, code, rationale)
  + Adoption in 3+ products

Stable → Deprecated:
  + Replacement exists
  + Migration guide
  + 6-month deprecation window
  + Codemod (если breaking)

Deprecated → Archived:
  + 6+ months без нового использования
  + Users migrated or explicitly opted out
```

---

## 5. Governance models

### 5.1 Centralized (DS team владеет всем)

**Модель:** выделенная DS team — единственный источник изменений.

```
┌────────────┐                    ┌──────────────┐
│ Product    │  request / ticket  │ DS team      │
│ teams      │ ─────────────────▶ │ (4–10 ppl)   │
│ (consumers)│                    │              │
│            │ ◀───────────────── │ ships        │
└────────────┘    component       └──────────────┘
```

**Плюсы:**
- Quality gate — всё проходит через единую группу.
- Consistency гарантирована.
- Стандарты соблюдаются.

**Минусы:**
- Bottleneck — product teams ждут.
- DS team отстает от product needs.
- Культура «это не моя проблема» у consumers.

**Когда работает:** enterprise 50–500 инженеров, один product suite. Требует mature DS-team.

### 5.2 Federated (contributions from teams)

**Модель:** любая product team может контрибьютить в DS. DS team — gatekeeper качества, не единственный автор.

```
┌────────────┐   contribute     ┌──────────────┐
│ Team A     │ ───────────────▶ │              │
├────────────┤                  │ DS repo +    │
│ Team B     │ ───────────────▶ │ review       │
├────────────┤                  │ (DS team     │
│ Team C     │ ───────────────▶ │  approves)   │
└────────────┘                  └──────────────┘
       ▲                               │
       └───── consume ─────────────────┘
```

**Плюсы:**
- Scale — вклад распределён.
- Product teams берут ownership.
- Быстрее удовлетворяются needs.

**Минусы:**
- Нужны standards и review process (иначе mess).
- Качество variable, если review rushed.
- Требует maturity от contributors.

**Когда работает:** 20–100 инженеров, многопродуктовая компания.

### 5.3 Hybrid (core + contribution model)

**Модель:** DS team владеет «core» (atoms, tokens, infra). Product teams контрибьютят molecules / organisms. Какие-то organisms остаются product-specific и не попадают в DS.

```
                 DS TEAM OWNS
   ┌──────────────────────────────────────┐
   │ Core:                                 │
   │  - Tokens                             │
   │  - Atoms (Button, Input, ...)         │
   │  - Primitives                         │
   │  - Build infrastructure               │
   └──────────────────────────────────────┘
                    │
      ┌─────────────┴─────────────┐
      ▼                           ▼
┌───────────────┐          ┌───────────────┐
│ PRODUCT A     │          │ PRODUCT B     │
│ contributes   │          │ contributes   │
│ ── molecules  │          │ ── molecules  │
│ ── organisms  │          │ ── organisms  │
│  (some shared │          │  (some shared │
│   go upstream)│          │   go upstream)│
└───────────────┘          └───────────────┘
```

**Плюсы:**
- Best of both — ядро стабильное, периферия гибкая.
- DS team не тонет в requests.
- Product teams влияют, но на scoped уровне.

**Минусы:**
- Сложная границa — что «upstream», что product-local.
- Политика decisions нужна.

**Когда работает:** most common для mature orgs (>10 инженеров, 2+ продукта).

### 5.4 Матрица выбора

| Размер | Количество продуктов | Модель |
|--------|---------------------|--------|
| <10 инж | 1 | нет DS-team, 1 owner в headless mode |
| 10–30 | 1–2 | Centralized или Hybrid |
| 30–100 | 2–5 | Hybrid |
| 100+ | 3+ | Hybrid или Federated |
| 500+ | 5+ | Federated с сильным governance |

---

## 6. Contribution workflow: RFC → release

### 6.1 Стадии

```
┌──────────┐    ┌──────────┐    ┌──────────┐    ┌──────────┐
│ 1. RFC   │ ─▶ │ 2. Proto │ ─▶ │ 3. Review│ ─▶ │ 4. Release│
│ (idea)   │    │ (build)  │    │ (gate)   │    │ (publish) │
└──────────┘    └──────────┘    └──────────┘    └──────────┘
      1–2 wk        2–4 wk          1 wk          ongoing
```

### 6.2 1. RFC (Request for Comments)

Markdown-документ в `rfcs/` папке DS repo:

```
RFC-042: Add Combobox component

## Problem
Multiple teams implement their own Combobox (searchable select)
with different a11y, UX, styling. Need canonical DS component.

## Proposed API
<Combobox>
  <Combobox.Input placeholder="Search..." />
  <Combobox.List>
    <Combobox.Item value="1">One</Combobox.Item>
  </Combobox.List>
</Combobox>

## Alternatives considered
1. Extend existing Select — rejected (different interaction model).
2. Headless only, no styling — rejected (teams want pre-styled).

## A11y
ARIA combobox pattern (WAI-ARIA 1.2).
Keyboard: ↑↓ / Enter / Esc.

## Timeline
- Proto: 2 weeks
- Review: 1 week
- Release: beta in Sprint 5, stable after 3 months

## Open questions
- Async loading of options?
- Multi-select mode?
```

RFC шарится в общем канале, product teams комментируют.

### 6.3 2. Prototype

- Branch в DS repo.
- Figma component (draft).
- Code implementation.
- Storybook stories.
- Minimal tests.

### 6.4 3. Review

Checklist:

- [ ] RFC одобрен (2+ approvers).
- [ ] API совпадает с RFC.
- [ ] A11y: keyboard + screen reader тесты.
- [ ] WCAG контраст AA.
- [ ] Storybook coverage: default, edge cases.
- [ ] Visual regression (Chromatic).
- [ ] Figma component соответствует коду.
- [ ] Code Connect настроен.
- [ ] Docs: anatomy, usage, props, a11y, examples.
- [ ] Migration guide, если заменяет существующий.

Reviewers: DS team + 1 consumer team.

### 6.5 4. Release

- Semver bump (см. [`05_theming_versioning.md`](05_theming_versioning.md)).
- Changelog entry.
- Release notes в zeroheight / docs.
- Announcement в slack / email.
- Status: Beta (первые 3 месяца), потом Stable.

### 6.6 Cadence

| Activity | Frequency |
|----------|-----------|
| RFC submission | ad-hoc |
| RFC review | weekly |
| DS release | 2–4 week cadence |
| Minor release | on-merge (small fixes) |
| Major release | 6–12 months |
| Audit / deprecate | quarterly |
| Governance meeting | monthly (leads) |

---

## 7. Документирование tokens

Отдельно от компонентов — документируются и tokens. Структура в zeroheight / Supernova:

### 7.1 Primitive tokens

```
Color / Blue
  blue-50   #EFF6FF   [swatch]
  blue-100  #DBEAFE   [swatch]
  blue-500  #3B82F6   [swatch]   ← used in: color-bg-primary
  ...
```

Показывается: значение, usage (где используется semantic, кто зависит), свойства (contrast).

### 7.2 Semantic tokens

```
Color / Background / Primary
  color-bg-primary

  Light: #3B82F6 (blue-500)
  Dark:  #60A5FA (blue-400)
  High-contrast: #1D4ED8 (blue-700)

  Usage:
  - Main CTA background
  - Selected states
  - Brand emphasis

  Do:
  - Use for primary action backgrounds.

  Don't:
  - Do not use for long-form text background (too saturated).
```

### 7.3 Component tokens

Аналогично, но с указанием, к какому компоненту относятся.

---

## 8. Пример структуры docs-сайта

```
Home
├── Getting Started
│   ├── Install
│   ├── Setup (web, iOS, Android)
│   └── Migrate from v4
├── Foundations
│   ├── Color
│   ├── Typography
│   ├── Spacing
│   ├── Elevation
│   ├── Motion
│   └── Iconography
├── Tokens
│   ├── Primitive
│   ├── Semantic
│   └── Component
├── Components
│   ├── Atoms
│   │   ├── Button
│   │   ├── Input
│   │   └── ...
│   ├── Molecules
│   └── Organisms
├── Patterns
│   ├── Forms
│   ├── Empty states
│   ├── Onboarding
│   └── Error handling
├── Accessibility
│   ├── WCAG compliance
│   ├── Keyboard nav
│   └── Screen reader
├── Contribute
│   ├── RFC process
│   ├── Component checklist
│   └── Code style
├── Changelog
└── Support
```

---

## 9. Governance roles

### 9.1 DS Team roles

- **DS Lead** — strategy, roadmap, stakeholder communication.
- **Design systems designer(s)** — authoring Figma, tokens, docs.
- **Design systems engineer(s)** — codebase, build, infrastructure.
- **Accessibility specialist** — review, audits, training (parttime or embedded).
- **Docs/DevRel** (в больших DS) — docs quality, adoption, onboarding.

### 9.2 Outside DS team

- **Design council** — senior дизайнеры от продуктов, утверждают RFC.
- **Component champions** — по одному в каждой product team, канал связи.
- **Contributors** — любой product инженер/дизайнер с approved RFC.

### 9.3 Responsibility matrix (RACI для компонента)

| Action | DS designer | DS eng | Contributor | Council |
|--------|------------|--------|-------------|---------|
| RFC | I | I | R | A |
| Figma prototype | R/A | C | R | I |
| Code prototype | C | R/A | R | I |
| A11y audit | C | R | C | I |
| Release | R/A | R/A | I | I |
| Deprecation | R | R | I | A |

R=Responsible, A=Accountable, C=Consulted, I=Informed

---

## 10. Adoption metrics

Как мерять, работает ли DS:

| Метрика | Формула | Target |
|---------|---------|--------|
| Component adoption | unique components used / total available | > 60% |
| Token coverage | % of UI values referencing tokens | > 90% |
| Non-DS components | count unique non-DS components в продуктах | falling |
| Contribution count | PRs from product teams / месяц | > 0 (federated) |
| Docs hits | page views для компонентов | отслеживается |
| Time to first usage | от release до 1-го продакшена | < 2 wk |
| Bug rate | bugs/component per release | < 0.1 |
| Deprecation migration time | от deprecated до removed | 6 мес |

Figma Organization + Enterprise показывают analytics (library insights) — сколько раз компонент вставлен. Storybook / Chromatic — PR-stats.

---

## 11. Red flags / частые ошибки

1. **Docs отстают от кода на 3+ месяца.** Доверие к docs = 0, команда ищет в Figma.
2. **Купили zeroheight, не поддерживают.** Ни один update за 2 квартала — умирает.
3. **Нет maturity labels.** Dev боится использовать experimental; experimental уходит в prod и ломает.
4. **Contributions без RFC.** PR с новым компонентом без предварительного discussion — rejected, frustration.
5. **RFC-процесс на trivial fix.** Overkill, замедляет.
6. **DS team как ticketing office.** Только делают tickets — нет времени на roadmap.
7. **Нет deprecation policy.** Старые компоненты остаются годами, никто не знает actual surface.
8. **Docs без кода.** Design specs без snippets — frontend реализует на свой лад.
9. **Docs без дизайн-rationale.** «Почему так?» — никто не помнит, дебаты через год повторяются.
10. **Нет owner'а на раздел docs.** Устаревшие куски, противоречия.
11. **Copilot пишет docs.** AI-generated без review → галлюцинации, несовместимые примеры.
12. **Docs на каждую мелочь.** 50 страниц для Button → никто не читает.
13. **Нет contribution guide.** Желающие не знают, как начать.
14. **Governance meetings без повестки.** 1 час обсуждения ни о чём.
15. **Нет link'ов с кода в docs.** Dev открывает component → не знает, где docs.

---

## 12. Practical workflow: запуск docs и governance

Для команды 10–20 инженеров, <=50 компонентов:

1. **Выбрать платформу.** Small team — zeroheight. Dev-heavy — Storybook + MDX.
2. **Docs-template для одного компонента.** 7 разделов (см. §2).
3. **Написать 1–2 эталонных docs-страницы.** Button + Input — как пример.
4. **Расширение на остальные компоненты.** 1 компонент = 2–4 часа docs.
5. **Foundations docs.** Color, typography, spacing, tokens — 1 неделя senior.
6. **RFC-процесс в README DS repo.** Template + examples.
7. **Component checklist.** Для review — чек-лист (см. §6.4).
8. **Maturity labels.** Помечаем текущие компоненты (большинство = Stable, новые = Beta).
9. **Deprecation policy.** Процесс + 6-month window.
10. **Monthly governance meeting.** 30 минут: open RFCs, upcoming releases, deprecations.
11. **Quarterly audit.** Metrics review, что удалить/поднять.
12. **Onboarding сессия.** 1-hour training для product teams — как читать docs, как контрибьютить.

Время: 4–8 недель senior-дизайнера + 1 frontend для полного bootstrap docs + governance для ~30 компонентов.

---

## 13. Cheat sheet: docs-страница компонента

```markdown
# Button

[Stable] [v2.3.0] [React, Vue, iOS, Android]

## Overview
One-sentence description + hero screenshot.

## Anatomy
Annotated screenshot: container, label, icons.

## When to use
- Scenario 1
- Scenario 2
When not to use → see Link, IconButton.

## Do / Don't
4–8 visual pairs.

## Variants
| variant  | example | when |
| primary  | [img]   | THE main action |
| ...

## Props API
Table: prop, type, default, description.

## States
default / hover / focus / active / disabled / loading.

## Accessibility
- Keyboard
- Screen reader
- WCAG reqs

## Code
React / Vue / iOS / Android tabs with real snippets.

## Design rationale
Why this API. References to research / RFCs.

## Related
Link, IconButton, DropdownMenu.

## Changelog
v2.3.0 — added `destructive` prop.
v2.2.0 — renamed `primary` to `variant="primary"`.
```

---

## 14. Further reading

- [zeroheight](https://zeroheight.com) — официальный сайт.
- [Supernova](https://www.supernova.io) — docs + tokens platform.
- [Knapsack](https://www.knapsack.cloud) — enterprise DS platform.
- [Backlight](https://backlight.dev) — dev-first DS IDE.
- [Specify](https://specifyapp.com) — design data platform.
- [Design Systems Handbook (InVision, free)](https://www.designbetter.co/design-systems-handbook) — classic reference.
- [Nathan Curtis: Design Systems (EightShapes blog)](https://medium.com/eightshapes-llc) — governance, roles, adoption.
- [Brad Frost: Design Systems](https://bradfrost.com/blog/) — ongoing posts.
- [GitHub Primer Design System](https://primer.style) — пример public DS docs.
- [Material Design 3 docs](https://m3.material.io) — benchmark.
- [Atlassian Design System](https://atlassian.design) — enterprise-grade docs example.

---

## Cross-references

- [`01_atomic_design.md`](01_atomic_design.md) — уровни компонентов как структура docs.
- [`02_design_tokens.md`](02_design_tokens.md) — documenting tokens.
- [`03_component_architecture.md`](03_component_architecture.md) — props, variants, slots — что документировать.
- [`05_theming_versioning.md`](05_theming_versioning.md) — semver, deprecation, migration guides.
- [`../06_accessibility/01_wcag_principles.md`](../06_accessibility/01_wcag_principles.md) — a11y requirements в docs.
- [`../07_tools_stack/01_stack_by_seniority.md`](../07_tools_stack/01_stack_by_seniority.md) — какие tools для senior/lead.
- [`../07_tools_stack/05_handoff_devmode_storybook.md`](../07_tools_stack/05_handoff_devmode_storybook.md) — Storybook как docs.
- [`../09_workflow/`](../09_workflow/) — cross-team processes.

---

## Changelog

- **2026-04-20** — создан как часть roadmap. Покрывает 7 разделов docs, maturity статусы, governance модели (centralized/federated/hybrid), RFC workflow, платформы (zeroheight/Supernova/Knapsack/Backlight/Specify), adoption metrics.
