# Icon libraries 2026 — Iconify, Lucide, Phosphor, Heroicons, Material Symbols, SF Symbols

## TL;DR

6 ключевых библиотек на 2026. **Lucide** (1700+ icons, ISC) — победитель web-стандарт, ~29M weekly downloads, fork Feather, дефолт shadcn/ui. **Phosphor** (1248+ icons × 6 weights = 7K+ permutations, MIT) — единственный free набор с duotone. **Heroicons** (~300 outline + ~300 solid + ~300 mini + ~300 micro, MIT) — узкий, hand-polished, Tailwind ecosystem. **Iconify** (200K+ icons из 150+ sets, MIT) — мета-фреймворк, единый API над всеми библиотеками. **Material Symbols** (~3.3K, Apache 2.0) — variable font с 4 axes (fill/weight/grade/optical-size), Google Android/web. **SF Symbols 7** (6900+, Apple TOS) — iOS/macOS-only, нельзя в web/Android. Выбор: web-product → Lucide; multi-brand experimental → Iconify; нужен duotone → Phosphor; Tailwind first → Heroicons; Android native → Material; Apple ecosystem → SF Symbols.

---

## 1. Зачем библиотеку, а не «свои иконки»

Backend-аналогия: rolling your own icons = rolling your own crypto. Можно, но обычно не нужно.

**Свои иконки оправданы когда:**
- Бренд требует уникального стиля (custom mascot, illustrative)
- Domain-specific символика (медицина, авиация, indoor maps)
- 1–2 десятка штук — рисуются за день

**Готовая библиотека выигрывает когда:**
- 50+ символов
- Нужна consistency (один stroke width, grid, optical sizing)
- Нужна доступность множества weights/styles
- Время-to-market важнее уникальности

Visual hierarchy через icon size/weight требует, чтобы все иконки сидели на одной grid-системе. Самостоятельно поддерживать 200 иконок на 24px grid с 1.5px stroke — это full-time job дизайнера. Готовая библиотека уже сделала эту работу.

---

## 2. Lucide — current default web (2026)

### 2.1 Факты

- **Origin:** fork Feather Icons (когда Feather перестал обновляться)
- **Count:** 1700+ icons (на 2026, постоянно растёт)
- **Style:** outline, 24×24 view box, 1.5px stroke, rounded corners
- **License:** ISC (functionally equivalent to MIT, simpler text — free for commercial)
- **Popularity:** ~29.4M weekly downloads `lucide-react` (vs `react-icons` 5.4M, `@radix-ui/react-icons` 2.6M, `@heroicons/react` 2M)
- **Stars:** 21,300+ on GitHub
- **Bundle:** ~5.16 KB for 50 icons, ~15.72 KB for 200 (самый легковесный среди outline-only)

### 2.2 Сильные стороны

- **Default в shadcn/ui** — самой популярной React-DS-template
- **Tree-shakeable** — каждая иконка отдельный component, импортируешь только нужное
- **Multi-framework** — React, Vue, Svelte, Angular, Solid, Preact, Qwik, Web Components, vanilla
- **API стабильный** — используется в Vercel, Linear, Cal.com, тысячах OSS проектов
- **Активное community** — PR на новые иконки мерджатся быстро

### 2.3 Слабые стороны

- **Только outline** — нужен solid вариант → используй другую библиотеку
- **Нет duotone/multitone** — для emphasis патчинг через CSS
- **24px optimized** — на 16px иногда теряет детали (нет hand-tuned mini)

### 2.4 Когда брать

- Web app любого размера, default choice
- Нужен консистентный outline стиль
- React/Vue/Svelte stack
- Ребята уже на shadcn/ui — не меняй

```bash
npm i lucide-react
```

```tsx
import { Heart, User, Settings } from 'lucide-react';

<Heart className="h-4 w-4" />
<User size={20} strokeWidth={2.5} />
```

---

## 3. Phosphor Icons — единственный free duotone

### 3.1 Факты

- **Origin:** проект Helena Zhang, ~2020
- **Count:** 1248+ icons × 6 weights = 7488+ visual permutations
- **Weights:** Thin, Light, Regular, Bold, Fill, **Duotone** (last one rare in free libs)
- **License:** MIT
- **Designed at:** 16×16 base, scales gracefully to 256+
- **Bundle:** +33.91 KB for 50 icons, +102.27 KB for 200 (тяжелее Lucide ×6 за счёт всех weights)

### 3.2 Сильные стороны

- **6 weights** — единственная free библиотека с такой палитрой
- **Duotone** — два-tone эффект с 30% opacity на secondary, делает иконки «живыми»
- **Multi-platform** — web, React, Vue, Flutter, Elm, Sketch, Figma
- **Stroke-information сохранён** — можно дотюнить стиль через CSS
- **Идеально для design-led product** — где иконки несут эмоциональный заряд

### 3.3 Слабые стороны

- **Меньше icons** чем Lucide (1248 vs 1700+) — может не быть нишевого глифа
- **Тяжёлый bundle** при импорте многих weights одновременно
- **Менее популярен** (~100K weekly downloads `@phosphor-icons/react`)

### 3.4 Когда брать

- Брендированный продукт где icons = часть identity
- Нужен duotone (notion-style, Linear-style)
- Готов платить bundle-cost за визуальное богатство

```bash
npm i @phosphor-icons/react
```

```tsx
import { Heart, Star } from '@phosphor-icons/react';

<Heart weight="duotone" size={24} />
<Star weight="fill" color="#FFD700" />
```

---

## 4. Heroicons — Tailwind ecosystem

### 4.1 Факты

- **Origin:** Tailwind Labs (Adam Wathan & co)
- **Count:** ~300 unique × 4 size-optimized variants = 1200+ assets
- **Variants:**
  - **24px outline** (1.5px stroke, 24×24 view box)
  - **24px solid** (filled)
  - **20px mini** (hand-polished для tighter UI)
  - **16px micro** (с Heroicons 2.1, для самой плотной плотности)
- **License:** MIT
- **Bundle:** +3.49 KB for 50, +19.09 KB for 200

### 4.2 Сильные стороны

- **Каждый размер hand-tuned** — не scaled, а отдельно нарисован для 16/20/24
- **Идеальная Tailwind интеграция** — `<HeartIcon className="h-4 w-4 text-blue-500" />`
- **Маленький, фокусированный набор** — нет 1700 вариантов «руки», только нужные UI
- **Качество > количество** — каждый icon вылизан Adam Wathan'ом лично
- **Самый компактный bundle** на маленьких объёмах

### 4.3 Слабые стороны

- **~300 icons** — не покроет нишевые домены
- **Нет middle weights** (только outline и solid)
- **Дизайнеру в Figma** — придётся искать в community plugin (не такой удобный как Lucide/Phosphor plugins)

### 4.4 Когда брать

- Tailwind CSS первый и главный
- Marketing-сайт + админка стандартного UI
- Не нужны экзотические иконки

```bash
npm i @heroicons/react
```

```tsx
import { HeartIcon } from '@heroicons/react/24/outline';
import { HeartIcon as HeartSolid } from '@heroicons/react/24/solid';
import { HeartIcon as HeartMini } from '@heroicons/react/20/solid';
import { HeartIcon as HeartMicro } from '@heroicons/react/16/solid';

<HeartIcon className="h-6 w-6" />
<HeartMicro className="h-4 w-4" />
```

---

## 5. Iconify — мета-фреймворк (200K+ icons)

### 5.1 Факты

- **Origin:** проект Vjacheslav Trushkin
- **Count:** 200,000+ icons из 150+ sets (включая все upper-mentioned + Material, Bootstrap, Octicons, Tabler, Carbon, Ant, Fluent UI, Noto Emoji, Twemoji, etc)
- **License:** MIT (framework); каждый icon set имеет свою лицензию (читай отдельно)
- **API:** unified — `<Icon icon="lucide:heart" />`, `<Icon icon="ph:heart-duotone" />`, `<Icon icon="material-symbols:favorite" />`
- **Bundle:** +11.53 KB for 50, +26.13 KB for 200 (на http API подгрузке) или server-bundled тяжелее

### 5.2 Архитектура

Два режима работы:

**A. Online API (default):**
- Component делает fetch к Iconify CDN на render
- Кэшируется в localStorage
- Pro: zero build setup, любая библиотека сразу
- Con: requires network on first render, privacy concerns

**B. Bundle-time generation:**
- На build плагин экстрагирует только используемые icons
- Embedded в bundle
- Pro: offline-ready, static
- Con: build setup нужен, чуть тяжелее

### 5.3 Сильные стороны

- **Единый API над всем** — pivot между libs без рефакторинга
- **200K+ icons** — практически любой домен покрыт
- **Figma plugin** — в Figma тот же доступ к 200K (`Iconify` plugin community, free)
- **Frameworks-agnostic** — React, Vue, Svelte, Solid, web component, vanilla

### 5.4 Слабые стороны

- **Online mode** — fetch иконок может быть проблемой на closed networks
- **Lazy-rendering** — иконка моргает при первой загрузке
- **150+ libs = 150+ лицензий** — следи за commercial-use restrictions per set

### 5.5 Когда брать

- Multi-brand / multi-product компания, разные стили в разных продуктах
- Дизайнер любит экспериментировать со стилями
- Backend-инструмент, где icon design не критичен

```bash
npm i @iconify/react
```

```tsx
import { Icon } from '@iconify/react';

<Icon icon="lucide:heart" width={24} />
<Icon icon="ph:heart-duotone" width={24} />
<Icon icon="material-symbols:favorite-outline" width={24} />
<Icon icon="logos:react" width={32} />  // brand logos!
```

---

## 6. Material Symbols — Google variable-font

### 6.1 Факты

- **Origin:** Google, эволюция Material Icons (legacy)
- **Count:** 3.3K+ symbols (постоянно растёт)
- **Технология:** **single variable font** с 4 axes
- **Variable axes:**
  - **Fill** (0–1) — outlined → filled плавно
  - **Weight** (100–700) — thin → bold
  - **Grade** (-50 → 200) — fine-tune emphasis
  - **Optical Size** (20–48) — auto-tuned для размера
- **Styles:** Outlined, Rounded, Sharp (3 base шрифта)
- **License:** Apache 2.0

### 6.2 Сильные стороны

- **Variable font** — анимация fill/weight через CSS transitions, ОДИН ttf-файл
- **Google ecosystem** — Material Design Web, Android Compose нативная поддержка
- **3 stylistic family** — outlined / rounded / sharp под бренд
- **Optical sizing** — иконка на 20px не выглядит как уменьшенная 48px

### 6.3 Слабые стороны

- **Variable font weight** — ttf ~500KB+, нужно subset для прода
- **Material Design vibe** — выглядит «Google-like», может конфликтовать с брендом
- **Web setup сложнее** — нужно загрузить шрифт + использовать спец markup

### 6.4 Когда брать

- Android native app (Compose)
- Web app в Material Design стиле
- Нужна анимация icon weight/fill через CSS transitions

```html
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined" rel="stylesheet">
<span class="material-symbols-outlined">favorite</span>
```

---

## 7. SF Symbols 7 — Apple-only

### 7.1 Факты

- **Origin:** Apple, integrated с San Francisco font
- **Count:** 6900+ symbols
- **Variants:** 9 weights × 3 scales (small, medium, large) = 27 visual permutations
- **License:** Apple SDK License — **только для Apple platform apps** (iOS, iPadOS, macOS, watchOS, visionOS, tvOS)
- **Запрещено:** использовать в web, Android, Windows apps

### 7.2 SF Symbols 7 (apr 2026, новинка)

- **Draw animations** — Draw On / Draw Off как handwriting
- **Variable rendering** — плавные изменения цвета/толщины
- **Enhanced Magic Replace** — анимированная замена одного символа другим
- **Gradients** — встроенные градиенты на icon
- **Hundreds of new symbols** — domain-specific (health, transit, AI)

### 7.3 Сильные стороны (для Apple ecosystem)

- **Native integration** с SwiftUI / UIKit
- **Auto-aligns с San Francisco** — выглядит частью текста
- **Системные семантические** — `heart.fill` будет адаптироваться под Dynamic Type, Dark Mode, accessibility settings
- **Лучшая иконография на iOS** объективно

### 7.4 Слабые стороны

- **Only Apple** — нельзя использовать в web/Android даже legally
- **License restriction** — даже скачанный SVG нельзя в кросс-платформенный app
- **Dependency на macOS** — приложение SF Symbols 7 для просмотра только на Mac

### 7.5 Когда брать

- iOS-only / macOS-only app
- visionOS app (там SF Symbols единственный right choice)
- Цель — нативный Apple-look

```swift
Image(systemName: "heart.fill")
    .symbolRenderingMode(.multicolor)
    .symbolEffect(.bounce)
```

---

## 8. Сравнительная матрица

| Критерий | Lucide | Phosphor | Heroicons | Iconify | Material Symbols | SF Symbols |
|----------|--------|----------|-----------|---------|------------------|------------|
| **Icons count** | 1700+ | 1248+ | ~300×4 | 200,000+ | 3.3K+ | 6900+ |
| **Weights/styles** | 1 (outline) | 6 | 2 (outline+solid) | varies | 4 axes (variable) | 9×3 = 27 |
| **Duotone support** | — | ✓ | — | через sets | — | ~ multicolor |
| **License** | ISC | MIT | MIT | MIT (per set varies) | Apache 2.0 | Apple SDK |
| **Web** | ✓ | ✓ | ✓ | ✓ | ✓ | — |
| **iOS native** | через bundle | через bundle | через bundle | — | — | ✓ |
| **Android native** | через bundle | через bundle | через bundle | — | ✓ Compose | — |
| **Figma plugin** | ✓ | ✓ | community | ✓ (200K) | ✓ Google | ~ ограничен |
| **Bundle (50 icons)** | 5.16 KB | 33.91 KB | 3.49 KB | 11.53 KB | font (~500KB raw) | n/a (system) |
| **Tree-shakeable** | ✓ | ✓ | ✓ | ✓ (bundle mode) | font subset | n/a |
| **Animation built-in** | — | — | — | — | через variable axes | ✓ Draw, Bounce |
| **Brand logos** | — | — | — | ✓ (logos: namespace) | — | — |

---

## 9. Decision tree: какую брать

```
START
  │
  ├─ iOS-only / macOS-only / visionOS app?
  │   └─ YES → SF Symbols 7
  │
  ├─ Android-native (Compose) или Material Design web?
  │   └─ YES → Material Symbols
  │
  ├─ Web/cross-platform app?
  │   ├─ Multi-brand, разные стили на разных продуктах?
  │   │   └─ YES → Iconify (gateway ко всему)
  │   ├─ Tailwind-first, ~300 icons хватит?
  │   │   └─ YES → Heroicons
  │   ├─ Нужен duotone / богатые weights, бренд = живое?
  │   │   └─ YES → Phosphor
  │   └─ Default web product, React/Vue/Svelte?
  │       └─ → Lucide (90% случаев правильный выбор)
END
```

---

## 10. Integration в design + code workflow

### 10.1 Figma side

- **Lucide** — `Lucide` plugin (community, free)
- **Phosphor** — `Phosphor Icons` plugin (free)
- **Heroicons** — `Heroicons` (community plugin)
- **Iconify** — `Iconify` plugin (200K icons single search) — **самый удобный для дизайнера**
- **Material Symbols** — `Material Symbols` (Google official)
- **SF Symbols** — нет официального Figma plugin (нарушение TOS); скачивай через macOS app

### 10.2 Code Connect mapping

```ts
// button.figma.ts (Code Connect)
import { figma } from '@figma/code-connect';
import { Button } from './Button';

figma.connect(Button, 'figma-url', {
  props: {
    icon: figma.instance('icon'),  // Figma icon → React icon
  },
  example: ({ icon }) => <Button icon={icon}>Click</Button>,
});
```

В Figma component используешь Lucide-named компоненты (`heart`, `user`), в коде Code Connect мапит на `<Heart />`, `<User />` из Lucide.

### 10.3 Storybook stories для иконок

```tsx
export default { component: IconGallery };
export const All = () => (
  <Grid>
    {Object.keys(icons).map((name) => (
      <IconCard key={name} name={name} icon={icons[name]} />
    ))}
  </Grid>
);
```

Дизайнер открывает Storybook → видит все 200 иконок, ищет, копирует import. Без Slack-вопросов.

---

## 11. Red flags

1. **Mix библиотек без системы** — Lucide для одних экранов, Heroicons для других. Стиль ломается. Один проект = одна primary библиотека (Iconify исключение).
2. **Импорт всей библиотеки** — `import * as Icons from 'lucide-react'` тянет 1700 иконок. Bundle inflated. **Tree-shake**: импорт только нужного.
3. **Использовать SF Symbols в web** — это TOS violation. Apple может убрать app из App Store если backend компании.
4. **Material Symbols в брендовом не-Material-app** — выглядит чужеродно. Либо commit на Material стилистику, либо не используй.
5. **Phosphor с Lucide одновременно** — visual hierarchy ломается, мозг не знает «это часть IU или decoration». Пик в одну.
6. **Скачивать SVG руками** — теряешь updates, нет tree-shake, нет TypeScript autocomplete. Используй npm package.
7. **Игнорировать optical sizing** — Heroicons mini на 24px = размытое; 24-outline на 16px = слишком детальное. Используй правильную variant.
8. **Inline SVG для всех иконок** — сильно раздувает HTML; используй sprite/component.

---

## Further reading

- [Lucide official site](https://lucide.dev/) — gallery, install, docs
- [Lucide GitHub](https://github.com/lucide-icons/lucide) — source, ISC license
- [Phosphor Icons](https://phosphoricons.com/) — interactive playground всех 6 weights
- [Heroicons](https://heroicons.com/) — Tailwind icons hub, выбирай size variant
- [Iconify documentation](https://iconify.design/docs/) — 200K icons unified framework
- [Iconify search](https://icon-sets.iconify.design/) — браузер по 150+ libs
- [Material Symbols guide](https://developers.google.com/fonts/docs/material_symbols) — variable font axes explained
- [SF Symbols (Apple)](https://developer.apple.com/sf-symbols/) — download macOS app
- [Choosing the right icon set — Obra Studio](https://www.obra.studio/blog/2025/06/29/choosing-the-right-icon-set-for-your-project/) — практический анализ
- [React Icon Libraries Bundle Benchmark](https://medium.com/codetodeploy/the-hidden-bundle-cost-of-react-icons-why-lucide-wins-in-2026-1ddb74c1a86c) — конкретные числа KB

## Cross-references

- `../04_ui_design/iconography_imagery.md` — теория иконографии (sizing, alignment, semantic)
- `../05_design_systems/component_architecture.md` — где icons живут в DS-архитектуре
- `../07_design_tools/figma_mastery.md` — Iconify plugin и работа с иконками в Figma
- `../07_design_tools/handoff_devmode_storybook.md` — Storybook icon gallery для design+dev sync

## Changelog

- 2026-05-03 — создан
