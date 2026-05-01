# 05 — Iconography & Imagery: системы, библиотеки 2026, AI-imagery

## TL;DR

Icon system — это grid (16/20/24), stroke weight (1.5–2px), optical alignment, pixel snapping. Бери готовую библиотеку: **Lucide** для tech-продукта (OSS, кириллица не нужна), **Phosphor** для design-ориентированного (6 weights), **Heroicons** если уже на Tailwind, **Material Symbols** для Android/Google-context, **SF Symbols** для iOS-only, **Radix Icons** для минималистичного DS. Custom set — только когда brand требует уникальности и есть бюджет 80–200+ часов дизайнера. Imagery 2026: photography vs illustration vs 3D/Spline/Rive — выбор по brand voice. AI-imagery (Midjourney/Ideogram/Recraft) — ловушки: пальцы, текст, brand misalignment. Всё изображение поднимается через `srcset` / AVIF / lazy-load — иначе LCP проваливается.

---

## 1. Зачем iconography — теория

Иконки — это **визуальный язык** интерфейса. Они:
- Экономят место (иконка 24×24 заменяет 3–5 слов).
- Ускоряют распознавание у power-users (глаз читает pattern быстрее текста).
- Дают единый тон (геометрия, weight, filling задают brand voice).

**НО:** у новичка на продукт иконка без label — barrier. Учебники говорят «используй icon + label» когда действие критичное.

**Три уровня работы с иконками:**
1. **Consumer** — берёшь готовый set, используешь корректно.
2. **Integrator** — адаптируешь 1–2 set'а к DS (colors, sizes, tokens).
3. **Creator** — создаёшь custom set (редко, только по brand-необходимости).

Junior должен быть consumer. Middle — integrator. Senior — может творить custom set, но обычно не делает.

---

## 2. Icon grid — геометрия

**Pixel grid** — виртуальная сетка внутри bounding box иконки, на которой рисуются элементы.

**Стандартные размеры:**

```
16x16 — inline (text-adjacent), dense UI, tabs, input hints
20x20 — small actions, table cells, dropdown items
24x24 — default UI icon size (Material, Lucide, Heroicons)
32x32 — larger actions, feature highlights
40x40 — avatars placeholder, empty states
48x48 — hero icons, feature showcases
64x64+ — illustrations, onboarding
```

**Live canvas внутри grid:**

```
┌─────────────────┐  24x24 bounding box
│ ·               │   · 1px safe margin
│   ┌─────────┐   │
│   │         │   │  20x20 live canvas (where icon draws)
│   │  icon   │   │
│   │         │   │
│   └─────────┘   │
│               · │
└─────────────────┘
```

Material 3: **20×20 live** в 24 box (2px margin).
Lucide: **24×24 full canvas**, stroke-based.
Phosphor: **24×24 full**, varying weights.

**Правило:** все иконки из одного set имеют одинаковый live canvas и optical weight. Иначе Settings-шестерёнка визуально «тяжелее» User-аватара, хотя оба 24×24.

---

## 3. Stroke weight и стиль

Иконки делятся на два класса по отрисовке:

### Line / Outline (stroked)
Иконка — набор линий. Stroke weight один для всего set.

**Standard stroke weights:**
- **1.5px** — elegant, premium (Radix, Lucide default).
- **2px** — bold, readable (Heroicons outline, Tabler).
- **1px** — very thin, editorial (редко в product UI).

**Плюсы:** легче, меньше «тяжёлый» вид, работает на white/dark без подстройки.
**Минусы:** на маленьких размерах (16px) тонкая линия сливается.

### Filled / Solid
Иконка — solid shape. Без stroke.

**Плюсы:** виднее на малых размерах, bolder presence, хорошо для selected/active state.
**Минусы:** «тяжеловато» визуально, занимает больше внимания.

### Duotone / Multi-weight
Иконка с двумя уровнями: основной stroke + fill. Phosphor показал эту модель.

**Пример:** Heroicons — outline + solid версия каждой иконки.

**Пары для UI state:**
- Default → Outline.
- Active/Selected → Filled.
- Hover → Duotone или slightly bolder.

---

## 4. Optical alignment — важнее pixel-perfect

**Проблема:** круг 24×24 визуально кажется меньше квадрата 24×24. Квадрат «заполняет» bounding box, круг обрезает углы.

**Решение:** круги и органические формы рисуют на 2–4px больше, чтобы оптически выровнять.

**Примеры:**
- Play-треугольник в 24×24 box — треугольник 20×20 с смещением на 1px вправо (чтобы оптически центрировался).
- Heart — чуть больше квадрата по диагонали.
- Letters/text-based icons — часто +2px высоты.

**В готовых библиотеках** это уже сделано — оптическое выравнивание встроено. Проблема возникает, когда смешиваешь две библиотеки: разный optical baseline даст «танцующие» иконки.

**Figma:** plugin `Icons8 — Icon-Sets` или `Iconify` — дают уже оптически выровненные.

---

## 5. Pixel snapping

Иконки на малых размерах (16, 20, 24) должны быть **pixel-snapped** — каждая точка на целом пикселе. Иначе размытость на non-retina экранах.

**Правила:**
- Stroke на чётный размер — по центру пикселей (2px stroke → centerline on 0.5 boundary — работает).
- Stroke на нечётный — центрируй на пиксел.
- Углы — snap to pixel grid.
- Не scale размером 1.3× — только чётные кратности (16 → 24 → 32 → 48).

**Figma:** при экспорте SVG включай Snap to Pixel Grid. Или держи иконки на integer-координатах.

---

## 6. Icon libraries — обзор 2026

### 6.1 Lucide

[lucide.dev](https://lucide.dev) — fork Feather Icons, актively развивается. **1400+ иконок**, 24×24, 2px stroke.

**Плюсы:**
- MIT license, бесплатно и коммерчески.
- npm/React/Vue/Svelte bindings.
- Figma plugin — all icons, insert at size.
- Добавляют новые ежемесячно.

**Минусы:**
- Outline only (single style).
- Stroke 2px — может быть «тяжело» для elegant brand.

**Когда:** дефолт для tech/SaaS/dashboards.

### 6.2 Phosphor Icons

[phosphoricons.com](https://phosphoricons.com) — **9000+ иконок**, **6 weights** (thin, light, regular, bold, fill, duotone).

**Плюсы:**
- Widest weight range в open-source.
- Elegant по умолчанию.
- MIT license.
- Figma plugin, все популярные frameworks.

**Минусы:**
- Выбрать один weight и стоять — иначе все weights используются → chaos.
- Больше variants = больше bundle size (если не tree-shake).

**Когда:** design-ориентированные продукты, elegant brand, нужна гибкость.

### 6.3 Heroicons

[heroicons.com](https://heroicons.com) — официальные иконки Tailwind. **300+ иконок**, outline + solid.

**Плюсы:**
- Идеальная интеграция с Tailwind.
- Maintenance от Tailwind Labs (Steve Schoger).
- MIT license.

**Минусы:**
- Ограниченный набор (300 — мало для сложного продукта).
- Pair outline/solid — нет промежуточных weights.

**Когда:** Tailwind-first проект, не нужна обширная coverage.

### 6.4 Radix Icons

[radix-ui.com/icons](https://www.radix-ui.com/icons) — **300+ иконок**, 15×15 grid, консистентный style.

**Плюсы:**
- Специально для dense UI (settings, toolbars).
- Минималистичные, не кричат.
- Подходит для pro-tools (developer tools, admin panels).

**Минусы:**
- Мало вариантов.
- 15×15 grid — необычно, требует layout-адаптации.

**Когда:** developer tools, terminal-like UI, Linear-esque.

### 6.5 Material Symbols

[fonts.google.com/icons](https://fonts.google.com/icons) — Google Material, **3000+ иконок**, variable font (!) с осями weight, fill, grade, optical size.

**Плюсы:**
- Огромный набор.
- Variable font — один файл со всеми weights/fills/sizes.
- Свежие, покрывают современные концепты (AI, crypto, health).
- Если product = Android / Google ecosystem — brand match.

**Минусы:**
- Google-biased (везде чувствуется Material).
- Для non-Android продукта может выглядеть «Googleish».

**Когда:** Android-apps, Google-ecosystem products, massive icon coverage нужна.

### 6.6 SF Symbols

[developer.apple.com/sf-symbols](https://developer.apple.com/sf-symbols/) — Apple, **5000+ иконок**, variable по weight/scale.

**Плюсы:**
- Нативный look для iOS/macOS.
- Automatic adapt to Dynamic Type.
- Multicolor / hierarchical rendering.

**Минусы:**
- Лицензия: **только для Apple платформ** (нельзя использовать на web/Android — нарушение).
- Закрытый формат (требует macOS-инструментов для edit).

**Когда:** iOS/macOS native apps. Ни в коем случае не на web.

### 6.7 Tabler Icons

[tabler.io/icons](https://tabler.io/icons) — **4900+ иконок**, outline + filled.

**Плюсы:**
- Огромная coverage.
- MIT, бесплатные.
- Чёткий stroke 2px.

**Минусы:**
- Стиль близок к Lucide/Feather — не сильно отличается.
- Некоторые иконки не optically perfect.

**Когда:** нужна широта coverage + OSS + нет жёстких design-требований.

### 6.8 Остальные проверенные

| Library | Size | License | Когда |
|---------|------|---------|-------|
| **Feather** | 280+ | MIT | Simple, но не развивается с 2022 |
| **Iconoir** | 1500+ | MIT | Elegant alternative Lucide |
| **Bootstrap Icons** | 2000+ | MIT | Bootstrap-based projects |
| **IcoMoon** | mixed | commercial | Custom set builder |
| **Streamline** | 180000+ | paid ($) | Enterprise, mega-coverage |
| **Iconify** | 200 libraries | MIT | Unified access ко всем |

**Iconify** ([iconify.design](https://iconify.design)) — meta-библиотека. Один API, 200+ underlying sets. Figma plugin + React components. Удобно когда в проекте смесь libs.

---

## 7. Выбор библиотеки — decision matrix

| Контекст | Рекомендация |
|----------|--------------|
| Tech / SaaS / dashboard default | **Lucide** |
| Tailwind project | **Heroicons** |
| Elegant brand, нужны weights | **Phosphor** |
| Dense admin / dev tools | **Radix Icons** |
| iOS native | **SF Symbols** |
| Android / Google product | **Material Symbols** |
| Enterprise, мега-coverage | **Tabler** или **Streamline (paid)** |
| Mix нескольких | **Iconify** |
| Brand нужно unique | **Custom set** (senior+) |

**Правило:** один set на продукт. Не миксуй Lucide с Phosphor — получишь visual inconsistency.

---

## 8. Когда custom icon set нужен

Custom set — дорого: 100–300+ иконок × 1–3 часа каждая = 100–900 часов дизайнера. Только когда:

1. **Brand требует** — IKEA, Mailchimp, Notion built свои sets для identity.
2. **Ни одна библиотека не покрывает** domain — медицинские, inженерные, финтех-специфичные.
3. **Consistency с illustrations** — brand illustration style должен дополняться иконками в том же стиле.

**Что нужно для custom set:**
- **Grid system** (20×20 live в 24×24 box).
- **Stroke spec** (e.g. 1.5px, rounded caps, rounded joins).
- **Visual primitives** (corner radius, stroke terminals, icon anatomy).
- **Taxonomy** (categories, naming convention).
- **Governance** (кто добавляет новые, процесс review).
- **Export pipeline** (SVG → React component via SVGR).
- **Documentation** (usage rules, sizes, do/don't).

**Alternative:** берёшь Phosphor/Lucide как base, кастомизируешь 10–20 brand-specific (logo-mark as icon, core-feature representations).

---

## 9. Imagery — photography vs illustration vs 3D

Три основных направления для brand imagery.

### 9.1 Photography

**Плюсы:**
- Реализм — users себя узнают.
- Trust — «настоящие люди».
- Простота для landing (stock + минимум edit).

**Минусы:**
- Дорого сделать original (photoshoot $5–30k).
- Stock photos — generic, видели миллион раз.
- Diversity — plausible cast для global product.
- Trends устаревают быстрее illustration.

**Когда:** enterprise, B2B, SaaS серьёзные, travel, e-commerce.

### 9.2 Illustration

**Плюсы:**
- Unique brand voice.
- Scales — можно рисовать edge cases (empty states, errors).
- Diverse бесплатно (любых людей, ситуации).
- Emotional expression — юмор, warmth.

**Минусы:**
- Нужен illustrator или библиотека.
- Может выглядеть «childish» для serious brand.
- Styling lock-in — сменить style = перерисовать всё.

**Популярные styles 2024–2026:**
- **Flat geometric** (Slack, Notion) — simplified shapes, limited palette.
- **Line-based** (Gumroad, Linear) — strokes, минимализм.
- **Gradient-rich** (Stripe, Figma) — vibrant, depth.
- **Claymorphism 3D** (Notion 2023+) — soft 3D, rendered.
- **Hand-drawn / imperfect** (Monzo, Revolut) — warmth, humanity.
- **Abstract shapes** (Vercel, Anthropic) — gradient blobs, meshes.

**Illustration libraries:**
- [unDraw](https://undraw.co) — SVG, free, color customize.
- [Humaaans](https://humaaans.com) — people builder by Pablo Stanley.
- [Open Peeps](https://openpeeps.com) — hand-drawn character library.
- [Storyset (Freepik)](https://storyset.com) — variant styles.
- [Blush](https://blush.design) — designer collections.

**Когда custom illustration:** senior products, $10k+ budget, longevity (3+ года).

### 9.3 3D / Spline / Rive

3D стал mainstream с 2022 (Apple iPhone 14 announcement).

**Spline** ([spline.design](https://spline.design)) — 3D дизайн-tool в браузере, близко к Figma по UX.
- Export: WebGL embed, PNG, video.
- Interactive: scroll-based, mouse-trigger animations.
- Limitations: performance-heavy, not mobile-friendly for complex scenes.

**Rive** ([rive.app](https://rive.app)) — runtime animation для web/mobile/game.
- Vector-based (маленький size).
- State machine — interactive states без code.
- Export: `.riv` file, runtime libraries для React/iOS/Android.

**3D когда уместно:**
- Hero sections для premium brand.
- Product showcases (tech hardware).
- Onboarding emotional moments.

**3D когда НЕ:**
- Dashboard / functional UI (отвлекает).
- Performance-critical mobile.
- No-WebGL browsers (accessibility).

---

## 10. Aspect ratios — стандарты

| Ratio | Использование |
|-------|--------------|
| 1:1 (square) | Avatars, social cards, product thumbnails |
| 4:3 | Traditional photos, some video |
| 3:2 | DSLR photo standard, landing blog |
| 16:9 | Video, hero sections, YouTube embeds |
| 21:9 (ultrawide) | Cinematic hero, modern video |
| 9:16 (vertical) | Stories, TikTok, mobile-first video |
| 4:5 | Instagram portrait, mobile-opt photo |
| 2:3 | Book covers, posters, editorial |

**CSS:**
```css
.thumbnail { aspect-ratio: 16/9; }
```

**Figma:** frame с Constraint-aspect + Hug/Fill child.

**Правило:** consistent aspect ratio в списке карточек. Разные aspect ratios → cards прыгают в высоте → visual chaos.

---

## 11. Image performance: srcset, AVIF, lazy-load

Дизайнер должен понимать, чтобы не убить LCP (Largest Contentful Paint).

### 11.1 Formats

| Format | Size (vs JPEG) | Support | Use case |
|--------|----------------|---------|----------|
| JPEG | baseline (100%) | universal | Fallback |
| WebP | 25–35% smaller | 96% browsers | Default 2020–2024 |
| **AVIF** | 50% smaller | 93% 2025+ | Default 2025+ |
| PNG | bigger, lossless | universal | UI graphics with transparency |
| SVG | tiny, scalable | universal | Icons, logos, vector illustrations |

**Дизайнеру:** экспортируй из Figma в WebP/AVIF если possible, либо настрой build pipeline на автоконверсию (Next.js `<Image>`, Cloudflare Images).

### 11.2 srcset — responsive images

```html
<img
  src="hero-640.jpg"
  srcset="hero-640.jpg 640w, hero-1280.jpg 1280w, hero-2560.jpg 2560w"
  sizes="(max-width: 768px) 100vw, 50vw"
  alt="..."
/>
```

Браузер выбирает нужный размер. Экономит 60–80% bandwidth на mobile.

### 11.3 Lazy loading

```html
<img src="..." loading="lazy" alt="..." />
```

Изображения ниже fold грузятся при approach. Не lazy-load для above-fold hero (наоборот — preload).

### 11.4 Размеры для разных целей

| Цель | Max width export | Format |
|------|-----------------|--------|
| Hero landing | 2560 (2x retina 1280) | AVIF + WebP fallback |
| Thumbnail | 400 | WebP |
| Product photo | 1200 | WebP |
| OG / Social | 1200×630 | JPEG (universal) |
| Favicon | 32×32 + SVG | ICO + SVG |

---

## 12. AI-generated imagery — ловушки

AI-imagery (Midjourney, DALL·E, Ideogram, Recraft, Stable Diffusion) — массово используется с 2023. Прошла стадия hype, в 2026 — инструмент с clear use-cases.

### 12.1 Хорошие use cases

- **Mood boards / concept exploration** — быстро 50 вариантов за час.
- **Abstract backgrounds / textures** — blurred gradients, meshes, plasma.
- **Editorial illustrations** — blog post feature images.
- **Placeholder до real photoshoot**.
- **Unique characters для brand** (если style consistent).

### 12.2 Проблемы

**1. Hands / pальцы:**
AI до 2025 плохо рисовал кисти (6 пальцев, 3 пальца, монстр-руки). В 2026 GPT-image-1, Ideogram 3, Midjourney v7 — исправилось, но на 80%. Всё равно проверяй.

**2. Текст:**
Тексты на изображениях (вывески, книги, экраны) часто корявые — glyph salad, перекосы. Ideogram (лидер по text-in-image) работает хорошо для простых слов, но длинные фразы — мусор. **Правило:** если нужен текст на изображении — добавляй как overlay в Figma/браузере, не генерируй в AI.

**3. Brand misalignment:**
Без careful prompting AI рисует generic стили — «corporate Memphis» (flat geometric, pastel) или generic 3D claymorphism. Brand-specific style требует fine-tuning (LoRA) или референсов.

**4. Копирайт / licensing:**
- Midjourney — commercial license требует Pro подписку.
- DALL·E (OpenAI) — commercial OK.
- Stable Diffusion — local, любое использование, но модели могли тренироваться на copyrighted.
- Ideogram — commercial в paid plan.
- **Никогда** не генерируй «in the style of [living artist]» — legal grey area + этика.

**5. Consistency:**
Один промпт → 4 изображения → разный стиль. Для набора 10+ illustrations нужно:
- Style seed (фиксированный).
- Character reference (Midjourney --cref).
- Иллюстрации пост-обработать вручную.
- Или fine-tune LoRA на brand-стиле (сложно).

**6. «Sameness» tell:**
Люди уже распознают AI-картинки (too smooth, uncanny faces, weird physics). «AI feel» воспринимается как cheap/lazy в 2026.

### 12.3 Tools — актуальные

| Tool | Strength | Weakness | $ |
|------|----------|----------|---|
| **Midjourney v7** | Aesthetic quality, artistic | Discord UX, no text | $10–60/мес |
| **Ideogram 3** | Text-in-image, typography | Quality чуть ниже MJ | $8–60/мес |
| **DALL·E 3** | ChatGPT integration, prompt adherence | Style generic | included in ChatGPT |
| **Recraft** | Vector output, brand consistency | Limited styles | $12–48/мес |
| **Stable Diffusion / Flux (local)** | Free, full control, fine-tune | Requires GPU, technical | $0 (hardware) |
| **Adobe Firefly** | Commercial-safe (Adobe stock trained) | Quality чуть хуже MJ | $5/мес Creative Cloud |
| **Freepik AI** | Fast, editable | Generic style | paid tiers |

### 12.4 Workflow для AI-imagery в продукте

1. **Define style** — цвет palette, mood, composition (через brand guidelines).
2. **Generate 50–100 variants** с consistent seed.
3. **Filter to 5–10** с четким fit к style.
4. **Upscale** (Magnific, Topaz, native).
5. **Post-process** в Photoshop / Photoshop Generative Fill — fix hands, text, flaws.
6. **Brand pass** — recolor, add logo, align composition.
7. **A/B test** — real photo vs AI на conversion.

**Time vs stock:** AI 30 мин + $10. Stock 5 мин + $30–80. Custom photoshoot 4 недели + $10k+. Выбор зависит от бюджета и уникальности требуемой.

---

## 13. Stock photo / imagery sources

### Free / Open licence

- **[Unsplash](https://unsplash.com)** — 4M+ photos, free commercial. Проблема — самые популярные уже везде.
- **[Pexels](https://pexels.com)** — free, меньше чем Unsplash, но часто более unique.
- **[Pixabay](https://pixabay.com)** — photos + video + illustrations + music.
- **[Burst (Shopify)](https://burst.shopify.com)** — free, e-commerce focused.

### Paid (better quality)

- **[Shutterstock](https://shutterstock.com)** — $29–199/мес.
- **[Getty Images / iStock](https://www.istockphoto.com)** — premium, $12–99/мес.
- **[Adobe Stock](https://stock.adobe.com)** — Creative Cloud bundle.
- **[Stocksy](https://www.stocksy.com)** — curated, artful.

### AI-imagery

- **[Midjourney](https://midjourney.com)**, **[Ideogram](https://ideogram.ai)**, **[Recraft](https://recraft.ai)** (см. §12.3).

### Illustrations

- **[unDraw](https://undraw.co)** — SVG, customizable color.
- **[Storyset (Freepik)](https://storyset.com)** — style variants.
- **[Ouch (Icons8)](https://icons8.com/illustrations)** — paid subscription, quality.
- **[Blush](https://blush.design)** — designer collections, mix-and-match.

### 3D / Spline

- **[Spline Community](https://spline.design/community)** — free scenes to remix.
- **[Sketchfab](https://sketchfab.com)** — 3D models, various licenses.

---

## 14. Icon naming convention

Consistent naming — критично для DS. Варианты:

### Pattern 1: kebab-case по функции

```
icon-chevron-down
icon-arrow-right
icon-check-circle
icon-alert-triangle
icon-settings
```

### Pattern 2: semantic + category

```
action/edit
action/delete
navigation/chevron-right
status/success
status/warning
file/document
```

### Pattern 3: Figma component naming

```
Icon / 24 / arrow-right
Icon / 24 / filled / heart
Icon / 16 / chevron-down
```

**Правило:** один convention на весь DS. Не смешивай `icon-Arrow-Right` с `chevron_down` с `IconSettings`.

Tokens-studio / Figma Variables поддерживают component hierarchy — используй для auto-completion.

---

## 15. Icons в темах — dark mode adaptation

Для **stroked icons** — обычно меняется цвет stroke (white в dark, black в light).

Для **filled/duotone:**
- Solid primary цвет инвертируется.
- Secondary/background может требовать separate dark variant.
- **SF Symbols** — автоматически адаптируется (hierarchical rendering).

**Brand-colored icons** (logo, chart legend):
- Используй token `icon/brand` с mode-aware значениями.
- Tokens Studio → mode switching → light: `#FF6B35`, dark: `#FF8F5E` (чуть светлее для AA контраста).

См. [`../05_design_systems/05_theming_versioning.md`](../05_design_systems/05_theming_versioning.md).

---

## 16. Когда иконка без label (и когда НЕТ)

**Иконка без label OK:**
- Universally recognized: ×, ☓ (close), ✓ (check), ≡ (menu), ⟳ (refresh), ♥ (like), 🔍 (search).
- Power-user tools (ctrl-modifiers): copy, paste, undo в IDE.
- Limited space (tab bar iOS — 4–5 icons).

**Иконка ТРЕБУЕТ label:**
- Brand-new concepts.
- Multiple similar icons (два чего-то share напоминают — всегда confusion).
- Critical / destructive actions (delete, irreversible).
- Accessibility minimum — always `aria-label`.

**Compromise:** tooltip на hover. Но mobile тач не имеет hover — там label обязателен или universally known.

---

## 17. Red flags / частые ошибки

1. **Смешивание двух icon library** — inconsistency виден за секунду.
2. **Icons разного stroke weight** (2px + 1.5px) в одном UI.
3. **Icon без aria-label** — screen reader «graphic».
4. **Emoji как product icon** (🚀 в кнопке) — не scale, inconsistent across OS.
5. **Custom icon для universal** — своя circle-check вместо стандарта.
6. **Resize 24 → 18 × 0.75** — stroke становится 1.5px но на pixel grid не ложится → blur.
7. **Stroke icon на цветном фоне без adjust** — insufficient contrast.
8. **Icon 64×64 в button 32×32** — overflow / clip.
9. **Hero image 4MB (PNG)** — LCP 4s → SEO убит.
10. **Image без alt** — a11y fail + SEO.
11. **Stock photo «corporate meeting» первая страница Unsplash** — identical 100 others.
12. **AI-image с 6 пальцами** — review fail, goes to production.
13. **3D hero 20MB WebGL** — mobile crash.
14. **Illustration style не match brand** — Notion clouds в B2B security product.
15. **Icon в primary CTA без margin-right** — plastered на текст.
16. **Two similar icons рядом** (bookmark / favorite / pin) — confusion.
17. **Icon цвет = brand accent** на каждой иконке — glitter-mess, иерархия теряется.
18. **Photo портрет crop на подбородок** — композиционно плохо.
19. **Aspect ratio не consistent в card-list** — высоты прыгают.
20. **SVG inline в HTML > 100kb** — долгий HTML parse.

---

## 18. Practical workflow для нового проекта

1. **Choose icon library** — Lucide по умолчанию или по контексту (см. §7).
2. **Install в Figma** — plugin Lucide/Iconify.
3. **Create Figma component `Icon`** — 3 variants (16/20/24), colorToken.
4. **Naming convention** — kebab-case или action/name.
5. **Imagery strategy** — photo/illustration/3D (выбор по brand).
6. **Source setup** — Unsplash collection / Storyset / MJ account.
7. **Aspect ratios locked** — 1:1, 16:9, 4:5 — в DS tokens.
8. **Image optimization pipeline** — AVIF + srcset in build.
9. **Documentation** — usage rules, forbidden patterns, export specs.
10. **A11y pass** — все icons имеют semantic или aria-hidden.

---

## 19. Cheat sheet: imagery по типам проектов

| Project type | Primary imagery | Icon library | Illustration style |
|--------------|-----------------|-------------|---------------------|
| B2B SaaS | Photo + illustration mix | Lucide | Geometric flat |
| Consumer mobile | 3D + illustration | Phosphor | Claymorphism / playful |
| Fintech | Photo (people using) + data viz | Lucide/Heroicons | Minimal line |
| Healthcare | Photo (trust signals) | Heroicons | Soft, human |
| Developer tool | None / abstract | Radix / Lucide | None or terminal-style |
| E-commerce | Product photo focus | Heroicons | Rare |
| Editorial / blog | Photo (editorial quality) | Phosphor thin | Illustration per article |
| Gaming / entertainment | 3D / illustration heavy | Custom | Character-driven |
| Enterprise | Photo (stock OK) + icons | Material Symbols | Flat geometric |
| AI product | Abstract gradients + 3D | Lucide | Gradient blobs |

---

## 20. Further reading

- [NN/g — Icon Usability](https://www.nngroup.com/articles/icon-usability/) — когда icon + label обязательна, когда нет.
- [Smashing Magazine — Icon Design Guide](https://www.smashingmagazine.com/2024/02/designing-better-icons/) — anatomy, alignment, pitfalls.
- [Phosphor Icons Documentation](https://phosphoricons.com) — как устроен multi-weight set.
- [Apple SF Symbols Documentation](https://developer.apple.com/sf-symbols/) — optical size, hierarchical rendering.
- [Material Symbols Design Principles](https://m3.material.io/styles/icons/overview) — Google icon system theory.
- [Web.dev — Image Optimization](https://web.dev/articles/choose-the-right-image-format) — formats, srcset, performance.
- [The Icon Handbook (Jon Hicks)](https://iconhandbook.co.uk) — книга про создание icon systems.
- [Midjourney Documentation](https://docs.midjourney.com) — prompt engineering для консистентных AI-images.

---

## Cross-references

- [`01_typography.md`](01_typography.md) — иконки как glyphs: variable font подход.
- [`02_color_theory.md`](02_color_theory.md) — цветовые icon states (default/hover/active).
- [`04_visual_hierarchy.md`](04_visual_hierarchy.md) — иконки как anchor points в scanning.
- [`06_design_principles.md`](06_design_principles.md) — recognition vs recall, affordances через icons.
- [`../05_design_systems/02_design_tokens.md`](../05_design_systems/02_design_tokens.md) — icon sizing/color tokens.
- [`../05_design_systems/05_theming_versioning.md`](../05_design_systems/05_theming_versioning.md) — адаптация icons под темы.
- [`../06_accessibility/03_keyboard_screenreader_aria.md`](../06_accessibility/03_keyboard_screenreader_aria.md) — aria-label для icons, decorative vs meaningful.
- [`../08_ai_era/02_prompt_engineering_for_design.md`](../08_ai_era/02_prompt_engineering_for_design.md) — AI-imagery prompts и pipeline.

---

## Changelog

- **2026-04-20** — создан как часть roadmap. Покрывает icon grid / stroke / optical alignment, 8 major libraries 2026 с decision matrix, photography vs illustration vs 3D, AI-imagery pitfalls, image performance.
