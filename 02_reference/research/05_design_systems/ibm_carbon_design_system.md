# IBM Carbon Design System: open-source enterprise DS

## TL;DR

Carbon — open-source дизайн-система IBM, родилась в 2014 как внутренний инструмент для унификации 130+ облачных продуктов на старте Bluemix (позже IBM Cloud). За 10 лет выросла в один из самых цитируемых enterprise-DS: монорепо `@carbon/react` + `@carbon/styles` + `@carbon/icons` + `@carbon/themes`, типографика IBM Plex (Apache 2.0 + SIL OFL), 4 базовые темы (white / g10 / g90 / g100), WCAG 2.1 AA по умолчанию. Используется 500+ команд внутри IBM и снаружи (Red Hat, многие enterprise-стартапы). Текущая стабильная — v11 (март 2022, монорепо), v12 в разработке. Отдельный slice — Carbon for IBM Products (продуктовые паттерны), Carbon Labs (incubation), Carbon for AI (label + explainability popover для AI-features). Apache 2.0 лицензия, всё на GitHub. Backend-параллель: gRPC + protobuf — единый контракт между сервисами; Carbon — единый контракт между продуктами.

---

## 1. История и mission

### 1.1 Хронология

| Год | Событие |
|-----|---------|
| 2012 | IBM запускает «design transformation» — массовый найм ~1000 дизайнеров под Phil Gilbert и фаундерство IBM Design |
| 2014 | Carbon стартует как внутренний проект, синхронно с запуском Bluemix (cloud platform). Цель: согласовать UI 130+ сервисов |
| 2015 | 10 июня — первый публичный коммит на GitHub под Apache 2.0 |
| 2017 | IBM Plex выходит публично (open-source replacement Helvetica Neue) |
| 2018 | v9 — стабилизация React-имплементации |
| 2019 | v10 (29 марта) — alignment с IBM Design Language v2, Angular поддержка, расширенный набор икон |
| 2022 | v11 (31 марта) — монорепо `@carbon/react` + `@carbon/styles`, native CSS Grid, light/dark theming через CSS variables |
| 2023 | Carbon for AI запущен — паттерны для AI-генерируемого контента |
| 2024–2025 | Carbon Labs стабилизирован, Carbon AI Chat выпущен (React + Web Components) |
| 2026 (apr) | v11 — текущая стабильная, v12 в активной разработке |

<!-- CONFIDENCE: HIGH — daty проверены по GitHub release history и Wikipedia (Carbon Design System) -->

### 1.2 Mission

Из публичного манифеста: «open-source design system built by IBM. With the IBM Design Language as its foundation, the system consists of working code, design tools and resources, human interface guidelines, and a vibrant community of contributors». Три рабочих принципа:

1. **Carbon is for everyone** — open source, открытая контрибуция, документация публичная.
2. **Carbon is built for IBM** — приоритеты диктуют IBM-продукты (Cloud, Watson, Db2, Quantum), но решения экспортируются в open.
3. **Carbon enables productivity** — снимает рутину (компоненты, токены, доступность из коробки), оставляет дизайнерам только продуктовые решения.

### 1.3 Зачем существует

IBM 2010-х: ~370k сотрудников, сотни продуктов, каждый с собственным UI. Без DS — каждая команда переизобретает таблицу, форму, dropdown. Carbon = «infrastructure as a product»: один контракт визуального языка, который позволяет:

- Перебрасывать дизайнеров между продуктами без onboarding'а.
- Запускать новый продукт за недели, а не месяцы (готовые компоненты).
- Гарантировать accessibility (WCAG 2.1 AA) на уровне библиотеки, а не каждого продукта.
- Поддерживать единый brand IBM в десятках интерфейсов.

Backend-аналогия: вы не пишете HTTP-стек заново для каждого микросервиса — берёте gRPC/Express/FastAPI. Carbon — то же самое для UI.

---

## 2. Архитектура (tokens / components / governance)

### 2.1 Монорепо структура (v11+)

```
github.com/carbon-design-system/carbon/
├── packages/
│   ├── react/              ← @carbon/react: React-компоненты
│   ├── styles/             ← @carbon/styles: SCSS-стили + tokens
│   ├── icons/              ← @carbon/icons: 2400+ иконок
│   ├── icons-react/        ← React wrappers для icons
│   ├── themes/             ← @carbon/themes: 4 темы (white/g10/g90/g100)
│   ├── colors/             ← @carbon/colors: палитра (blue, gray, red, ...)
│   ├── elements/           ← @carbon/elements: foundational primitives
│   ├── grid/               ← @carbon/grid: 16-column responsive grid
│   ├── layout/             ← @carbon/layout: spacing, breakpoints
│   ├── motion/             ← @carbon/motion: easing curves, durations
│   ├── type/               ← @carbon/type: typography scale
│   └── feature-flags/      ← preview features behind flags
├── apps/
│   └── docs/               ← carbondesignsystem.com (Gatsby)
└── e2e/                    ← Playwright tests
```

**Доп. репозитории (отдельные monorepo):**

- `carbon-design-system/ibm-products` — Carbon for IBM Products (productized patterns, paywall'ed UI, Tearsheet, EmptyState и т.п.)
- `carbon-design-system/carbon-labs` — incubation space, AI Chat, экспериментальные компоненты
- `carbon-design-system/carbon-platform` — внутренние инструменты документации
- `carbon-design-system/carbon-charts` — viz/charts library (D3 под капотом)
- `carbon-design-system/carbon-for-ibm-dotcom` — DS для IBM.com маркетинга

### 2.2 Токены: 3-уровневая модель

Carbon использует ту же модель, что описана в `02_design_tokens.md`, но со своей терминологией:

```
Core tokens (primitive)        →  IBM Color palette (gray-10, blue-60, red-50)
Theme tokens (semantic)        →  $background, $text-primary, $border-subtle-01
Component tokens               →  $button-primary-active, $tag-background-blue
```

Примеры из `@carbon/themes`:

```scss
// White theme (default light)
$background: #ffffff;
$layer-01: #f4f4f4;
$text-primary: #161616;
$border-subtle-01: #e0e0e0;

// G100 theme (dark)
$background: #161616;
$layer-01: #262626;
$text-primary: #f4f4f4;
$border-subtle-01: #393939;
```

В коде ты не пишешь конкретный hex — пишешь имя слоя:

```tsx
import { Button } from '@carbon/react';
import './styles.scss';

// styles.scss
.my-card {
  background: $layer-01;
  color: $text-primary;
  border: 1px solid $border-subtle-01;
}
```

Меняешь тему в `<Theme theme="g100">` → все компоненты переключаются без перерендера логики.

### 2.3 Темы: white / g10 / g90 / g100

Четыре официальные темы с фиксированной семантикой:

| Тема | Назначение | Background | Text |
|------|-----------|-----------|------|
| `white` | Default light, IBM.com и большинство продуктов | `#ffffff` | `#161616` |
| `g10` | «Gray 10» — светлый с лёгким серым (для меньшего глейра) | `#f4f4f4` | `#161616` |
| `g90` | «Gray 90» — тёмный с offset (не чёрный) | `#262626` | `#f4f4f4` |
| `g100` | True dark, чёрный фон | `#161616` | `#f4f4f4` |

**Зачем 4, а не 2 (light/dark):**

- `white` + `g10` — пара для split-screen (sidebar tinted vs main content) внутри одного продукта.
- `g90` + `g100` — то же самое для dark mode.
- Используется как layered surfaces (см. Material 3 elevation): чем глубже layer, тем светлее (в light) или темнее (в dark).

### 2.4 Governance

**Open governance model:**

- **Core Carbon team** — IBM-сотрудники, ~15-20 человек (designers + engineers + content writers), отвечают за `@carbon/react`, `@carbon/styles`, темы, иконки.
- **Working groups** по доменам: A11y WG, AI WG, Web Components WG, Marketing WG (Carbon for IBM.com).
- **External contributions** — через GitHub Pull Requests, требуется CLA (Contributor License Agreement) подписать.
- **RFCs** — для крупных архитектурных изменений (например, миграция React → Web Components, добавление новой темы).
- **SemVer строгий** — `@carbon/react` следует semver, breaking changes только в major (v10 → v11 → v12).

**Release cadence:** weekly minor releases для bug-fix, ежеквартальные feature releases, major раз в 2-3 года.

**Migration tooling:** `@carbon/upgrade` — CLI для автоматических migrations между мажорами (codemods).

```bash
npx @carbon/upgrade migrate
# выбрать миграцию (e.g., v10 → v11), tool применит codemods
```

---

## 3. Технический стек

### 3.1 React core (`@carbon/react`)

- **React 17/18** поддержка (v11+)
- **TypeScript** definitions ship'ятся внутри пакета
- **SCSS** для стилей (`@carbon/styles`)
- **CSS Custom Properties** для theming (без runtime CSS-in-JS)
- **Compose с любым фреймворком формы** (Formik, react-hook-form)

### 3.2 Web Components (`@carbon/web-components`)

Альтернативная имплементация для команд не-React:

- Built on **Lit** (`lit-html` + `lit-element`)
- Та же визуальная семантика, что и React-версия
- Tree-shakeable, ES Modules
- Подходит для Vue, Angular, Svelte, vanilla JS embeds

```html
<script type="module">
  import '@carbon/web-components/es/components/button/index.js';
</script>

<cds-button kind="primary">Submit</cds-button>
```

### 3.3 Иконки

- **2400+ icons** в трёх размерах (16px, 20px, 24px, 32px)
- SVG-based, оптимизированы svgo
- React: `import { Add } from '@carbon/icons-react'`
- Web: `import Add16 from '@carbon/icons/es/add/16'`

### 3.4 Charts (`@carbon/charts`)

Отдельный пакет, D3 под капотом, React + Vue + Angular wrappers. Чарты подбирают тему автоматически.

### 3.5 Documentation site

- **Gatsby** (исторически) → миграция на новый stack идёт
- **MDX** для контентных страниц
- **Storybook** для component playground (storybook.carbondesignsystem.com)
- **react.carbondesignsystem.com** — отдельный showcase для React

---

## 4. Ключевые принципы

### 4.1 Open by default

Всё — code, дизайн, документация, design tokens, иконки — публикуется под Apache 2.0 (код) и SIL OFL 1.1 (IBM Plex). Нет «paid tier», нет gated features. Это уникальная позиция для enterprise (Salesforce Lightning тоже open, но менее cross-product).

### 4.2 Accessibility-first

WCAG 2.1 AA — baseline, не добавка. Каждый компонент:

- Имеет automated a11y tests (axe-core, jest-axe)
- Покрыт keyboard navigation
- Имеет ARIA-атрибуты по умолчанию
- Контрастность проходит APCA + WCAG ratio
- Документирована roleplay (screen reader behavior)

См. accessibility статус каждого компонента в Storybook → A11y addon.

### 4.3 Themeable, not customizable

Carbon делает выбор: «вы можете переключить тему (4 варианта), но не переписать визуальный язык». Если вам нужна кастомизация цветов кнопки — Carbon не подходит. Это **opinionated framework**, не Tailwind.

### 4.4 Productive defaults

Каждый компонент работает out-of-the-box без props. Кнопка — `<Button>Save</Button>` уже корректная. Компонент с хорошими defaults > компонент с 30 props и без defaults.

### 4.5 Pattern over component

В Carbon for IBM Products акцент сместился с компонентов (`Button`, `Modal`) на паттерны (`EmptyState`, `Tearsheet`, `CreateInfluencer`). Pattern = «решение проблемы», а не «лего-кубик».

---

## 5. Notable patterns (5 уникальных решений)

### 5.1 Carbon for AI: AI Label + Explainability Popover

Каждый компонент, генерирующий AI-контент, маркируется:

```tsx
import { TextInput, AILabel } from '@carbon/react';

<TextInput 
  labelText="Email subject"
  value={aiGeneratedSubject}
  decorator={<AILabel autoAlign>
    <AILabelContent>
      <h3>AI Explained</h3>
      <p>Generated based on your previous emails to this contact.</p>
      <h4>Model</h4>
      <p>granite-3.0-8b-instruct</p>
      <h4>Confidence</h4>
      <p>87%</p>
    </AILabelContent>
  </AILabel>}
/>
```

UX-вывод: пользователь всегда знает, что текст был сгенерирован, и может «открыть капот» — увидеть модель, prompt, источники. Это **explainability-by-default**, не add-on.

### 5.2 G90/G100 dark mode с layered surfaces

Вместо одного `--background-dark` Carbon вводит лестницу слоёв:

```
Layer 00  (base background)         #161616
Layer 01  (cards on layer 00)       #262626
Layer 02  (elements on layer 01)    #393939
Layer 03  (elements on layer 02)    #525252
```

Material 3 делает то же elevation tinting, Carbon — explicit numerical layers. Backend-ассоциация: **z-index for color**.

### 5.3 Tearsheet (full-page modal)

Tearsheet — паттерн «full-screen overlay для сложного многошагового workflow» (создание сервиса, конфигурация интеграции). Отличается от modal:

- Full-screen viewport
- Постепенное раскрытие (steps revealed одно за одним)
- Inline navigation (steps на левой стороне)
- Persistent header с context (back-link, title, save)

Используется в IBM Cloud, Watson — везде, где «modal слишком мал, но навигация на отдельную страницу слишком груба». Аналог — Linear's command palette, но full-screen.

### 5.4 Data Table density

Carbon DataTable поддерживает 4 уровня density (`xs`, `sm`, `md`, `lg`):

- `xs` — для admin dashboards с 100+ строк, scan-mode
- `sm` — стандартная плотность для enterprise
- `md` — comfortable, default
- `lg` — для primary/высоко-важных данных, ~ B2C

Density через token `$layout-density`. Меняется без изменения логики.

### 5.5 Notification system: 3 типа × 3 inline mode

Carbon разделяет по сценарию:

- `Toast` — transient, ephemeral (исчезает через 4-8s)
- `Inline notification` — рядом с контекстом (внутри form field)
- `Action notification` — persistent с CTA (e.g., "Restart required")

В каждом — `kind` (success / info / warning / error / experimental), `lowContrast` boolean (для dark sections).

---

## 6. Что брать в свой проект (lessons)

### 6.1 Layered surfaces вместо binary light/dark

Если делаешь dark mode, не ограничивайся `--bg-dark`. Опредяй ladder:

```css
--layer-00: /* base */;
--layer-01: /* +1 elevation */;
--layer-02: /* +2 elevation */;
```

Получишь visual hierarchy без heavy shadows.

### 6.2 Density variants для data-heavy интерфейсов

Если у тебя B2B/SaaS dashboard, добавь density token. Power-users любят compact view (видеть больше за раз), новички — comfortable.

### 6.3 Pattern library поверх component library

Когда DS вырастает из «10 компонентов» в «50», начинай документировать паттерны (EmptyState, ErrorBoundary, BulkAction), не только примитивы. Carbon for IBM Products — образец.

### 6.4 AI label/explainability — must для AI-features

Если у тебя любая AI-feature, копируй паттерн `AILabel` + popover с моделью + confidence + источниками. Это станет industry standard в 2026-2027 (Anthropic, OpenAI и регуляторы EU AI Act к этому подталкивают).

### 6.5 Open-source ваш design system, если он не secret sauce

IBM получает: внешний QA, реальные бесплатные багрепорты, талант (наняли многих контрибьюторов как сотрудников), ассоциация бренда «IBM design». Цена: ~10-15% времени core-команды на community management. Если ты не в hyper-competitive consumer space — open-source ваш DS.

### 6.6 Codemods для миграций между major

`@carbon/upgrade` — образец infrastructure для DS-команд. Если делаешь breaking change в DS, **обязательно** напиши codemod. Без этого продукты застрянут на старой версии (Atlassian RFC-73 — case study, что без миграционных tools миграция растягивается на годы).

### 6.7 Storybook + dedicated showcase site

Carbon имеет три entry points:
- `carbondesignsystem.com` — design-first guidelines
- `react.carbondesignsystem.com` — code-first React playground
- Storybook — interactive component sandbox

Разная аудитория (designer / engineer / QA) — разные точки входа. Не пытайся вкатать всех в одну Storybook.

---

## 7. Documentation site walkthrough

`carbondesignsystem.com` — Gatsby-based, навигация:

```
Home
├── Get started
│   ├── Designers (Figma kits, principles)
│   ├── Developers (npm install, examples)
│   └── Contributors (RFC process, GitHub flow)
├── Designing
│   ├── Get started, Kits, Tools
│   └── Contribute
├── Developing
│   ├── Frameworks (React, Web Components, Angular, Vue)
│   ├── Get started
│   └── Contribute
├── Components
│   ├── Accordion, Breadcrumb, Button, Checkbox, ...
│   │   └── Каждый: Usage / Style / Code / Accessibility
├── Patterns
│   ├── Disabled states, Empty states, Forms, Login, Loading
├── Guidelines
│   ├── Carbon for AI, Color, Layout, Motion, Notifications
├── All about Carbon
│   ├── What is Carbon, Who uses Carbon, Brand guidelines
└── Community
    ├── Contributing, Working groups, Adopters
```

**Каждая компонентная страница** имеет 4 секции (стандарт Carbon docs):
1. **Usage** — когда использовать, варианты, примеры
2. **Style** — типографика, спейсинг, цвет
3. **Code** — props таблица, code examples, npm install
4. **Accessibility** — keyboard, ARIA, screen reader

Это **golden standard** документации DS. Большинство современных DS-сайтов копируют эту 4-секционную структуру.

---

## 8. Сравнение с другими DS

| Параметр | Carbon (IBM) | Material 3 (Google) | Polaris (Shopify) | Fluent 2 (Microsoft) | Atlassian DS |
|----------|--------------|---------------------|-------------------|----------------------|--------------|
| **Лицензия** | Apache 2.0 | Apache 2.0 | MIT | MIT | Apache 2.0 |
| **Стек** | React + Web Components + SCSS | Flutter / Web / Android / iOS | Web Components (2025+) | React + Web Components (FAST) | React + Compiled CSS-in-JS |
| **Темы** | 4 (white/g10/g90/g100) | 2 + dynamic theming | Light + dark | Light + dark + high contrast | Light + dark |
| **Целевая аудитория** | Enterprise B2B | Cross-platform consumer + apps | E-commerce SaaS embeds | Microsoft 365 + Windows | B2B SaaS (Jira/Confluence) |
| **Шрифт** | IBM Plex (открытый) | Roboto / system | Inter (web), system | Segoe UI / системные | Inter / SF / Atlassian Sans |
| **Pattern library** | Carbon for IBM Products | Material patterns (limited) | App Bridge patterns | Limited | Atlassian Patterns guide |
| **AI features** | Carbon for AI (mature) | Material You generative themes | — | Copilot guidelines | — |
| **Codemod tooling** | @carbon/upgrade | — | Polaris Migrator | — | @atlaskit/codemod-cli + Hypermod |
| **Audience size** | 500+ teams внутри IBM + open community | весь Android + significant web | ~ 100k+ Shopify dev | внутренний MS + Office add-ins | ~ 5000+ Atlassian apps |

### Когда Carbon > альтернатив

- Enterprise B2B продукт с data-heavy интерфейсами (dashboards, admin)
- Multi-product compamy, нужна унификация
- Нужна **серьёзная accessibility** (regulated industries: finance, healthcare, gov)
- Команда любит React + SCSS, не CSS-in-JS

### Когда Carbon ≠ выбор

- Consumer mobile-first приложение (Material лучше)
- E-commerce checkout (Polaris ближе)
- Нужна полная визуальная свобода (Tailwind/Radix Primitives, не Carbon)
- Brand-driven маркетинговые сайты (DS будет мешать)

### Когда «вдохновляться, не использовать»

- Layered surfaces ladder для своего dark mode
- Документация 4-секционная (Usage/Style/Code/A11y)
- AILabel pattern для AI-features
- Density variants для data tables
- Tearsheet для multi-step workflow

---

## Further reading

- [Carbon Design System (carbondesignsystem.com)](https://carbondesignsystem.com) — официальный сайт.
- [Carbon GitHub repo (carbon-design-system/carbon)](https://github.com/carbon-design-system/carbon) — монорепо с релизами.
- [Carbon for IBM Products](https://github.com/carbon-design-system/ibm-products) — pattern library.
- [Carbon for AI guidelines](https://carbondesignsystem.com/guidelines/carbon-for-ai/) — детальный гайд по AI-паттернам.
- [Carbon Labs (incubation space)](https://github.com/carbon-design-system/carbon-labs) — экспериментальные компоненты, AI Chat.
- [IBM Plex font (IBM/plex)](https://github.com/IBM/plex) — типографика, OFL + Apache 2.0.
- [Carbon: Designing inside Big Blue (Bethany Sonefeld, Medium)](https://medium.com/design-ibm/carbon-designing-inside-big-blue-8577883cfe42) — внутренний look на процесс.
- [Wikipedia: Carbon Design System](https://en.wikipedia.org/wiki/Carbon_Design_System) — короткая хронология.
- [Carbon AI Chat (carbon-design-system/carbon-ai-chat)](https://github.com/carbon-design-system/carbon-ai-chat) — chat framework на Carbon.

---

## Cross-references

- [`atomic_design.md`](atomic_design.md) — Carbon Labs / Carbon for IBM Products как «pattern over component» extension таксономии.
- [`design_tokens.md`](design_tokens.md) — Carbon themes как реализация 3-уровневой модели.
- [`component_architecture.md`](component_architecture.md) — Carbon React-импликация (compound components, slots).
- [`documentation_governance.md`](documentation_governance.md) — Carbon docs (4-секционная) как образец.
- [`theming_versioning.md`](theming_versioning.md) — `@carbon/upgrade` codemods, layered surfaces.
- [`shopify_polaris_evolution.md`](shopify_polaris_evolution.md) — другой open-source enterprise DS, контраст подходов.
- [`microsoft_fluent_2.md`](microsoft_fluent_2.md) — cross-platform vs Carbon enterprise-only.
- [`../11_practice_workflow/production_workflow_deep_dive_2026.md`](../11_practice_workflow/production_workflow_deep_dive_2026.md) — DS case studies (Carbon упомянут как enterprise образец).

---

## Changelog

- 2026-05-03 — создан. Покрывает историю 2014→2026, монорепо v11, Carbon for AI / Labs / IBM Products, темы white/g10/g90/g100, governance, IBM Plex, lesson list для middle/senior.
