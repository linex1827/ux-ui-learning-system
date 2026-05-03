# Shopify Polaris: эволюция React → Web Components 2024-2026

## TL;DR

Polaris — дизайн-система Shopify для admin / app developers / merchants. История: запущен 2017 как React-only library, к 2025 претерпел два радикальных пересмотра. **Большая миграция: Polaris React → Polaris Web Components** (стабилизация: API 2025-10, релиз октябрь 2025). Causes: 64KB hard-limit на UI Extensions, multi-framework reach (React + Preact + vanilla), zero-config consistency через автоматический CDN delivery. **Polaris Tokens** — отдельный npm-пакет (`@shopify/polaris-tokens`), теперь DTCG-compliant (W3C Design Tokens Format Module 2025.10). **App Bridge** — JS SDK для embedded apps, унифицирован с Polaris Web Components в одну delivery surface. Polaris React (старая) — в **maintenance mode**, новая разработка не идёт. Архитектурный урок: миграция фреймворков мудрее, чем переписывание; web components как abstraction layer переживают React. Backend-параллель: Polaris сделал то же, что gRPC для микросервисов — выбрал контракт (HTML Custom Elements), который независим от runtime (React/Vue/vanilla).

---

## 1. История и mission

### 1.1 Хронология

| Год | Событие |
|-----|---------|
| 2014 | Shopify нанимает первых in-house дизайнеров под единый стандарт |
| 2017 | Polaris 1.0 публичный релиз — React-only library, зачаток DS |
| 2018-2020 | Polaris активно используется внешними app-разработчиками; ~ 100k+ apps в Shopify App Store |
| 2021 | Polaris React v8 — major rewrite, переход на TypeScript |
| 2022 | Polaris React v11 — новая система токенов (CSS variables) |
| 2023 | Polaris React v12 — primitive + semantic token layers, готовность к будущей миграции |
| 2024 (early) | Анонс Polaris Web Components как стратегии «unified Polaris» (Web + Mobile + Embed) |
| 2024-2025 | Polaris Web Components в Release Candidate, активные beta-тесты с partner apps |
| 2025-10 | API 2025-10 — Polaris Web Components stable. UI Extensions переходят с React на Preact (64KB limit). Polaris React помечен **maintenance mode** |
| 2026 (apr) | Polaris Web Components — primary surface, React legacy, новые apps на Web Components |

<!-- CONFIDENCE: HIGH — release dates checked Shopify partners blog, gadget.dev coverage of API 2025-10 -->

### 1.2 Mission

Polaris эволюционировал mission три раза:

- **2017-2022:** «React component library для Shopify ecosystem». Цель — единый UI для встраиваемых приложений.
- **2023-2024:** «Tokens and components for any framework». Признали, что React monopoly мешает performance и reach.
- **2025+:** «Unified design system across Admin, Checkout, Customer Accounts, and Apps». Web Components как neutral protocol.

### 1.3 Зачем переход на Web Components

Три давления:

1. **64KB UI Extension limit.** Shopify enforced жёсткий лимит на bundle UI Extensions (выход в admin pages, checkout). React + Polaris React = 50-80KB только library, не оставалось места для логики.
2. **Framework agnostic.** Vue/Angular/Svelte/HTMX-based shops не могли использовать Polaris React. Web Components работают в любом DOM-context.
3. **Zero-config consistency.** Раньше: каждый app discloses Polaris version, могут быть разные UX. Сейчас: CDN delivery без version lock — Shopify обновляет, апдейт автоматически у всех.

---

## 2. Архитектура (tokens / components / governance)

### 2.1 Полный стек 2026

```
┌─────────────────────────────────────────────────────────────┐
│ Shopify Admin Surface                                        │
│ ┌──────────────────────┐  ┌──────────────────────────────┐ │
│ │ Embedded App (iframe)│  │ UI Extension (in-page)       │ │
│ │  - Polaris Web Comp. │  │  - Polaris Web Comp.         │ │
│ │  - App Bridge        │  │  - Preact (not React)        │ │
│ │  - User's framework  │  │  - 64KB hard limit           │ │
│ │    (React/Vue/...)   │  │                               │ │
│ └──────────────────────┘  └──────────────────────────────┘ │
│         │                          │                         │
│         └──────────┬───────────────┘                         │
│                    ▼                                         │
│  cdn.shopify.com/shopifycloud/polaris.js (auto-updating)    │
│  cdn.shopify.com/shopifycloud/app-bridge.js                 │
└─────────────────────────────────────────────────────────────┘
                    │
                    ▼
        @shopify/polaris-tokens (npm + RubyGems)
        DTCG-compliant Design Tokens (2025.10 spec)
```

### 2.2 Packages

**Активные (2026):**

- `@shopify/polaris` — старый React, **maintenance mode**, для legacy apps
- `@shopify/polaris-tokens` — design tokens, DTCG format, основа всего
- `@shopify/polaris-types` — TypeScript типы для Web Components
- `@shopify/app-bridge-types` — TypeScript типы App Bridge
- `polaris.js` (CDN-only) — Polaris Web Components, не npm-пакет
- `app-bridge.js` (CDN-only) — App Bridge runtime
- `@shopify/polaris-icons` — иконки (~ 700+)

**Рекомендуемая установка для нового app:**

```html
<script type="module" src="https://cdn.shopify.com/shopifycloud/app-bridge.js"></script>
<script type="module" src="https://cdn.shopify.com/shopifycloud/polaris.js"></script>
```

И всё — компоненты доступны в HTML:

```html
<s-page heading="My App">
  <s-section heading="Settings">
    <s-stack gap="base">
      <s-text-field label="Store name" value="My Store"></s-text-field>
      <s-button>Save</s-button>
    </s-stack>
  </s-section>
</s-page>
```

Префикс `s-` — Shopify-specific custom element namespace.

### 2.3 Tokens: DTCG compliance

`@shopify/polaris-tokens` — теперь DTCG-compliant:

```json
{
  "color": {
    "$type": "color",
    "bg": {
      "$type": "color",
      "fill": {
        "primary": {
          "$value": "#2c6ecb",
          "$description": "Primary action background color"
        }
      }
    }
  },
  "space": {
    "$type": "dimension",
    "100": { "$value": "4px" },
    "200": { "$value": "8px" },
    "400": { "$value": "16px" }
  }
}
```

Это позволяет любому DTCG-compliant tool (Tokens Studio, Style Dictionary, Knapsack, Supernova) парсить токены без custom adapters.

CSS variables (как было в Polaris React v11+):

```css
:root {
  --p-color-bg-fill-primary: #2c6ecb;
  --p-space-400: 16px;
  --p-text-heading-md-font-size: 1.25rem;
}
```

Префикс `--p-` — Polaris convention.

### 2.4 App Bridge — мост между app и admin

App Bridge — JS SDK + web components для коммуникации embedded app с Shopify admin shell:

```html
<!-- Запросить session token -->
<script>
  const token = await shopify.idToken();
  // используется для авторизации backend-запросов
</script>

<!-- Title bar в admin (extends за границы iframe) -->
<s-app-title-bar title="Products">
  <s-button slot="primary-action">Create product</s-button>
</s-app-title-bar>

<!-- Toast (всплывает поверх admin shell) -->
<script>
  shopify.toast.show('Product saved', { isError: false });
</script>

<!-- Modal (full-page in admin) -->
<s-modal id="confirm-delete">
  <s-page heading="Delete product?">
    <s-text>This cannot be undone.</s-text>
    <s-button tone="critical" slot="primary-action">Delete</s-button>
  </s-page>
</s-modal>
```

**Что даёт App Bridge:**

- **Авторизация** — `shopify.idToken()` без OAuth dance вручную
- **Direct Admin GraphQL access** — без backend-proxy
- **Native UI extensions** — toast, modal, navigation menu рендерятся как часть admin shell, а не внутри iframe
- **Lifecycle events** — onSubmit, onSave, onCancel из admin

Архитектурно App Bridge это **iframe ↔ parent window postMessage protocol**, обёрнутый в Custom Elements + JS SDK.

### 2.5 Governance

**Open-source поверхностная, фактически Shopify-controlled:**

- `Shopify/polaris` GitHub репо публичный, MIT license
- PRs принимаются, но фильтруются: внешние контрибьюции = ~ 5-10% от total
- Roadmap определяется внутри Shopify (priorities Admin team, Apps team, Checkout team)
- Major releases (semver `MAJOR.MINOR.PATCH`) — раз в 1-2 года, minor — еженедельно
- Breaking changes документируются в **Migration Guides** (отдельные страницы)
- **Polaris Migrator** — codemod tool для автоматических migrations

```bash
npx @shopify/polaris-migrator migrate v11-replace-color-tokens ./src
# Обновит все old token names на new
```

Это аналог `@carbon/upgrade` от IBM или `@atlaskit/codemod-cli` от Atlassian.

---

## 3. Технический стек

### 3.1 Polaris Web Components (current)

- **Custom Elements API** (web standards)
- **Lit** под капотом (большинство компонентов) или vanilla CE
- **Shadow DOM** — изолированные стили, не пробивается user CSS
- **CDN delivery** — нет npm install (для рантайма)
- **Auto-update** — Shopify пушит новые версии, у вас обновляется автоматически
- **TypeScript** — типы через `@shopify/polaris-types`

### 3.2 Polaris React (legacy, maintenance)

- React 17+/18
- TypeScript-first
- CSS Modules (исторически)
- Tokens через CSS variables (v11+)
- **НЕ рекомендуется для new apps**

### 3.3 UI Extensions stack (post 2025-10)

- **Preact**, не React
- 64KB hard limit
- Polaris Web Components встроены в runtime
- Запрещены heavy libraries (lodash, moment)
- TypeScript-friendly, но bundle-conscious

### 3.4 App Bridge

- Custom Elements + JS SDK
- Loaded from CDN
- Auto-updating (нет versioning в `<script>` теге)
- Communication via postMessage

---

## 4. Ключевые принципы

### 4.1 Web Components > React

Главный архитектурный bet 2024-2026: **HTML Custom Elements переживут React**. React — реализационная деталь, Web Components — стандарт W3C.

Backend-аналогия: gRPC/protobuf vs gRPC-Go vs gRPC-Python. Контракт (.proto) важнее, чем реализация.

### 4.2 Zero-config consistency

CDN delivery + auto-update = все Shopify apps синхронно получают новые компоненты, fix accessibility, security patches. Trade-off: вы не контролируете версию (если Shopify сломал — вы тоже сломан, пока не fix).

### 4.3 Performance over flexibility

64KB UI Extension limit — жёсткий выбор: лучше ограниченный API, чем медленный admin. Это влияет на дизайн-решения (нет heavy animations, нет sophisticated state management).

### 4.4 Tokens-first

Polaris Tokens это **отдельный пакет** (`@shopify/polaris-tokens`), который существует независимо от React/Web Components. Это позволяет non-Polaris UIs (мобильные apps Shopify, маркетинговые сайты) использовать те же tokens.

### 4.5 Embedded > standalone

Shopify apps embedded в admin (iframe) — primary use case. Polaris design assumes shell of Shopify admin around your app.

---

## 5. Notable patterns (5 уникальных)

### 5.1 Auto-updating CDN delivery

```html
<!-- НЕТ versioning! -->
<script src="https://cdn.shopify.com/shopifycloud/polaris.js"></script>
```

Сравни с Carbon / Atlassian, где npm version pin'ится. Полная противоположность.

**Pros:** instant security patches, нет migration cost, нет «застрявших» apps
**Cons:** breaking change Shopify = breaking change у вас, no rollback

Подходит только если provider (Shopify) — trusted и SemVer'ит идеально.

### 5.2 App Bridge title bar / modal вне iframe

UI extensions «пробивают» iframe boundary:

```html
<s-app-title-bar title="Products">
  <s-button slot="primary-action">New</s-button>
</s-app-title-bar>
```

Эта кнопка появляется в admin header, не внутри вашего app iframe. Native-like integration без iframe-tricks.

### 5.3 ResourceList / IndexTable — pattern для CRUD admin

Polaris имеет высокоуровневые паттерны для типовых admin интерфейсов:

```html
<s-resource-list>
  <s-resource-item id="123" url="/products/123">
    <s-stack gap="tight">
      <s-text variant="body-md">Product Name</s-text>
      <s-text variant="body-sm" tone="subdued">$99.00</s-text>
    </s-stack>
  </s-resource-item>
</s-resource-list>
```

Включают сразу: search, filter, sort, pagination, empty state, bulk actions. Не просто `<table>`.

### 5.4 Polaris Tokens primitive + semantic split (v12)

Two-tier token system:

```
PRIMITIVE                   SEMANTIC
color-blue-600          →   color-bg-fill-primary
color-gray-100          →   color-bg-surface-secondary
space-100               →   space-button-group-gap
```

**Зачем разделять.** Primitive — palette (могут добавляться), semantic — контракт (стабилен). Изменение palette не ломает компоненты.

Это та же 3-уровневая модель из `design_tokens.md`, явно canonized в API Polaris v12.

### 5.5 Maintenance-mode lifecycle для legacy

Polaris React не deprecated (резкий конец), а **maintenance mode**:
- Bug fixes принимаются
- Security patches применяются
- Новые features НЕ добавляются
- Migration guide рекомендует переход на Web Components

Это humane approach: дать app-разработчикам время мигрировать (1-2 года), не ломая прямо сейчас.

---

## 6. Что брать в свой проект (lessons)

### 6.1 Web Components для multi-framework org

Если у тебя micro-frontends или multiple stacks (React + Vue + Angular), Web Components как DS — лучший выбор. React-only DS будет пытаться диктовать stack каждой команде.

### 6.2 Tokens как отдельный пакет

Не лочи дизайн-tokens в React-пакет. Отдельный `@your-org/tokens` (DTCG-compliant) даёт:
- Использование в маркетинговых сайтах (HTML/CSS)
- Использование в мобильных приложениях (iOS Swift, Android Kotlin)
- Использование в Figma (через Tokens Studio)
- Independent release cadence от компонентной библиотеки

### 6.3 CDN delivery для зрелого DS

Если ваш DS зрелый (стабильный API, редкие breaking changes, хорошее CI), CDN delivery даёт:
- Security patches моментально
- Меньше migration overhead
- Cache hit rate (одна копия для всех ваших приложений)

Не делать для immature DS — risk велик.

### 6.4 Migration tooling — investment

Polaris Migrator, Carbon Upgrade, Atlassian Codemod — все понимают: без codemods миграции тонут. Если ваш DS планирует major versions, **выделите инженера на migration tooling** заранее.

### 6.5 Maintenance-mode > deprecated

Жёсткая deprecation = developer revolt + slow migration. Maintenance mode (security/bugfix only, no features) — soft pressure: «вы можете остаться, но новое только в Web Components». Психология людей: они мигрируют под морковку, не под палку.

### 6.6 Tradeoffs auto-updating

Polaris auto-update подходит для: Shopify-controlled environment, predictable releases, strong CI.
НЕ подходит для: enterprise где IT требует change-control, regulated industries, legacy systems.

### 6.7 Document the «why» of major rewrites

Polaris много писал в blog post «Polaris—unified and for the web (2025)» о причинах перехода. Это снижало developer anxiety. Если ваш DS делает major rewrite, инвестируй в narrative: что, зачем, что выиграешь.

---

## 7. Documentation site walkthrough

`shopify.dev/docs/api/app-home` (web components) и `polaris-react.shopify.com` (React legacy):

```
Polaris (legacy React docs)
├── Get started
├── Design
│   ├── Foundations (color, typography, layout)
│   ├── Tokens (primitives, semantic)
│   └── Patterns
├── Components
│   ├── Actions (Button, ButtonGroup)
│   ├── Layout and structure (Card, Page, Layout)
│   ├── Forms (TextField, Select, Checkbox)
│   ├── Navigation (Tabs, Pagination)
│   └── Feedback indicators (Banner, Toast, Spinner)
├── Patterns
│   ├── Date picking, Dual mode, Resource list
└── Tools (Polaris Migrator)

Polaris Web Components (shopify.dev)
├── App Home (iframe-embedded apps)
│   ├── Polaris Web Components reference
│   ├── App Bridge reference
│   └── Examples
└── UI Extensions
    ├── Available extension points
    ├── Polaris Web Components in extensions
    └── Preact patterns
```

Доки разделены: дизайнерам — старый сайт `polaris-react.shopify.com` (более «дизайнерский», богатый visuals), разработчикам — `shopify.dev` (more reference-like).

**Каждая компонентная страница** содержит:

1. **Properties** — props/attributes таблица
2. **Slots** — содержимое-слоты (как Carbon, но Web-Components-style)
3. **Examples** — live code editors
4. **Best practices** — когда использовать
5. **Accessibility** — ARIA, keyboard

---

## 8. Сравнение с другими DS

| Параметр | Polaris (Shopify) | Carbon (IBM) | Material 3 | Atlassian DS |
|----------|-------------------|--------------|------------|--------------|
| **Стек** | Web Components (CDN) + Preact | React + WC + SCSS | Multi-platform (Flutter/Web/Native) | React + Compiled CSS-in-JS |
| **Versioning** | Auto-update CDN, no version pin | npm semver pin | Semantic versioning | Independent per-package SemVer |
| **Tokens** | DTCG-compliant `@shopify/polaris-tokens` | `@carbon/themes` (proprietary format) | Material tokens (proprietary) | `@atlaskit/tokens` |
| **Embedded use case** | Optimized (App Bridge) | Limited | — | Limited (forge apps) |
| **Migration tooling** | Polaris Migrator (codemods) | @carbon/upgrade | — | @atlaskit/codemod-cli + Hypermod |
| **Bundle target** | 64KB UI extensions | flexible | depends on platform | flexible |
| **License** | MIT | Apache 2.0 | Apache 2.0 | Apache 2.0 |
| **Primary audience** | App developers (3rd party) | IBM internal + open enterprise | Mobile-first apps | Atlassian employees + 3rd party Forge apps |

### Когда Polaris > альтернатив

- Building Shopify app (не альтернатива — обязательное)
- Embedded e-commerce widgets
- Multi-framework UI ecosystem (React + Vue + vanilla)
- Bundle-size-critical environments

### Когда Polaris ≠ выбор

- Не Shopify-related продукт (overkill, lock-in)
- Нужна полная brand customization (Polaris opinionated)
- Standalone web app без embed-сценариев (зачем CDN delivery, не от Shopify)

### Когда «вдохновляться»

- Web Components как abstraction layer вместо React lock-in
- DTCG для tokens
- Maintenance-mode lifecycle для legacy
- Codemod-tooling для migrations
- Primitive + semantic token split
- App Bridge паттерн (если у тебя micro-frontends с iframe-isolation)

---

## Further reading

- [Polaris—unified and for the web (Shopify Partners Blog, 2025)](https://www.shopify.com/partners/blog/polaris-unified-and-for-the-web) — ключевая статья о переходе.
- [Polaris Goes Stable (Shopify Partners Blog)](https://www.shopify.com/partners/blog/polaris-goes-stable-the-future-of-shopify-app-development-is-here) — анонс stable WC, oct 2025.
- [Shopify App Bridge documentation](https://shopify.dev/docs/api/app-bridge) — reference SDK.
- [Polaris Web Components reference](https://shopify.dev/docs/api/app-home/polaris-web-components) — все компоненты.
- [Polaris Tokens GitHub (`Shopify/polaris-tokens`)](https://github.com/Shopify/polaris-tokens) — пакет токенов.
- [Polaris React (legacy)](https://polaris-react.shopify.com) — старый сайт, всё ещё useful для design guidelines.
- [Polaris Migrator tool](https://polaris-react.shopify.com/tools/polaris-migrator) — codemods.
- [DTCG Design Tokens spec 2025.10](https://www.designtokens.org/tr/drafts/format/) — context для Polaris Tokens compliance.
- [Shopify API 2025-10 deep dive (gadget.dev)](https://gadget.dev/blog/shopify-api-2025-10-web-components-preact) — third-party анализ migration.

---

## Cross-references

- [`design_tokens.md`](design_tokens.md) — Polaris Tokens как реализация DTCG-compliant 3-уровневой модели.
- [`component_architecture.md`](component_architecture.md) — Web Components vs React tradeoffs.
- [`theming_versioning.md`](theming_versioning.md) — Polaris auto-update CDN как antithesis npm-pinning.
- [`documentation_governance.md`](documentation_governance.md) — Polaris docs split (designers vs developers).
- [`ibm_carbon_design_system.md`](ibm_carbon_design_system.md) — другой open-source enterprise DS, контраст подходов.
- [`atlassian_design_system.md`](atlassian_design_system.md) — Compiled CSS-in-JS vs Web Components.
- [`../11_practice_workflow/production_workflow_deep_dive_2026.md`](../11_practice_workflow/production_workflow_deep_dive_2026.md) — Polaris case studies.

---

## Changelog

- 2026-05-03 — создан. Покрывает миграцию React→Web Components 2024-2026, API 2025-10 stable WC, App Bridge, Polaris Tokens DTCG-compliance, maintenance-mode lifecycle, lessons для multi-framework orgs.
