# 03 — Layout, гриды, spacing: 8px grid, breakpoints, bento, container queries

## TL;DR

8px grid — базовая единица spacing и размеров (4px разрешён для мелких элементов: icon padding, chip, inline). 12-колоночный адаптивный grid для landing/app shell, CSS Grid для двумерных layouts, Flexbox для одномерных. Mobile-first: проектируй с 360–390px, расширяй до 1440+. Breakpoints: 360 / 768 / 1024 / 1440 (+ 1920 для wide). 2024+ обязательно знать **container queries** и **subgrid**. Spacing scale токенизируется: 4, 8, 12, 16, 24, 32, 48, 64, 96. В Figma всё реализуется через **Auto Layout** + Variables — это и есть ваш layout-primitive, аналог flex/grid в коде.

---

## 1. Зачем система отступов — теория

Layout без системы — набор «на глаз» расставленных элементов, где каждый отступ уникален. Дизайнер-новичок ставит 13, 15, 17 — senior ставит 12, 16, 24. Дело не в перфекционизме: **единая шкала spacing** даёт три эффекта:

1. **Визуальный ритм** — глаз улавливает повторяющиеся интервалы и воспринимает интерфейс как «собранный», даже не осознавая почему.
2. **Скорость принятия решений** — дизайнер не выбирает между 14 и 16, выбирает из 8 токенов. Меньше choice overload.
3. **Код-паритет** — frontend получает не 47 разных значений, а 8 токенов. Grep по `--space-` показывает использование, не по магическим числам.

Backend-аналогия: spacing scale ≈ log-levels. Ты не пишешь 47 кастомных severity — используешь `DEBUG/INFO/WARN/ERROR`, и это достаточно выразительно.

**Два уровня системы:**
- **Grid** — структура (колонки, gutters, margins) для размещения крупных блоков.
- **Spacing scale** — внутренние интервалы элементов (padding кнопки, gap карточек, margin между секциями).

Оба подчиняются одной базовой единице — 8px (иногда 4).

---

## 2. Почему 8px (и когда 4px)

**4px** — минимальный квант, который можно разглядеть на ретине без «грязи». **8px** — удобная кратность, которая делится на 2 (4) и 4 (2), всегда кратна 16 (base font size).

Все основные платформы используют 8px как базу:
- **Material 3** — 8dp grid, 4dp для density-sensitive компонентов.
- **Apple HIG** — 8pt grid (с 4pt для inline).
- **Tailwind** — `spacing-2 = 8px`, scale в кратных 4.
- **Fluent 2** — 4px base, кратные 8.

### Когда 4px допустим

| Контекст | Почему 4px |
|----------|-----------|
| Icon inner padding | 16px icon в 24px слоте = 4px padding |
| Chip/tag inner | 4px vertical для компактности |
| Input inline icon gap | 4–6px между иконкой и текстом |
| Dense data-tables | 4/8 cell padding вместо 8/12 |
| Badge padding | 2/4 для numeric indicator |

**Правило:** 4px — только для compact UI и inline-элементов. Макро-layout (секции, карточки, модалки) — всегда 8px и больше.

### Что НЕ делает 8px grid

- Не принуждает всё делать кратным 8. Text baseline, line-height, иконочные bbox могут быть 20/18/24 — важно чтобы **внешние отступы** элементов ложились на сетку.
- Не заменяет визуальный балланс. Пустое пространство вокруг h1 может быть 32, потому что «так правильно», а не «8 × 4».

---

## 3. Spacing scale (токенизированная)

Каноническая шкала для продуктового UI:

```
2xs   2    (hairline, rarely)
xs    4    (inline, icon padding)
sm    8    (compact components)
md    12   (inside-row, dense)
base  16   (default gap, padding)
lg    24   (card padding, section inner)
xl    32   (section gap)
2xl   48   (major section divider)
3xl   64   (hero breathing room)
4xl   96   (landing hero, large spacer)
5xl   128  (hero sections, full breakouts)
```

Tailwind использует похожую шкалу в кратных 4: `0.5(2), 1(4), 2(8), 3(12), 4(16), 5(20), 6(24), 8(32), 10(40), 12(48), 16(64), 20(80), 24(96), 32(128)`.

**Почему не степень двойки (8, 16, 32, 64)?** Потому что между 16 и 32 нужен шаг (24), иначе выбор становится слишком грубым для card-уровня.

**Как использовать:**
- **Padding компонентов** — sm/md/base/lg (обычно 2–3 варианта: small / default / large).
- **Gap между элементами** — xs для inline, sm/md для stack inside, base/lg между карточками.
- **Margin между секциями** — xl/2xl/3xl.
- **Hero spacing** — 3xl/4xl/5xl.

Документируется как токены: см. [`../05_design_systems/02_design_tokens.md`](../05_design_systems/02_design_tokens.md).

### ASCII-схема применения

```
┌─────────────────── Section ───────────────────┐
│  ← 3xl (64) между section и section           │
│                                               │
│  ┌───────────── Card ──────────────┐          │
│  │  ← lg (24) padding карточки     │          │
│  │                                 │          │
│  │  Title                          │          │
│  │  ← base (16) gap Title→Body     │          │
│  │  Body text...                   │          │
│  │                                 │          │
│  │  ← md (12) gap до actions       │          │
│  │  [Btn]  [Btn]                   │          │
│  │  ← sm (8) gap между кнопками    │          │
│  └─────────────────────────────────┘          │
│  ← xl (32) gap между карточками               │
│  ┌─────────────────────────────────┐          │
└───────────────────────────────────────────────┘
```

---

## 4. Baseline grid: нужен ли в web/mobile

**Baseline grid** — сетка горизонтальных линий через каждые N px (обычно 4 или 8), на которую ложатся baselines текста. Унаследовано из печатного дизайна.

**Реальность в web:**
- Чистый baseline grid соблюдать **невозможно** — line-height, padding, margin, border ломают ритм.
- Figma имеет Layout Grid → Horizontal, но держать его 100% — боль.
- **Компромисс:** 4px-шаг spacing + line-height близкий к baseline (`1.5` для body 16 = 24 = 3 × 8).

Для **editorial long-form** (блог, документация) — baseline grid имеет смысл, типограф может настроить `margin-trim` и `line-height-step` (CSS Draft). Для **product UI** — забудь, следуй spacing-scale.

Apple HIG и Material 3 оба отказались от строгого baseline grid — их компоненты используют spatial-tokens.

---

## 5. Колоночные гриды: 12-col и его варианты

**12-колоночный grid** — стандарт с Bootstrap 2011, потому что 12 делится на 1/2/3/4/6 — универсальная раскладка.

```
╔══╤══╤══╤══╤══╤══╤══╤══╤══╤══╤══╤══╗
║ 1│ 2│ 3│ 4│ 5│ 6│ 7│ 8│ 9│10│11│12║
╚══╧══╧══╧══╧══╧══╧══╧══╧══╧══╧══╧══╝
 ◄────────── max-width ──────────►
```

**Параметры grid:**

| Параметр | Desktop | Tablet | Mobile |
|----------|---------|--------|--------|
| Columns | 12 | 8 | 4 |
| Gutter | 24–32 | 16–24 | 16 |
| Margin (outer) | auto + max-width | 32–48 | 16–20 |
| Max-width | 1200–1440 | — | — |

**Типичные application layouts (combinations):**

```
Dashboard:   [Sidebar 2] [Content 10]
             [Sidebar 2] [Content 7] [Panel 3]

Landing:     [Hero 12]
             [Feature 4] [Feature 4] [Feature 4]
             [CTA 6 offset 3]

Blog:        [Content 8 offset 2]
             [Content 6 offset 1] [TOC 4]

Settings:    [Nav 3] [Content 6] [Preview 3]
```

**В Figma:** Layout Grid на frame, колонки 12, gutter 24, margin Auto (stretch + 80). Используется как guide, компоненты внутри — Auto Layout.

### Когда НЕ 12-колонок

- **Narrow focused UI** (auth, onboarding wizard) — single column, max-width 420–560.
- **Editorial / blog** — асимметричная сетка (контент + sidebar, measure 65ch).
- **Data-dense dashboards** — свой grid под widgets, часто 24-col для fine-tune.
- **iOS/Android native** — не grid, а safe-area + margins.

---

## 6. Breakpoints: 360 / 768 / 1024 / 1440

Breakpoints — точки, где layout меняется структурно (не masштабируется, а перестраивается).

**Canonical breakpoints 2025:**

| Имя | min-width | Цель | Доля трафика (web 2025) |
|-----|-----------|------|-------------------------|
| `xs` | 0 | small mobile (iPhone SE) | 3% |
| `sm` | 360 (или 390) | standard mobile | 55% |
| `md` | 768 | tablet portrait, small laptop | 5% |
| `lg` | 1024 | tablet landscape, laptop | 15% |
| `xl` | 1280 | desktop | 15% |
| `2xl` | 1440 | wide desktop | 5% |
| `3xl` | 1920 | ultra-wide | 2% |

**Mobile-first подход:**

```css
/* base — mobile */
.card { padding: 16px; }

@media (min-width: 768px) { .card { padding: 24px; } }
@media (min-width: 1024px) { .card { padding: 32px; } }
```

Не `max-width` нисходя от desktop, а `min-width` возрастая от mobile. Это проще поддерживать, и 55%+ траффика — mobile.

**В Figma:** стандартные frame-sizes — iPhone 15 (393), iPad (768/1024), Desktop 1440, Wide 1920. Можно завести **Variables по breakpoint** (Figma Variables 2024+ поддерживают mode switching).

**Не привязывайся к конкретным устройствам.** «iPhone 14 Pro = 393» — false security. Устройства меняются. Завязывайся на content-driven breakpoints: где layout начинает ломаться (текст становится слишком широким, карточки упираются) — там breakpoint.

---

## 7. Container queries (2024+ обязательно)

До 2023 layout реагировал на **viewport**. С февраля 2023 (Chrome/Safari/Firefox) доступны **container queries** — компонент реагирует на **размер контейнера**.

```css
.card-wrapper { container-type: inline-size; }

.card { display: flex; flex-direction: column; }

@container (min-width: 480px) {
  .card { flex-direction: row; }
}
```

**Почему это меняет подход:**
- Компонент становится по-настоящему переиспользуемым. Карточка в sidebar (320px) и в main (800px) — **один компонент**, разные внутренние раскладки.
- Breakpoints уходят с уровня страницы на уровень компонента.
- Медиа-queries остаются для **глобальных** изменений (темы, reduced-motion, print).

**В Figma:** полноценных container queries нет, но Auto Layout `wrap` (2024) + variables + responsive constraints — частичная эмуляция. В 2025 появились **Variable-based breakpoints**, где компонент имеет «modes» — size:compact / size:regular / size:wide.

**Когда использовать:**
- Карточки, которые появляются в разных местах.
- Sidebars, которые могут быть разной ширины.
- Embedded widgets (калькулятор, карта) — встают в контексте.

См. подробнее: [web.dev/articles/cq-stable](https://web.dev/articles/cq-stable).

---

## 8. CSS Grid vs Flexbox — когда что

Дизайнер должен понимать, потому что влияет на handoff.

| Grid | Flexbox |
|------|---------|
| **Двумерный** (строки × колонки одновременно) | **Одномерный** (строка ИЛИ колонка) |
| Layout определяется контейнером | Layout определяется содержимым |
| Фиксированная структура | Гибкий flow |
| Dashboard, форма, галерея | Navigation, toolbar, card footer |
| `grid-template-columns`, `grid-area` | `justify-content`, `align-items`, `gap` |
| Subgrid (2023+) — выравнивание детей по parent-grid | `flex-wrap` для оборачивания |

**Правило выбора:**
- Нужно выравнивание по обеим осям одновременно → Grid.
- Нужен поток элементов по одной оси с оборачиванием → Flexbox.
- Карточка со списком тегов → Flexbox (`flex-wrap`).
- Dashboard с фиксированными регионами → Grid.
- Toolbar → Flexbox.
- Admin page shell (header / sidebar / content / footer) → Grid.

**Subgrid** (Chrome 117+, Firefox, Safari 16+) — дети получают grid родителя. Актуально для карточек-сеток, где все «Title», «Body», «Actions» должны выравниваться между карточками.

**В Figma Auto Layout** = одномерный flex. Для двумерных layouts используются либо **Grid Auto Layout** (wrap + fixed width), либо два вложенных Auto Layout (row of columns). Настоящий CSS Grid в Figma появится к лету 2026 (анонсировано на Config).

---

## 9. Flexbox gap vs margin

Historical: до `gap` в Flex (Safari 14.1, 2021) использовали margin + negative wrapper. Сейчас:

```css
.stack { display: flex; gap: 16px; }
```

- `gap` — единый способ отступов между элементами.
- `margin` — только для крайних случаев (align-self, стартовый pad от родителя).
- Никогда `margin: 0 8px` — ломает wrap.

В Figma Auto Layout `Gap between items` — это и есть `gap`. `Padding` — padding контейнера. Не путайте.

---

## 10. Bento grids — тренд 2023–2026

**Bento grid** — асимметричная сетка карточек разного размера, сгруппированных в единый квадратный блок. Вдохновлено японскими обед-коробками bento.

Massive adoption после Apple iPad Pro page (2023), vercel.com, linear.app, framer.com, claude.ai features.

```
┌────────────┬──────┐
│            │      │
│   Hero     │ Sm   │
│   (2x2)    │ (1x1)│
│            ├──────┤
│            │ Sm   │
├──────┬─────┴──────┤
│      │            │
│ Sm   │  Wide      │
│(1x1) │  (2x1)     │
└──────┴────────────┘
```

**Зачем:**
- Визуальная иерархия через размер (важное — большое).
- Много контента в ограниченном пространстве.
- Branded feeling, не «скучный 3-col grid».

**Когда уместно:**
- Feature sections (продуктовая страница).
- Brand storytelling (о компании, ценности).
- Portfolio, case-studies landing.

**Когда НЕ уместно:**
- Dashboards (нужна предсказуемая grid).
- Navigation, settings (функциональные области).
- Mobile — bento плохо работает на узком экране, обычно схлопывается в стек.

**Implementation:** CSS Grid с `grid-template-areas` + explicit row/column span. В Figma — Auto Layout не умеет напрямую, делается через фиксированные размеры внутри выровненной сетки.

---

## 11. White space — воздух как структурный элемент

**White space (negative space)** — пустое место между элементами. Не украшение — структурный инструмент.

**Два типа:**
- **Macro white space** — между крупными блоками (sections, hero→content). Создаёт ощущение премиум, воздуха.
- **Micro white space** — между элементами внутри компонента (icon→label, title→body). Влияет на читаемость и group perception (Gestalt proximity).

**White space ratio** — эмпирическое правило:

| Тип интерфейса | White space / Content | Ощущение |
|----------------|----------------------|---------|
| Data dashboard | 20–30% | Information dense |
| B2B SaaS product | 30–40% | Professional, clean |
| B2C app | 40–50% | Friendly, spacious |
| Luxury brand / landing | 50–70% | Premium, editorial |
| Portfolio / agency | 60–80% | Artistic, breathable |

**Как считать:** не математически, а визуально — оцени зоны «чернил» и «воздуха». Полезно squint (прищуриться) — см. [`04_visual_hierarchy.md`](04_visual_hierarchy.md).

**Частая ошибка:** заполнять пустоту украшательством (gradient, pattern). White space — это смысл, не bug.

---

## 12. Mobile-first: проектирование снизу вверх

**Почему mobile-first:**
1. Constraint → фокус. На 360px нет места для «добавим ещё компонент».
2. 55%+ трафика — mobile.
3. Перевести mobile → desktop легче, чем desktop → mobile (вырезать, переставлять, прятать).

**Практика:**
1. В Figma первый frame — 390x844 (iPhone 15).
2. Только критичный контент: 1 hero, 1 CTA, 1 список.
3. Расширяешь до 768 — добавляешь sidebar / второй столбец.
4. До 1440 — финальная ширина, возможно добавить peripheral info.

**Не делай:** обратный путь. Дизайн 1440 и потом «как это будет на mobile» — всегда получается сжатый desktop.

**Safe zones mobile:**

```
┌───────────────────────────────┐  ← Status bar (iOS: ~47pt)
│ 🔋 9:41                       │
├───────────────────────────────┤
│          Header               │  ← Safe top + header height
│                               │
│                               │
│       Content area            │
│                               │
│                               │
├───────────────────────────────┤
│      Bottom bar / tabs        │  ← ~50pt + safe-area-inset
│ ▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬ │  ← Home indicator (iOS: 34pt)
└───────────────────────────────┘
```

**CSS `env(safe-area-inset-*)`:**

```css
.tab-bar {
  padding-bottom: calc(16px + env(safe-area-inset-bottom));
}
```

Учитывает home-indicator iOS, notch, Android gesture area. Дизайнер должен зафиксировать safe-area в Figma (обычно рисуют полоски на frame).

---

## 13. Tap targets — минимальные размеры touch

**WCAG 2.5.5 Target Size (AAA):** 44×44 CSS-px минимум. **WCAG 2.5.8 (AA, 2.2+):** 24×24.

**Практические значения:**

| Платформа | Min tap target | Комментарий |
|-----------|----------------|-------------|
| iOS HIG | 44×44pt | Apple строгий стандарт |
| Material 3 | 48×48dp | Android минимум |
| WCAG 2.2 AA | 24×24 CSS-px | web минимум |
| MIT touch study | 11mm physical | ~42px на mobile |

**Если визуально кнопка 32px (icon button), компенсируй invisible padding** — `padding: 8px` вокруг, чтобы touch target был 48.

**Spacing между targets:** минимум 8px между tappable, иначе fat-finger ошибки.

---

## 14. Figma Auto Layout — как реализация

Auto Layout в Figma = flex-box в Figma. Без него современный дизайн сделать невозможно.

**Базовые параметры:**

| Figma | CSS |
|-------|-----|
| Direction | `flex-direction` |
| Spacing between items | `gap` |
| Padding | `padding` |
| Alignment | `justify-content` + `align-items` |
| Fill / Hug / Fixed | `flex: 1` / `width: auto` / fixed |
| Wrap (2024) | `flex-wrap: wrap` |
| Absolute position inside AL | `position: absolute` |
| Min/max width (2024) | `min-width`, `max-width` |

**Практика:**
- **Fill container** для responsive (child растянется).
- **Hug contents** для компонентов, которые должны подгоняться под контент (кнопка).
- **Fixed** для строгих размеров (avatar, icon, sidebar).

**Nested Auto Layout:**

```
Card (AL vertical, gap 16, padding 24)
├── Header (AL horizontal, gap 12, fill)
│   ├── Avatar (fixed 40)
│   └── Name+Role (AL vertical, gap 4, fill)
├── Body (fill, hug)
└── Footer (AL horizontal, gap 8, space-between)
    ├── Tags (AL horizontal, gap 4)
    └── Actions (AL horizontal, gap 8)
```

Эта структура 1-в-1 переносится во frontend-код как flex-дерево.

---

## 15. Safe-area и notch на вебе

Даже для мобильного веба (PWA, Twitter-like apps в Safari) нужно учитывать notch:

```html
<meta name="viewport" content="viewport-fit=cover, initial-scale=1" />
```

```css
body {
  padding: env(safe-area-inset-top) env(safe-area-inset-right)
           env(safe-area-inset-bottom) env(safe-area-inset-left);
}
```

Без этого контент уходит под notch / home-indicator. Дизайнер рисует макет с явной safe-area зоной (в Figma Device → iPhone 15 Pro уже показывает notch).

---

## 16. Landing sections — spacing patterns

Для marketing-страниц работают другие правила — нужно больше воздуха.

```
Hero          → 120–160 top, 80–120 bottom
Section gap   → 96–128
Section inner → 64–80 (title → content)
Card gap      → 24–32
Card inner    → 32–40 padding
CTA footer    → 96–128 top margin
```

Mobile: уменьши на 40–50% (hero 64 top, section gap 48).

**Typical landing stack:**

```
┌──────────── Hero ────────────┐  height auto, padding 120/24
│ Eyebrow (overline)           │
│ Headline XXL                 │
│ Subtitle LG                  │
│ [CTA primary] [CTA secondary]│
│ Image / illustration         │
└──────────────────────────────┘
    ↓ 128 gap
┌─────── Features section ─────┐
│ (h2 + subtitle)              │
│ [card] [card] [card]         │
└──────────────────────────────┘
    ↓ 128 gap
┌─────── Social proof ─────────┐
└──────────────────────────────┘
    ↓ 96 gap
┌─────── FAQ / CTA ────────────┐
└──────────────────────────────┘
```

---

## 17. Product UI — density levels

Product UI (SaaS app, admin) требует компромисса: компактно, но читаемо.

| Density | Row height | Cell padding | Font | Use case |
|---------|-----------|--------------|------|----------|
| Comfortable | 56 | 16 | 16 | B2C, mobile, onboarding |
| Default | 48 | 12 | 14 | Стандартный product UI |
| Compact | 40 | 8 | 14 | Data-tables, list views |
| Dense | 32 | 6 | 13 | Power-user tools, sales ops |

**Density как feature** (Linear, Notion, Airtable) — переключатель в settings. Обычно 3 варианта. Реализуется через CSS-переменные spacing, multipled by density-factor.

---

## 18. Tools

**Figma:**
- Auto Layout (встроен) — основной механизм layout.
- Layout Grid (встроен) — visual guide для 12-col grid.
- Variables → Modes — breakpoint / density switching.
- Plugin `Anima` / `html.to.design` — grid inspection of real sites.
- Plugin `Design Tokens` / `Tokens Studio` — spacing-scale management.

**Web inspection:**
- Chrome DevTools → Layers / Grid overlay (Grid badge).
- Firefox DevTools — самый лучший Grid/Flexbox inspector.
- Polypane — multi-breakpoint browser для дизайнеров.

**Online:**
- [Grid.Layoutit](https://grid.layoutit.com) — визуальный CSS Grid builder.
- [Flexbox Froggy](https://flexboxfroggy.com) — игра для освоения flex.
- [CSS Grid Garden](https://cssgridgarden.com) — аналогично для grid.
- [Modern CSS Layout](https://smashingmagazine.com/2024/02/modern-css-layout-generated-content/) — подборки.

**Inspiration (реальные layouts):**
- [Mobbin](https://mobbin.com) — screens с указанием breakpoints.
- [Land-book](https://land-book.com) — landing-подборки, bento-секции.
- [Page Flows](https://pageflows.com) — длинные скрины с layouts.

---

## 19. Red flags / частые ошибки

1. **Отступы 11, 13, 15, 17** — нет системы, каждый экран кастом. Привяжи к шкале.
2. **Центрирование вручную вместо Auto Layout** — Figma показывает 0.5px drift при resize.
3. **Grid 960px на 2025** — legacy. Смотри 1200–1440.
4. **Margin между sections 80/90/100 рандомно** — унифицируй до 96/128.
5. **«Адаптивный» макет только в 375 и 1440** — забыл 768/1024, самые важные для кейсов использования.
6. **Tap target < 40px** — mobile-пользователь промахивается.
7. **White space забит gradient-декором** — убей декор, оставь воздух.
8. **Carousel на desktop без keyboard/pagination** — a11y fail + сложная навигация.
9. **Bento grid на mobile остался bento** — схлопни в 1-col stack.
10. **Не учёл safe-area в iOS PWA** — кнопки под home-indicator.
11. **Sidebar fixed 280px на 1024 экране** — 27% ширины отъел, контенту тесно.
12. **Footer sticky 120px высотой** — ест vertical space на mobile.
13. **Grid 12 cols на карточках 340+px** — только 2 влезает, лучше явная 2-col.
14. **Auto Layout Wrap не настроен** — при resize элементы уходят за границу.
15. **Dashboard без min-width контейнера** — на 1024 всё кривое.
16. **Используешь Flexbox там, где нужен Grid** — 4 колонки через flex-basis вместо grid-template-columns.
17. **Breakpoints привязаны к iPhone 14 / iPad Air 2** — завтра выйдет новое устройство.
18. **Spacing токены называются `space-1 / space-2 / ...`** — не семантично. Лучше `xs/sm/md/lg/xl`.
19. **Container queries не используются для карточек** — нужно два разных компонента.
20. **Hero section height 100vh без учёта mobile URL bar** — контент обрезан.

---

## 20. Practical workflow для новой страницы

1. **Mobile первым** — frame 390×844, определи must-have content.
2. **Выбери grid** — 4-col mobile / 8-col tablet / 12-col desktop.
3. **Установи Layout Grid** в frame как guide.
4. **Заведи Spacing Variables** — `space/xs` … `space/4xl`.
5. **Hero + 3 ключевых секции** — black/white wireframe сначала.
6. **Проверь white-space ratio** — squint-test: достаточно ли воздуха.
7. **Tap targets ≥ 44** — проверь все interactive.
8. **Расширь до tablet (768)** — переработка, не масштабирование.
9. **Desktop (1440)** — добавь peripheral (sidebar, TOC).
10. **Edge cases** — 320 (old mobile), 1920+ (wide) — работает ли.
11. **A11y прохождение** — focus order логичен, Shift+Tab не прыгает.
12. **Spacing token inventory** — все значения из шкалы, ничего за рамками.

---

## 21. Cheat sheet: layout-решения

| Задача | Решение |
|--------|---------|
| Карточки в сетке 3-across, wrap на мобайл | CSS Grid `repeat(auto-fit, minmax(280, 1fr))` |
| Header: logo слева, nav справа | Flexbox `justify-content: space-between` |
| Sticky sidebar + content | Grid `grid-template-columns: 280px 1fr` |
| Вертикальный stack с одинаковым gap | Flex column + `gap: 16` |
| Asymmetric bento | Grid + `grid-template-areas` |
| Center card на пустой странице | Grid `place-items: center` + min-height 100vh |
| Карточка адаптирует layout по своей ширине | Container queries |
| Full-bleed блок внутри max-width | `margin-inline: calc(50% - 50vw)` |
| Image 16:9, maintain ratio | `aspect-ratio: 16/9` |
| Form — labels слева, inputs справа, adaptive | Grid `minmax(120px, 200px) 1fr` |

---

## 22. Further reading

- [Material 3 — Layout](https://m3.material.io/foundations/layout/understanding-layout/overview) — Google layout basics + spacing tokens.
- [Apple HIG — Layout](https://developer.apple.com/design/human-interface-guidelines/layout) — safe-area, margins, grids.
- [Smashing Magazine — CSS Container Queries](https://www.smashingmagazine.com/2021/05/complete-guide-css-container-queries/) — полный разбор, перевод на русский тоже.
- [Web.dev — Learn CSS Layout](https://web.dev/learn/css/layout) — official от Google, современные практики.
- [Ahmad Shadeed — Responsive Design blog](https://ishadeed.com) — лучшие статьи по адаптивным layouts.
- [Refactoring UI (Adam Wathan, Steve Schoger)](https://refactoringui.com) — книга, spacing/layout практические советы.
- [Grid by Example (Rachel Andrew)](https://gridbyexample.com) — CSS Grid от одного из редакторов спецификации.
- [Every Layout (Heydon Pickering)](https://every-layout.dev) — layout primitives (Stack, Cluster, Cover), отличная ментальная модель.

---

## Cross-references

- [`01_typography.md`](01_typography.md) — vertical rhythm, line-height и связь с baseline.
- [`02_color_theory.md`](02_color_theory.md) — как цвет влияет на читаемость layout.
- [`04_visual_hierarchy.md`](04_visual_hierarchy.md) — layout как инструмент иерархии.
- [`06_design_principles.md`](06_design_principles.md) — alignment, proximity (CRAP) — фундамент layout.
- [`../01_foundation/05_visual_perception_gestalt.md`](../01_foundation/05_visual_perception_gestalt.md) — proximity, continuity, closure — почему grid работает.
- [`../05_design_systems/02_design_tokens.md`](../05_design_systems/02_design_tokens.md) — токенизация spacing scale.
- [`../06_accessibility/03_keyboard_screenreader_aria.md`](../06_accessibility/03_keyboard_screenreader_aria.md) — tap targets, safe-area a11y.
- [`../07_tools_stack/02_figma_mastery.md`](../07_tools_stack/02_figma_mastery.md) — Auto Layout + Variables deep dive.

---

## Changelog

- **2026-04-20** — создан как часть roadmap. Покрывает 8px grid, spacing scale, breakpoints, container queries, CSS Grid vs Flex, Bento-тренд, mobile-first, safe-area, Auto Layout как реализацию.
