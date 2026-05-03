# Microsoft Fluent 2 Design System

## TL;DR

Fluent 2 — пятая major-итерация Microsoft Design Language (предки: Metro 2010 → Fluent 1 2017 → Fluent 2 2023). Cross-platform DS, покрывающий Windows 11, Office 365 (Word/Excel/PowerPoint/Outlook/Teams), Web (microsoft.com), iOS, Android. Архитектурное ядро: **single token system** (color / corner radius / stroke / spacing / size), **per-platform component implementations** с identical visual semantics. Технический стек: `@fluentui/react-components` (React 18, FluentProvider + theme), `@fluentui/web-components` (FAST framework, Web Components), Fluent UI React Native, Fluent for Android/iOS native. Все open-source MIT, GitHub `microsoft/fluentui` + `microsoft/fast`. Documentation site (fluent2.microsoft.design) построен на Astro для performance — case study в Astro blog. Notable: первая major DS, явно сделавшая «one Microsoft» philosophy архитектурным принципом, а не маркетинговым лозунгом. Backend-параллель: Fluent 2 = Protocol Buffers схема, имплементированная разными runtime'ами (gRPC-Go, gRPC-Python) — единая семантика, разные реализации.

---

## 1. История и mission

### 1.1 Хронология Microsoft design languages

| Год | Язык / DS | Контекст |
|-----|-----------|----------|
| 2008 | Aero (Vista, Win 7) | Skeuomorphic + glass effects |
| 2010 | Metro / Modern UI | Windows Phone 7, плоский typography-first |
| 2012 | Microsoft design language (Metro evolved) | Windows 8 tiles |
| 2014-2016 | Office Fabric / Fabric Core | UI library для Office web |
| 2017 | **Fluent Design System (Fluent 1)** | Microsoft Build, объявлен унифицированным DS для Windows + Office + Web |
| 2018 | Office UI Fabric React → renamed Fluent UI React | Слияние брендов |
| 2020-2021 | Fluent UI v8 (стабильный для Office) | Major rewrite |
| 2022 | Fluent UI v9 (pre-Fluent 2) | React 18, hooks-based |
| 2023 | **Fluent 2 launch** | Microsoft Build 2023, обновлённый visual language, новый сайт fluent2.microsoft.design |
| 2024 | Astro-based docs site released | Case study на astro.build |
| 2024-2025 | Fluent UI Web Components (FAST-based) расширение | |
| 2026 (apr) | Fluent 2 stable, активная разработка cross-platform parity |

### 1.2 Mission

Fluent 2 mission — «one Microsoft across the products we offer, the services we provide, and the communities we make». Расшифровка:

1. **Cohesive visual identity** — пользователь видит continuity между Word, Excel, Teams, Outlook, microsoft.com, Edge, GitHub Copilot.
2. **Productive defaults** — компоненты работают без конфигурации; разработчик не тратит время на «как сделать standard button».
3. **Cross-platform fidelity** — одна семантика на 5 платформах: Windows, macOS, Web, iOS, Android.
4. **Accessibility built-in** — WCAG 2.1 AA, Microsoft assistive tech first-class (Narrator, Voice Access).

### 1.3 Что нового в Fluent 2 (vs Fluent 1)

Из официального whatisnew:

1. **Cohesive color system** — переработана палитра, унифицирована между brand и neutral colors.
2. **Token system** — explicit token layer (как в Material 3, Carbon).
3. **Standardized corners** — единый corner radius scale (вместо ad-hoc per-component).
4. **Customizability** — theming через FluentProvider, поддержка brand colors.
5. **Robust usage guidance** — расширенная документация, do/don't примеры.
6. **Accessibility notation** — explicit a11y notes на каждой компонентной странице.

Sublty но важно: Fluent 2 убрал «Acrylic material» (полупрозрачные blur-effects) как первичный паттерн. Теперь это optional decoration, а не core principle.

---

## 2. Архитектура (tokens / components / governance)

### 2.1 Token system

Fluent 2 design language file housees global + alias styling variables:

```
GLOBAL TOKENS (raw values)
├── Color
│   ├── colorBrandBackground       #0F6CBD (default brand: communication blue)
│   ├── colorNeutralBackground1    #FFFFFF / #1F1F1F (light/dark)
│   ├── colorPaletteRedForeground1 #B10E1C
│   └── ... (~ 1000+ raw tokens)
├── Spacing
│   ├── spacingHorizontalXS  4px
│   ├── spacingHorizontalS   8px
│   ├── spacingHorizontalM   12px
│   ├── spacingHorizontalL   16px
│   ├── spacingHorizontalXL  20px
│   └── spacingVerticalXXL   32px
├── Border radius
│   ├── borderRadiusSmall    2px
│   ├── borderRadiusMedium   4px
│   ├── borderRadiusLarge    6px
│   └── borderRadiusXLarge   8px
├── Stroke width
│   ├── strokeWidthThin      1px
│   ├── strokeWidthThick     2px
│   └── strokeWidthThicker   3px
└── Typography
    ├── fontFamilyBase       'Segoe UI Variable', sans-serif
    ├── fontSizeBase200-1000 12px → 68px
    └── fontWeightRegular/Medium/Semibold

SEMANTIC ALIAS TOKENS
├── colorNeutralForeground1     (text on neutral surfaces)
├── colorNeutralStroke1         (default border)
├── colorBrandStroke1           (brand-coloured borders)
└── shadow2 / shadow4 / shadow8 / shadow16 / shadow28 / shadow64
```

Spacing — multi-platform (та же шкала для web, iOS, Android, Windows). Color — split на «light theme», «dark theme», «high contrast».

### 2.2 Themes

Fluent 2 ship'ит несколько prebuilt themes:

```typescript
import {
  webLightTheme,
  webDarkTheme,
  teamsLightTheme,
  teamsDarkTheme,
  teamsHighContrastTheme,
} from '@fluentui/react-components';

<FluentProvider theme={webLightTheme}>
  <App />
</FluentProvider>
```

Темы:
- `webLightTheme` / `webDarkTheme` — для general web apps
- `teamsLightTheme` / `teamsDarkTheme` — для Teams-embedded apps (другие brand colors)
- `teamsHighContrastTheme` — для users с visual impairments
- Custom themes через `createLightTheme(brandRamp)` / `createDarkTheme()`

### 2.3 Component library structure

```
@fluentui/react-components (npm package)
├── Button, Tooltip, Tag
├── Input, Select, Slider, RadioGroup, Checkbox
├── Tabs, Accordion, TreeItem
├── Popover, Menu, Dialog, Drawer
├── DataGrid, Table, List
├── Toolbar, Breadcrumb, Nav
├── Spinner, ProgressBar, Skeleton
├── Toast (via @fluentui/react-toast)
└── Theme: FluentProvider, makeStyles, mergeClasses

@fluentui/web-components (CDN-friendly)
├── fluent-button, fluent-text-input, ...
├── Built on @microsoft/fast-element
└── Distributed as ES Modules
```

### 2.4 UI kits → code library mapping

Fluent 2 явно пишет «UI kits с code library mapping» в Figma:

- В Figma design kit каждый компонент имеет linked GitHub URL и Storybook URL
- Designer открывает компонент → видит «Implemented in @fluentui/react-components: <Button />»
- Это убирает «dead components» (компонент в Figma, нет в коде или vice versa)

Этот mapping реализован через **Component metadata** в Figma (custom properties) + **Storybook stories** в коде. См. также Figma Code Connect (см. `../07_design_tools/handoff_devmode_storybook.md`) — стандарт от Figma, который Microsoft был among the first to adopt.

### 2.5 Governance

**Open-source on GitHub:**

- `microsoft/fluentui` — main monorepo (React, React Native, Web Components)
- `microsoft/fast` — FAST framework (foundation для Web Components)
- MIT license
- Contributions welcome через Pull Requests + RFC discussions

**Internal governance:**

- **Fluent Design System team** — ~ 30+ people в Microsoft, distributed (US, Israel, India)
- Working groups: A11y, Web Components, React, Cross-platform
- Roadmap координируется с Office, Windows, Edge teams (major customers)
- **Compatibility commitment:** API stability gauranteed — major versions редкие (~ раз в 2-3 года)

**Versioning:**
- `@fluentui/react-components` — semantic versioning, текущая `^9.x`
- `@fluentui/web-components` — отдельный versioning track
- Deprecated `@fluentui/react` (v8, классический) — maintenance mode для legacy Office apps

---

## 3. Технический стек

### 3.1 React (`@fluentui/react-components`, v9)

- **React 18+** required
- **TypeScript-first** (типы ship'ятся)
- **Griffel** (CSS-in-JS, in-house Microsoft solution) — atomic CSS generation
- **makeStyles + mergeClasses** API для local styling
- **Hooks-based components** (functional, no classes)

```tsx
import { Button, makeStyles, tokens } from '@fluentui/react-components';

const useStyles = makeStyles({
  card: {
    backgroundColor: tokens.colorNeutralBackground1,
    padding: tokens.spacingHorizontalM,
    borderRadius: tokens.borderRadiusMedium,
    boxShadow: tokens.shadow4,
  },
});

function MyCard() {
  const styles = useStyles();
  return (
    <div className={styles.card}>
      <Button appearance="primary">Save</Button>
    </div>
  );
}
```

**Griffel** под капотом генерирует atomic CSS classes (как Tailwind), но через type-safe JS API. Compile-time optimization через Webpack/Next plugin.

### 3.2 Web Components (`@fluentui/web-components`)

Built on Microsoft FAST:

- **@microsoft/fast-element** — низкоуровневые WC primitives
- **@microsoft/fast-foundation** — design-system-independent компоненты
- **@fluentui/web-components** — стилизованные под Fluent 2

```html
<script type="module">
  import { 
    provideFluentDesignSystem, 
    fluentButton, 
    fluentTextField 
  } from '@fluentui/web-components';
  
  provideFluentDesignSystem().register(
    fluentButton(),
    fluentTextField()
  );
</script>

<fluent-button appearance="accent">Save</fluent-button>
<fluent-text-field placeholder="Email"></fluent-text-field>
```

Используется в Microsoft Edge, Office Web (часть legacy surfaces), некоторых Microsoft.com properties.

### 3.3 React Native (`@fluentui/react-native`)

Отдельный repo `microsoft/fluentui-react-native` — компоненты для iOS / Android через React Native. Используется в Microsoft Outlook Mobile, Teams Mobile, OneNote Mobile.

### 3.4 Native (Windows / iOS / Android)

- **Windows:** WinUI 3 — native компоненты, унифицированы с Fluent 2 visual semantics
- **iOS:** Fluent UI iOS (`microsoft/fluentui-apple`)
- **Android:** Fluent UI Android (`microsoft/fluentui-android`)

Каждая native-имплементация поддерживает identical visual seimantics, но с platform-specific UX patterns (e.g., iOS native modal style).

### 3.5 Documentation site (Astro)

Microsoft публично писали о выборе Astro для fluent2.microsoft.design:

- **10 месяцев** разработки
- **200+ страниц** контента
- **Island architecture** — статический HTML с inline interactive components
- Half-time loading vs предыдущая Next.js версия
- Performance gains: LCP, CLS, FID все improved

Это interesting case study — большая Microsoft property выбрала Astro поверх внутренних React-фреймворков.

---

## 4. Ключевые принципы

### 4.1 One Microsoft

Унификация — не marketing buzzword, архитектурный принцип:
- Один token system на 5 платформ
- Identical component anatomies (Button = Button везде, разная только рендеринг)
- Один Figma design kit с per-platform variants

### 4.2 Cross-platform не равно lowest-common-denominator

Fluent 2 уважает platform conventions:
- iOS Modal — slide-up sheet (native)
- Android Modal — bottom sheet с drag handle
- Windows Dialog — centered modal с acrylic
- Web Dialog — centered modal без acrylic

Visual identity общая, UX patterns native. Это редкое.

### 4.3 Token-first theming

Custom themes через `createLightTheme(brandRamp)` — даёшь brand color ramp (16 значений от lightest до darkest), Fluent сам собирает все semantic aliases. Не нужно вручную override каждый component.

### 4.4 Performance over richness

Fluent 1 имел acrylic, reveal effects, parallax — heavy animations. Fluent 2 их *оставил*, но *деградировал важность*. Default компонент быстрый и плоский, эффекты — opt-in.

### 4.5 Accessibility notation everywhere

Каждая страница компонентной документации имеет explicit `## Accessibility` секцию: keyboard, ARIA, role, screen reader behavior. Это formal commitment, не «best effort».

---

## 5. Notable patterns (5 уникальных)

### 5.1 Griffel: atomic CSS-in-JS

Microsoft создал собственный CSS-in-JS engine (Griffel), потому что Emotion/styled-components не давали performance, нужный для Office Web (миллионы пользователей). Griffel:

- Generates atomic CSS classes (как Tailwind)
- Type-safe API через TypeScript
- Build-time extraction (нет runtime overhead в production)
- Deduplicated styles (одна вариация = один class в финальном CSS)

```tsx
const useStyles = makeStyles({
  // Each property = atomic class
  text: {
    fontSize: '16px',     // generated as .f-fontSize-16
    color: tokens.colorNeutralForeground1,  // .f-color-neutral-fg1
  },
});
```

Open-source: `griffel` на npm.

### 5.2 Brand ramp → auto-generated theme

Один argument в `createLightTheme()`:

```typescript
import { createLightTheme, BrandVariants } from '@fluentui/react-components';

const myBrandRamp: BrandVariants = {
  10: '#020305',
  20: '#0E1419',
  30: '#162028',
  40: '#1C2A36',
  50: '#243440',
  60: '#2D404C',
  70: '#374B59',
  80: '#3F5666',
  90: '#476273',
  100: '#506E80',
  110: '#5A7B8E',
  120: '#65899D',
  130: '#7297AA',
  140: '#82A6B7',
  150: '#94B5C4',
  160: '#A6C4D2',
};

const myLightTheme = createLightTheme(myBrandRamp);
```

Fluent рассчитает все semantic aliases (`colorBrandBackground`, `colorBrandStroke1`, etc.). Это ремоделирование Material 3 dynamic theming, но более controlled — ramp уже defined, не genereated на runtime.

### 5.3 Compound components с slots

Fluent 2 React-компоненты используют compound pattern:

```tsx
<Card>
  <CardHeader 
    image={<Avatar />}
    header="Header text"
    description="Description"
    action={<Button>Action</Button>}
  />
  <CardPreview>
    <img src="..." />
  </CardPreview>
  <CardFooter>
    <Button appearance="primary">Save</Button>
    <Button>Cancel</Button>
  </CardFooter>
</Card>
```

Slots позволяют гибкое composition без losing structure.

### 5.4 Theme switching без re-render

`FluentProvider` в React не вызывает re-render при theme switch — Griffel CSS classes уже включают both themes (через CSS variables), нужен только class swap на root.

```tsx
<FluentProvider theme={isDark ? webDarkTheme : webLightTheme}>
  <App />
</FluentProvider>
```

Switch instant, без layout shift.

### 5.5 Liquid Glass / acrylic как opt-in (Fluent 1 legacy)

«Acrylic material» (полупрозрачные blur-эффекты) — feature Fluent 1, в Fluent 2 переведена в **opt-in decoration**:

```css
.acrylic-surface {
  backdrop-filter: blur(40px) saturate(125%);
  background-color: var(--fluent-acrylic-background);
}
```

Используется selectively (Windows Mica, command bars) — не как core paradigm. Apple iOS 26 Liquid Glass — близкий концепт, но Apple сделал его primary, Microsoft — secondary.

<!-- CONFIDENCE: MEDIUM — Liquid Glass detail на стороне Apple, Microsoft использует acrylic исторически. Связь не explicit. -->

---

## 6. Что брать в свой проект (lessons)

### 6.1 Token-first cross-platform

Если у тебя web + mobile продукт, начни с tokens (один JSON), затем имплементируй per-platform components. Не наоборот (компоненты сначала, токены retrofit).

### 6.2 Brand ramp generator

Не пиши вручную 16 оттенков brand color. Используй algorithm (Material's tonal palettes, Fluent's brand ramp). Tools: [Leonardo by Adobe](https://leonardocolor.io), [Open Color](https://yeun.github.io/open-color/), Material Theme Builder. Получаешь full ramp + ratios для accessibility.

### 6.3 Atomic CSS-in-JS для performance

Если CSS-in-JS медленный (Emotion, styled-components в высоконагруженном app), смотри на atomic alternatives: Griffel, Vanilla Extract, Linaria. Build-time generated atomic CSS даёт Tailwind-like performance с type-safe DX.

### 6.4 Per-platform UX, shared visual semantics

Не делай «iOS modal looks like Android». Shared: brand colors, typography, spacing scale. Per-platform: gesture patterns, navigation paradigms. Это compatibility, не uniformity.

### 6.5 Astro для documentation sites

Если ваш DS docs в Next.js / Gatsby и медленный, попробуй Astro. Microsoft case study показывает: 50% faster LCP, чем Next.js, для content-heavy документация. Особенно если контент — mostly static (markdown), interactive — selectively.

### 6.6 Native mappers для UI kits

Связывай Figma component с code component через Code Connect или metadata. Без этого designers и developers расходятся: «у нас новый Avatar» vs «в коде нет такого Avatar». Microsoft был early adopter этого pattern.

### 6.7 Compound components для гибкости

Не пиши `<Card title="..." footer={...} headerAction={...} />` с 20 props. Пиши compound с slots: `<Card><CardHeader>...</CardHeader></Card>`. Гибче, читаемее, тестируется лучше.

---

## 7. Documentation site walkthrough

`fluent2.microsoft.design`:

```
Home
├── Get started
│   ├── What is new (whatisnew)
│   ├── Design (designer onboarding)
│   ├── Develop (developer onboarding, Storybook links)
│   └── Migration from Fluent 1
├── Foundations
│   ├── Color (palette + semantic + tokens)
│   ├── Iconography (Fluent Icons library)
│   ├── Layout (grid + spacing scale)
│   ├── Materials (acrylic, mica) — optional
│   ├── Motion (easing curves)
│   ├── Shape (radius scale, corner system)
│   ├── Stroke (width scale)
│   └── Typography (Segoe UI Variable + scale)
├── Layout
│   ├── Responsive grid
│   ├── Page templates
│   └── Patterns (form layout, dashboard layout)
├── Web (отдельный раздел для web platform)
├── Windows (Win 11 specific)
├── iOS / Android (mobile)
└── Office (Office-embedded patterns)
```

Каждая страница компонента (Foundations / Web / Windows):
1. **Anatomy** — labelled diagram
2. **Behavior** — interactions, states
3. **Usage guidance** — do/don't, examples
4. **Specs** — measurements, tokens used
5. **Accessibility** — keyboard, ARIA, screen reader

Site построен на Astro (см. astro.build case study).

---

## 8. Сравнение с другими DS

| Параметр | Fluent 2 (Microsoft) | Material 3 (Google) | Carbon (IBM) | HIG (Apple) |
|----------|---------------------|---------------------|--------------|-------------|
| **Cross-platform** | Web + Win + Office + iOS + Android | Web + Android + iOS + Flutter | Web + Web Components | iOS + macOS + watchOS + tvOS + visionOS |
| **Лицензия** | MIT | Apache 2.0 | Apache 2.0 | Proprietary (HIG public, Swift libs limited) |
| **Web stack** | React (Griffel) + Web Components (FAST) | Web Components (MWC) | React + WC + SCSS | SwiftUI (no web) |
| **Tokens** | JSON tokens (proprietary) | Material tokens (Material Tokens / DTCG-pending) | `@carbon/themes` | SF Symbols + native APIs |
| **Brand customization** | Brand ramp generator | Dynamic theming (Material You) | Theme switch (4 fixed) | Limited (system-controlled) |
| **Open source** | Yes (microsoft/fluentui) | Yes (Material Web) | Yes (carbon-design-system) | Partially (open libs limited) |
| **Documentation tool** | Astro (since 2024) | Custom + Material site | Gatsby | Apple website |

### Когда Fluent 2 > альтернатив

- Microsoft 365 / Office add-in (обязательно)
- Windows 11 native apps (WinUI 3 + Fluent 2)
- Enterprise web apps с Microsoft brand association
- Cross-platform мобильное приложение в Microsoft ecosystem (Outlook, Teams)

### Когда Fluent 2 ≠ выбор

- Не Microsoft-связанный продукт (привязка к brand identity)
- Consumer-facing app без enterprise feel
- Нужна полная brand свобода (Fluent 2 opinionated в radius, motion, color)

### Когда «вдохновляться»

- Brand ramp generator → adopt для своих themes
- Per-platform compound visual semantics → как обсуждено в lesson 6.4
- Atomic CSS-in-JS (Griffel) → performance-critical apps
- Astro для docs sites → static + interactive split
- Compound components с slots → flexibility pattern

---

## Further reading

- [Fluent 2 Design System (fluent2.microsoft.design)](https://fluent2.microsoft.design) — официальный сайт.
- [What's new in Fluent 2](https://fluent2.microsoft.design/get-started/whatisnew) — описание изменений vs Fluent 1.
- [Fluent UI GitHub (microsoft/fluentui)](https://github.com/microsoft/fluentui) — main monorepo.
- [FAST framework (microsoft/fast)](https://github.com/microsoft/fast) — Web Components foundation.
- [Astro case study: Microsoft Fluent 2 site](https://astro.build/case-studies/microsoft/) — почему Astro выбрали для docs.
- [Fluent UI Web Components on Microsoft Learn](https://learn.microsoft.com/en-us/fluent-ui/web-components/) — Web Components reference.
- [@fluentui/react-components on npm](https://www.npmjs.com/package/@fluentui/react-components) — npm-пакет React.
- [Griffel CSS-in-JS](https://griffel.js.org) — Microsoft's atomic CSS-in-JS.
- [Fluent 2: My three-year journey (Filip Aleksandrow, Medium)](https://medium.com/design-bootcamp/my-three-year-journey-building-the-home-for-fluent-2-f83f343793c5) — внутренняя история.

---

## Cross-references

- [`design_tokens.md`](design_tokens.md) — token system как основа Fluent 2 cross-platform parity.
- [`component_architecture.md`](component_architecture.md) — compound components, slots, Griffel.
- [`theming_versioning.md`](theming_versioning.md) — brand ramp generation, theme switching без re-render.
- [`documentation_governance.md`](documentation_governance.md) — Astro choice для docs site.
- [`ibm_carbon_design_system.md`](ibm_carbon_design_system.md) — другой enterprise cross-product DS, контраст подходов.
- [`shopify_polaris_evolution.md`](shopify_polaris_evolution.md) — Web Components сравнение (FAST vs Lit).
- [`../07_design_tools/handoff_devmode_storybook.md`](../07_design_tools/handoff_devmode_storybook.md) — UI kit ↔ code mapping pattern.
- [`../11_practice_workflow/production_workflow_deep_dive_2026.md`](../11_practice_workflow/production_workflow_deep_dive_2026.md) — Microsoft as case study.

---

## Changelog

- 2026-05-03 — создан. Покрывает Fluent 1 → Fluent 2 эволюцию 2017→2023, cross-platform архитектуру, Griffel CSS-in-JS, FAST framework, Astro docs site, brand ramp generator, lessons для multi-platform DS.
