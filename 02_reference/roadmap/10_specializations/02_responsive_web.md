# 02 — Responsive Web Design

## TL;DR

Responsive web — вёрстка, адаптирующаяся к ширине viewport: от 320px (старый mobile) до 4K мониторов. Принципы: **mobile-first** (стили base = mobile, media queries добавляют для больших), **fluid typography** через `clamp()`, **container queries** (baseline в 2024) — компонент знает свой размер, а не viewport. CSS Grid + Flexbox — основа layout. Responsive images через `srcset` / `<picture>`. Performance budget: LCP <2.5s, CLS <0.1, INP <200ms (Core Web Vitals 2024). Тестировать на реальных устройствах (BrowserStack), не только Chrome DevTools. Origin: Ethan Marcotte, A List Apart, May 2010.

---

## 1. Что такое responsive (и чем отличается от adaptive)

**Responsive** — single codebase, fluid layout. Сайт «течёт» при изменении viewport.

**Adaptive** — несколько фиксированных layouts под определённые breakpoints. Между ними — нет smooth transition.

**Differential serving** — сервер отдаёт разный HTML/CSS на основе User-Agent (устаревший подход, Google против).

**Mobile-first responsive** = современный default (с ~2012 после статьи Marcotte и Luke Wroblewski «Mobile First», 2011).

```
Adaptive:    320px  768px  1024px  1440px
             [m]    [t]    [d]     [w]    ← jumps между шириной
             
Responsive:  ────────────────────────────
             continuous fluid scaling
```

Backend-параллель: adaptive = switch-case на основе User-Agent. Responsive = функция, принимающая viewport на вход. Современный web — функциональный подход.

---

## 2. Ethan Marcotte и origin термина

**Май 2010, A List Apart, статья «Responsive Web Design»** ([alistapart.com/article/responsive-web-design](https://alistapart.com/article/responsive-web-design/)).

Marcotte описал три ингредиента:
1. **Fluid grid** — проценты вместо фикс ширин
2. **Flexible images** — `max-width: 100%`
3. **Media queries** — CSS conditional на ширину viewport

Книга «Responsive Web Design» (A Book Apart, 2011) — каноническая. До 2010 веб-дизайнеры делали либо «fixed» (960px width), либо «liquid» (без брейкпоинтов). Responsive объединил.

К 2026 термин — настолько mainstream, что просто «web design» = responsive by default. Non-responsive = legacy / broken.

---

## 3. Mobile-first vs desktop-first

### Mobile-first (рекомендованный подход)

CSS пишется для мобильного viewport, потом media queries для больших.

```css
/* Base: mobile (320px+) */
.card { padding: 16px; font-size: 14px; }

/* Tablet+ */
@media (min-width: 768px) {
  .card { padding: 24px; font-size: 16px; }
}

/* Desktop+ */
@media (min-width: 1024px) {
  .card { padding: 32px; font-size: 18px; }
}
```

**За:**
- Mobile users — большинство трафика глобально (60–70%)
- Performance — мобильный CSS грузится первым, не override-ится
- Заставляет начать с минимального functionality, расширять
- Совпадает с progressive enhancement философией

### Desktop-first (устаревший)

База для desktop, override для меньших.

```css
.card { padding: 32px; }

@media (max-width: 768px) {
  .card { padding: 16px; }  /* override */
}
```

**Против:**
- Больше CSS-overhead на mobile (грузит desktop, потом override-ит)
- Дизайн обычно «обрезка», а не rethinking для mobile
- Anti-pattern в 2026

**Исключение:** B2B SaaS, dashboard tools, internal admin — основные пользователи на desktop. Можно desktop-first, но даже там mobile-aware подход.

---

## 4. Breakpoints — как выбирать

### Подход 1: «Bootstrap-style» (фиксированные)

Bootstrap 5 / Tailwind CSS установили de-facto стандарт:

| Префикс | Min width | Устройство |
|---------|-----------|-----------|
| `sm` | 640px | Small (large phones) |
| `md` | 768px | Medium (tablets portrait) |
| `lg` | 1024px | Large (tablets landscape, small desktop) |
| `xl` | 1280px | XL (desktop) |
| `2xl` | 1536px | 2XL (wide) |

**За:** consistency между проектами, готовый ментальный model для команды, Tailwind/Bootstrap conventions.
**Против:** не привязано к контенту — может ломаться в дизайне, не подходящем под эти точки.

### Подход 2: Content-based

Breakpoints выбираются там, где **контент ломается**, не на основе устройств.

Пример: title начинает wrapping на 850px → ставишь breakpoint на 850px (или близко, 880px), увеличиваешь font-size или меняешь layout.

**За:** дизайн оптимален, нет «странных» промежутков.
**Против:** breakpoints много, разные на каждом шаблоне, тяжело поддерживать.

**На практике:** гибрид. Берёшь Tailwind-shortcut’ы как baseline, добавляешь content-based по необходимости через arbitrary values (`@min-[850px]:` в Tailwind 3.2+).

### Подход 3: Device-agnostic + container queries

С появлением container queries (см. §6) — breakpoints привязываются к **контейнеру**, не viewport. Card в sidebar и card в main grid — разные размеры → разный layout. Это правильнее семантически.

---

## 5. Fluid typography с `clamp()`

`clamp(min, preferred, max)` — CSS function, выбирающая значение в диапазоне.

```css
/* font-size масштабируется от 16px до 24px между viewport 320–1200 */
font-size: clamp(1rem, 0.8rem + 1vw, 1.5rem);

/* heading 32px → 64px */
h1 { font-size: clamp(2rem, 1.5rem + 2.5vw, 4rem); }
```

Формула:
- min — мобильный размер (а11y минимум для body — 16px)
- max — desktop размер
- preferred — линейная interpolation (`base + scale * vw`)

**Калькуляторы:**
- [Utopia Type Scale Calculator](https://utopia.fyi/type/calculator) — Trys Mudford / James Gilyead, генерирует whole scale
- [Fluid Type Scale](https://www.fluid-type-scale.com/) — простой генератор

**За:**
- Smooth scaling, без джампов на breakpoint
- Меньше media queries
- Лучше для accessibility (масштабируется с zoom браузера)

**Watch out:**
- Не делай min слишком маленьким (<14px на mobile = a11y fail)
- Тестируй с zoom 200% — `vw` может ломаться

---

## 6. Container queries (baseline 2024)

Главное изменение CSS layout с появления Grid.

**Проблема viewport queries:** компонент не знает, в каком контексте отображается. Card в sidebar (250px wide) и card в main (800px wide) — одинаковая разметка, но layout должен отличаться.

**Container queries** (`@container`) — компонент стилизуется на основе размера ROOT-контейнера.

```css
.card-container {
  container-type: inline-size;
  container-name: card;
}

.card { display: flex; flex-direction: column; }

@container card (min-width: 400px) {
  .card { flex-direction: row; }
}
```

**Поддержка:** baseline 2024 — все evergreen browsers (Chrome 105+, Safari 16+, Firefox 110+). На 2026 — можно использовать без полифилла.

**Use cases:**
- Reusable компоненты (card, list item, hero)
- Dashboard widgets (один widget в разных грид-зонах)
- Component libraries (Storybook-friendly)

**Cross-ref:** в Tailwind 4 поддержка через `@container` плагин, шорткаты `@sm:`, `@md:`.

---

## 7. CSS Grid + Flexbox для layout

### Grid — для page-level layout

```css
.layout {
  display: grid;
  grid-template-columns: 250px 1fr 300px; /* sidebar | main | aside */
  grid-template-rows: auto 1fr auto; /* header | content | footer */
  gap: 24px;
}
```

**Когда Grid:**
- 2D layout (rows + columns)
- Page templates
- Card grids с auto-fit / auto-fill
- Complex placement через `grid-area`

**Magic pattern: auto-fit + minmax** — responsive grid без media queries:
```css
grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
```
Карточки 250px минимум, заполняют ширину, переносятся при недостатке.

### Flexbox — для component-level layout

```css
.card-actions {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
}
```

**Когда Flex:**
- 1D layout (row OR column)
- Distribution + alignment в строке
- Navigation bars
- Form fields группа

### Subgrid (Safari 16+, Chrome 117+, baseline 2024)

Дочерний grid использует track определения родителя — выравнивание контента в карточках одного грида.

```css
.parent { display: grid; grid-template-rows: auto 1fr auto; }
.child { display: grid; grid-template-rows: subgrid; grid-row: span 3; }
```

---

## 8. Responsive images

### `srcset` + `sizes` — серверу выбрать размер

```html
<img
  src="hero-800.jpg"
  srcset="hero-400.jpg 400w, hero-800.jpg 800w, hero-1600.jpg 1600w"
  sizes="(max-width: 600px) 100vw, (max-width: 1200px) 50vw, 33vw"
  alt="..."
>
```

Браузер выбирает из srcset на основе:
- `sizes` (как картинка отображается в layout)
- DPR (Retina — берёт 2x)
- network conditions

### `<picture>` — Art direction

Разные картинки на разных breakpoints (например, crop отличается на mobile).

```html
<picture>
  <source media="(min-width: 800px)" srcset="hero-wide.jpg">
  <source media="(min-width: 400px)" srcset="hero-square.jpg">
  <img src="hero-mobile.jpg" alt="...">
</picture>
```

### Modern formats

- **AVIF** — best compression (2x лучше WebP), поддержка Safari 16.1+
- **WebP** — fallback (~99% поддержка)
- **JPEG/PNG** — last resort fallback

```html
<picture>
  <source srcset="img.avif" type="image/avif">
  <source srcset="img.webp" type="image/webp">
  <img src="img.jpg" alt="...">
</picture>
```

CDN с автоматической трансформацией (Cloudinary, imgix, Cloudflare Images, Vercel Image) — генерируют AVIF/WebP/sizes на лету.

### Lazy loading

```html
<img src="..." loading="lazy" decoding="async" alt="...">
```

`loading="lazy"` — native browser, baseline 2022. Не lazy-load above-the-fold (LCP кандидат).

---

## 9. Performance budget — Core Web Vitals

Google ранжирует по Core Web Vitals (CWV) с 2021. На 2024 INP заменил FID.

| Метрика | Что | Target | Poor |
|---------|-----|--------|------|
| **LCP** Largest Contentful Paint | Когда самый большой элемент отрисован | <2.5s | >4s |
| **CLS** Cumulative Layout Shift | Сумма layout shifts (контент дёргается) | <0.1 | >0.25 |
| **INP** Interaction to Next Paint | Latency взаимодействия → reaction | <200ms | >500ms |

**Дизайн-implications:**

- **LCP**: hero image должен быть optimized (AVIF, srcset, preload). Skeleton screen помогает perceived performance, но реальный LCP — это когда контент покажется.
- **CLS**: всегда задавай `width` и `height` на images / iframes (даже с responsive `width: 100%; height: auto` — браузер вычисляет aspect-ratio из attrs). Не вставляй контент над уже отрисованным (banner, ads).
- **INP**: тяжёлый JavaScript (особенно on-input handler) → долгая reaction. Дизайнер влияет через спецификацию interactions: «не делай 8 анимаций на input».

**Tools:**
- Chrome DevTools → Lighthouse (CWV audit)
- [PageSpeed Insights](https://pagespeed.web.dev/) — реальные данные CrUX
- [WebPageTest](https://www.webpagetest.org/) — детальный waterfall
- [Calibre](https://calibreapp.com/) — мониторинг CWV в CI

---

## 10. Progressive enhancement vs graceful degradation

**Progressive enhancement** — начни с базы (HTML / no-JS), добавляй слои (CSS, JS, advanced features).
**Graceful degradation** — начни с full feature, обеспечь fallback для старых браузеров.

В 2026 — обе философии актуальны, но **progressive enhancement** доминирует для public web (HTML работает без JS, JS улучшает UX).

Примеры:
- Form submits через `<form action="">`, JS перехватывает для AJAX (no-JS — работает)
- `<details>` / `<summary>` — accordion без JS
- View Transitions API (Chrome 111+) — gradual enhancement, fallback = instant change
- Container queries — fallback `@media`, modern uses `@container`

В B2B SaaS, авторизованной зоне, web-app — может быть SPA, JS-required, всё ок (degradation подход).

---

## 11. Responsive vs adaptive (полный сравн)

| | Responsive | Adaptive |
|---|-----------|---------|
| Layout | Fluid, continuous | Discrete, snap to breakpoints |
| Codebase | Single | Один или несколько templates |
| Performance | Все CSS грузится | Сервер может отдать только нужное |
| Maintenance | Easy | Hard (multiple layouts) |
| Use case | Default | Legacy, edge cases |
| Поддержка | Native CSS | JS / server logic часто |

В 2026 adaptive — реликт. Responsive + container queries покрывают 99% use cases.

---

## 12. Тестирование

### 12.1 Что тестировать

- **Viewports:** 320, 375 (iPhone SE), 390 (iPhone 15), 768 (iPad portrait), 1024 (iPad landscape), 1280 (laptop), 1440 (desktop), 1920 (FHD), 2560 (QHD)
- **Devices:** реальные iOS Safari, Android Chrome, Samsung Internet, Desktop Chrome/Firefox/Safari/Edge
- **Orientation:** portrait + landscape
- **DPR:** 1x, 2x (Retina), 3x (iPhone Plus/Pro Max)
- **Zoom:** 200% browser zoom (a11y requirement)
- **OS:** iOS 17/18/26, Android 13/14/15, Windows, macOS, Linux

### 12.2 Tools

- **Chrome DevTools Device Mode** — быстрая итерация, ВНИМАНИЕ: не = real device (touch events fake, font rendering отличается)
- **Safari Responsive Design Mode** — обязательно для iOS Safari debugging
- **Firefox Responsive Design Mode** — Firefox-specific bugs
- **BrowserStack** ($39+/мес) — real devices remote, screenshot testing
- **Lambdatest** — альтернатива
- **Polypane** ($12/мес) — multi-viewport одновременно + a11y, focus, performance overlays
- **Sizzy** — multi-viewport browser
- **Responsively App** (free, open-source) — multiple viewports

### 12.3 Visual regression

- **Chromatic** ($149+) — Storybook-based, auto VR per PR
- **Percy** (BrowserStack) — full-page screenshots
- **Playwright** screenshots в CI — open-source

---

## 13. Инструменты для дизайна (Figma)

**Figma Auto Layout** + **Variables** — основа responsive design в Figma.

- Frame с `Auto Layout` resizing: `Hug` (по контенту), `Fill container` (растягивается), `Fixed`
- Min/max constraints (Figma 2024+) — предотвращают вылет за границы
- Variables для breakpoints: `breakpoint/mobile`, `breakpoint/tablet`, `breakpoint/desktop` (числа в px)
- Mode-switching — variant frame под mobile / tablet / desktop, mode переключает variables

**Figma Sites** (анонс Config 2024, выпуск 2025) — публикация Figma directly как responsive web. Ещё не replacement для production websites, но для landing pages — workable.

**Plugins:**
- Anima — экспорт Figma → React/HTML responsive code
- TeleportHQ — то же самое
- Locofy — Figma → code, поддерживает Tailwind

---

## 14. Red flags

1. **Fixed-width layout (100% width = max 1200px center)** без mobile media queries — выглядит ок на desktop, тонкая полоска на 1440+, broken на mobile.
2. **`@media (max-width: ...)` (desktop-first)** в 2026 — code smell, refactor.
3. **Без `meta viewport` тега** — mobile отображает desktop версию zoom-out.
4. **Image без `width`/`height` attrs** — CLS будет высоким.
5. **Hover-only interactions** — не работают на touch. Всегда есть tap-альтернатива.
6. **Текст <16px на mobile body** — a11y fail, iOS zoom-in на input.
7. **Touch targets <44×44px** — failed Apple HIG / Material 48dp.
8. **Не тестировано на реальном iPhone Safari** — Safari имеет уникальные баги (rubber-band scroll, viewport units, position: fixed).
9. **Используется `device-width` / `device-height` в @media** — устарели, используй `width`.
10. **`100vh` на mobile** — учитывает address bar, контент обрезается. Используй `100dvh` (dynamic viewport).
11. **Нет skip link / нет проверки на keyboard navigation** — a11y miss.
12. **Карусели как primary navigation** — низкая discoverability, плохой UX. Линейные feeds лучше.

---

## 15. Further reading

- [Ethan Marcotte — Responsive Web Design (A List Apart, 2010)](https://alistapart.com/article/responsive-web-design/) — статья-origin
- [Ethan Marcotte — Responsive Web Design (book, A Book Apart)](https://abookapart.com/products/responsive-web-design) — расширенная книга
- [MDN Responsive design](https://developer.mozilla.org/en-US/docs/Learn/CSS/CSS_layout/Responsive_Design) — каноничный референс
- [web.dev Learn Responsive Design](https://web.dev/learn/design/) — Una Kravets, Adam Argyle, Google
- [Container Queries — CSS-Tricks](https://css-tricks.com/css-container-queries/) — глубокий разбор
- [Utopia.fyi — Fluid Design Calculators](https://utopia.fyi/) — fluid type / space scales
- [web.dev Core Web Vitals](https://web.dev/articles/vitals) — actual targets и метрики
- [Smashing Magazine Responsive category](https://www.smashingmagazine.com/category/responsive-web-design/)
- [Josh Comeau — CSS for JavaScript Developers](https://css-for-js.dev/) — современный CSS курс
- [Kevin Powell YouTube](https://www.youtube.com/@KevinPowell) — best CSS-обучающий канал
- [The State of CSS 2024](https://stateofcss.com/) — adoption stats новых features
- [Polypane blog](https://polypane.app/blog/) — multi-viewport testing

---

## Cross-references

- [`01_mobile_ios_material.md`](01_mobile_ios_material.md) — native mobile vs web
- [`../04_ui_design/01_typography.md`](../04_ui_design/01_typography.md) — fluid type scales
- [`../04_ui_design/03_layout_grids_spacing.md`](../04_ui_design/03_layout_grids_spacing.md) — grid systems, spacing
- [`../05_design_systems/02_design_tokens.md`](../05_design_systems/02_design_tokens.md) — токены breakpoints
- [`../06_accessibility/01_wcag_principles.md`](../06_accessibility/01_wcag_principles.md) — touch targets, zoom, focus
- [`../07_tools_stack/02_figma_mastery.md`](../07_tools_stack/02_figma_mastery.md) — Auto Layout, Variables, responsive in Figma

---

## Changelog

- **2026-04-20** — создан как часть roadmap/10_specializations. Структура: mobile-first, breakpoints, fluid type, container queries, Grid+Flex, responsive images, CWV, progressive enhancement, тестирование.
