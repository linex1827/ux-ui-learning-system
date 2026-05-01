# 04 — Визуальная иерархия: инструменты, паттерны сканирования, тесты

## TL;DR

Иерархия — не «сделать h1 большим». Это система приоритетов, которую глаз воспринимает **до** чтения. Пять инструментов: size, weight, color, position, whitespace. Три паттерна сканирования: F (текстовый контент), Z (landing с 2–3 фокусами), layer cake (длинный список-заголовков). Один focal point на экран — максимум три с чёткой приоритизацией. Проверяй **squint-test** (прищурься — что первым видно) и **5-second test** (покажи на 5 сек, спроси «что это за продукт и что делать»). Density vs airiness выбирается **ролью** (dashboard плотный, landing воздушный). Тон бренда — не из illustration, а из иерархии: Apple премиум именно потому что один focal на экран.

---

## 1. Что такое визуальная иерархия — теория

**Визуальная иерархия** — порядок, в котором глаз пользователя сканирует элементы интерфейса. Задача дизайнера — сделать этот порядок совпадающим с информационной важностью (primary → secondary → tertiary).

Если иерархия не выстроена, пользователь:
- Теряется в **«серой массе»** однородных элементов.
- Читает линейно слева-направо-сверху-вниз (и устаёт на длинных страницах).
- Пропускает CTA, не находит next-step.
- Оценивает продукт как «сложный» и «непонятный» — даже если UX-flow правильный.

Backend-аналогия: иерархия ≈ structured logging с severity. Без уровней — wall of text. С уровнями — `ERROR` видно сразу, `DEBUG` можно пропустить.

**Два уровня иерархии:**
- **Visual** — через размер, цвет, позицию (то, про что этот файл).
- **Information** — через структуру контента (IA, nesting). См. [`../03_ux_design/01_information_architecture.md`](../03_ux_design/01_information_architecture.md).

Оба должны совпадать. Visual hierarchy, которая подсвечивает не главное — хуже, чем отсутствие иерархии.

---

## 2. Пять инструментов иерархии

### 2.1 Size (размер)

Самый мощный инструмент. Большее = важное. Работает до любого осознанного чтения.

**Практические отношения:**
- Headline vs body — минимум **1.5×**, лучше 2–3× для чёткой иерархии.
- Primary CTA vs secondary — 1.1–1.3× и/или отличается по другим параметрам.
- Key metric vs label — 2–4× (dashboards, analytics).

**Частая ошибка:** все h-теги близки по размеру (h1 32, h2 28, h3 24) — иерархия «почти есть, но не читается».

### 2.2 Weight (жирность)

Толщина штриха. Meta-instrument: работает даже при одинаковом размере.

**Weight scale типичного product UI:**

```
300 Light       — отключено, очень компактная мета-инфо (редко)
400 Regular     — body, default
500 Medium      — buttons, labels, navigation active
600 Semibold    — headings level 2-3, strong emphasis
700 Bold        — headings level 1, display
800-900 Black   — brand/display редко
```

**Правило:** в одной иерархии 2–3 weights. 5 разных весов — хаос.

### 2.3 Color (цвет)

Не только «яркое = важное». Цветовая иерархия включает:

| Параметр | Эффект |
|----------|--------|
| Saturation (насыщенность) | Насыщенные привлекают, серые уходят на задний план |
| Lightness (светлота) | Тёмное на светлом = высокий контраст = фокус |
| Hue (оттенок) | Красный/оранжевый «впереди», синий/серый «назад» |
| Accent color | Один brand-цвет выделяет primary actions |

**Практика:**
- Тело текста — нейтральный (grey 900 на white).
- Secondary — grey 600.
- Tertiary / captions — grey 500.
- Primary CTA — brand accent.
- Critical (destructive) — red 600.
- Success — green.
- Warning — amber.

**Не используй цвет как единственный signal** — (a) accessibility (color-blindness), (b) теряется на grayscale / печати. Дополняй icon, label, position.

См. детали в [`02_color_theory.md`](02_color_theory.md) и [`../06_accessibility/02_contrast_typography_a11y.md`](../06_accessibility/02_contrast_typography_a11y.md).

### 2.4 Position (позиция)

В western-культуре глаз начинает:
- С **левого верхнего** угла (top-left).
- На desktop — logo, main header.
- На landing — hero headline.
- На форме — first field.

**Принципы позиционного веса:**
1. Верх страницы > низ — читаемо первым.
2. Левая сторона > правая (LTR языки).
3. Центр — сильнее для 1 элемента (hero CTA).
4. Последний элемент запоминается (recency — важно для CTA в footer тоже).

**Above the fold** — первый экран без скролла. В 2025 fold условный (у всех разные экраны), но всё ещё важно: критичный контент не требует скролла на 1280×800.

### 2.5 Whitespace (воздух)

Пустое пространство вокруг элемента повышает его важность.

**Механизм:** глаз фиксируется на контрастном «острове» контента в пустоте (Gestalt closure + figure-ground).

**Пример — Apple homepage:**
- Продукт в центре.
- 40–60% вертикального воздуха вокруг.
- Минимум текста.
- Глаз не может **не смотреть** на продукт.

**Пример — Notion marketing:**
- Огромный hero-headline.
- 200–300px воздуха вокруг.
- Premium feeling.

См. [`03_layout_grids_spacing.md`](03_layout_grids_spacing.md) §11 (White space ratio).

### Сводная таблица «инструмент × контекст»

| Инструмент | Hero / Landing | Dashboard | Form | List / Table | Empty state |
|-----------|---------------|-----------|------|--------------|-------------|
| Size | 4–6× разница | 2× | 1.2× | 1.3× | 2× |
| Weight | 2–3 weights | 2 weights | 2 weights | 1–2 weights | 2 weights |
| Color | Accent heavy | Accent для metric | Accent для CTA | Muted, accent на status | Muted + 1 CTA |
| Position | Centered hero | Grid-based | Left-aligned | Top header | Centered |
| Whitespace | 50–70% | 20–30% | 40% | 20–25% | 60–70% |

---

## 3. Паттерны сканирования

### 3.1 F-pattern

Описан Jakob Nielsen (NN/g, 2006). Пользователь сканирует текст-heavy контент в форме буквы F:

```
████████████████████████  ← top bar (full sweep)
████████████████
██                       ← second sweep (shorter)
██
████████
██
██                       ← vertical scan down left
██
██
```

**Где проявляется:**
- Блоги, статьи, long-form documentation.
- Search results list.
- Email / inbox.

**Следствия для дизайна:**
- **Ключевая информация в первых 2–3 слова строки** (subject line, headline, bullet).
- **Scannable, не readable** — используй bullet list, bold key words, подзаголовки каждые 3–5 абзацев.
- **CTA или key metrics в левой части** карточки.

### 3.2 Z-pattern

Глаз сканирует по траектории Z — для marketing-страниц с 2–3 фокусами:

```
①─────────────→ ②
               ╱
              ╱
             ╱
            ╱
           ╱
          ╱
③←──────④
```

1. Top-left — logo / brand.
2. Top-right — primary action (Sign in, CTA).
3. Bottom-left — secondary content / image.
4. Bottom-right — secondary CTA.

**Где:** hero sections, CTA blocks, single-focus pages.

**Reverse Z** — в RTL languages (арабский, иврит) зеркально.

### 3.3 Layer cake

Для длинных, хорошо структурированных страниц (документация, legal, FAQ):

```
████████ Heading 1
░░░░░░░░░░░░░░░ content
░░░░░░░░░░░░░░░
████████ Heading 2
░░░░░░░░░░░░░░░ content
████████ Heading 3
░░░░░░░░░░░░░░░ content
```

Пользователь прыгает по заголовкам, читает только релевантный.

**Следствия:**
- Чёткий тип-контраст между headings и body (size + weight).
- TOC (table of contents) с anchor-links для быстрой навигации.
- Headings информативны, не cute («Configuration» > «Settings fun»).

### 3.4 Spotted pattern

Глаз «прыгает» от точки внимания к точке (картинка, button, status icon), игнорируя текст. Частый на:
- Social feeds (Instagram, Pinterest).
- E-commerce catalogs.
- Video-heavy landing pages.

**Следствие:** визуалы несут нагрузку, текст — метка. Headline короткий, CTA заметный.

### 3.5 Commitment pattern

Для flow-страниц (checkout, onboarding, wizard): пользователь фокусируется на одном элементе за раз, не сканирует.

**Следствие:** удали всё лишнее (top nav, footer, distractions), оставь одну задачу + кнопку Continue.

---

## 4. Focal point: один, максимум три

**Focal point** — самый заметный элемент на экране. Он должен быть:
- Один primary (безошибочно главный).
- Опционально 1–2 secondary (заметные, но явно менее важные).
- Остальное — background / supporting.

**Если focal point'ов 4+** — нет иерархии, глаз разбегается.

**Проверка:** сделай greyscale макета. Что первым бросается в глаза? Если 5 элементов одинаково кричат — нет иерархии.

**Способы создать focal point:**

| Техника | Пример |
|---------|--------|
| Большой размер | Hero headline 72px |
| Контрастный цвет | Orange CTA на монохром-макете |
| Изолированность | Элемент один в центре пустого пространства |
| Направление взгляда | Фотография человека смотрит на CTA |
| Motion / animation | Pulsing dot на notifications |
| Отличие формы | Круглая кнопка среди прямоугольников |

**Правило:** если два элемента одинаково сильны — один усиль, другой ослабь. Не оставляй parity.

---

## 5. Применение к типам экранов

### 5.1 Landing page

**Цель:** убедить за 5 секунд, что это релевантно.

```
┌───────────────────────────────┐
│  Logo          Nav    [Sign] │  ← nav (light, thin)
├───────────────────────────────┤
│                               │
│       EYEBROW LABEL           │  ← tertiary (12-14)
│       Huge Headline           │  ← primary focal (48-72)
│       Subtitle / value prop   │  ← secondary (18-22)
│                               │
│       [Primary CTA] [Second]  │  ← action pair
│                               │
│       ┌─────────────┐         │
│       │   Hero img  │         │
│       └─────────────┘         │
└───────────────────────────────┘
```

Focal point: **headline + primary CTA**. Всё остальное supporting.

### 5.2 Dashboard

**Цель:** дать обзор → drill down.

```
┌───────────────────────────────┐
│  [Overview] [Users] [Revenue] │  ← tabs (secondary)
├───────────────────────────────┤
│                               │
│  $24.3M      +12.4%           │  ← KPI focal (huge number + delta)
│  Revenue YTD                  │  ← label (caption)
│                               │
│  ┌─── chart ────────────────┐ │  ← secondary focal
│  │                          │ │
│  └──────────────────────────┘ │
│                               │
│  ┌──────┐ ┌──────┐ ┌──────┐  │  ← tertiary widgets
│  │ 234  │ │  89  │ │ 4.2  │  │
│  └──────┘ └──────┘ └──────┘  │
└───────────────────────────────┘
```

Focal: **главная KPI** (big number). Charts — secondary. Small metrics — tertiary. Density **высокая** (20–30% whitespace), но иерархия читается.

### 5.3 Form

**Цель:** последовательное заполнение, минимум cognitive load.

```
Title (semibold 24)
Description (regular 14, grey)

Label (medium 14)
[ Input                              ]
Helper text (regular 12, grey)

Label (required *)
[ Input                              ]

[ Submit primary ]  [ Cancel ]
```

Focal: **текущее активное поле** (border highlight + label). Остальные fields — supporting. CTA — secondary focal в конце.

**Принципы:**
- One column — не разбивать на 2 без веской причины.
- Labels сверху (быстрее сканируются).
- Required/errors — красным, но не кричать.
- Group by concept — разделители / headings между блоками.

### 5.4 List / Table view

**Цель:** быстро найти нужное в большом объёме.

```
┌───────────────────────────────────────┐
│ Search ⌕     Filter ⏷   Sort ⏷  +Add │  ← toolbar
├───────────────────────────────────────┤
│ Name ▲     Status   Owner    Updated  │  ← headers (caps small, weight)
├───────────────────────────────────────┤
│ Project A  ● Active  JD    2h ago     │  ← rows (regular)
│ Project B  ● Active  MK    Yesterday  │
│ Project C  ○ Paused  JD    3d ago     │
│ Project D  × Closed  AL    1w ago     │
└───────────────────────────────────────┘
```

Focal: **status колонка** (цвет/иконка) + **name**. Остальные колонки читаются после.

**Иерархия в row:**
- Primary: name (medium weight).
- Secondary: status (color + icon).
- Tertiary: owner, date (regular, grey).

**Density:** высокая (40–48px row). Alternating row backgrounds не нужны в 2025 — hover state справляется.

### 5.5 Detail / record view

**Цель:** показать все поля one item, позволить редактирование.

```
┌─── Breadcrumb ───────────────────┐
│ Projects / Project A             │  ← context nav
├──────────────────────────────────┤
│                                  │
│  Project A                       │  ← primary focal (h1)
│  ● Active · JD · 2h ago          │  ← meta row
│                                  │
│  [ Edit ] [ Delete ] ...         │  ← actions
│                                  │
├─ Tabs: Details · Activity · Files┤
│                                  │
│  Description                     │  ← section headings
│  Lorem ipsum dolor...            │
│                                  │
│  Team                            │
│  [Avatar] [Avatar] [Avatar]      │
└──────────────────────────────────┘
```

Focal: **record title**. Meta / actions — secondary. Sections разделены через headings + padding.

---

## 6. Информационный шум vs density

**Шум** — элементы, не несущие смысла, но конкурирующие за внимание.

**Источники шума:**
1. Декоративные иконки на каждой метке.
2. Тяжёлые borders и dividers.
3. Многоуровневые тени.
4. Gradients/patterns на фоне.
5. Hover-эффекты на не-interactive элементах.
6. Animation где не нужно.
7. «Secondary» кнопки того же веса, что primary.

**Density** — плотная, но осмысленная упаковка.

**Как отличить:** если убрать элемент и всё остаётся понятно — это шум. Если теряется smithсла — это density.

**Линейная шкала:**

```
Sparse ←──────────────────────→ Dense
Apple landing      SaaS app     Bloomberg terminal
(focal driven)   (balanced)    (expert dense)
```

**Выбор density определяется аудиторией:**
- Consumer / first-time user → sparse (не пугаем).
- Power user (daily use) → dense (экономия кликов).
- Expert / professional → very dense (Excel-like).

**Никогда** sparse для power-user интерфейса — раздражает за неделю.

---

## 7. Contrast vs emphasis — баланс

**Contrast** — различие между элементом и его окружением.
**Emphasis** — подчёркивание одного элемента через инструменты иерархии.

**Парадокс:** если всё emphasized, ничего не emphasized.

**Правило 10/30/60:**
- 60% — neutral / supporting (grey, small, regular).
- 30% — secondary (medium, brand tint).
- 10% — primary / accent (bold, full color).

Нарушение: 60% accent → глаз перегорает, emphasis теряется.

**Пример landing (хороший):**
- 60% — белое пространство + тело текста.
- 30% — заголовки + images.
- 10% — primary CTA button (brand red).

**Пример landing (плохой):**
- 10% — плотный текст.
- 80% — bright gradient, floating decorations.
- 10% — CTA, который теряется среди decorations.

---

## 8. Тесты иерархии

### 8.1 Squint test

Прищурься так, чтобы макет стал размытым. Что первым видишь? Это focal point. Совпадает с intended? Хорошо. Нет — перестраивай.

**Цифровой вариант:** Figma plugin `A11y — Color Contrast` + blur 10–15px. Или PNG → Photoshop → Gaussian Blur 10px.

### 8.2 5-second test

Покажи макет на 5 секунд, потом скрой. Спроси:
- «Что это за продукт?»
- «Что тут можно делать?»
- «Что запомнилось?»

Если ответы совпадают с intended — иерархия работает. Если нет — headline / CTA / primary focal не прочитались.

**Инструменты:**
- [UsabilityHub](https://usabilityhub.com) / [Lyssna](https://www.lyssna.com) — dedicated 5-sec test.
- Maze — часть testing suite.
- DIY — покажи коллеге, засеки время.

### 8.3 First-click test

Покажи задачу («Как вы бы нашли настройки API-ключей?») — где первым кликнут? Если на правильный элемент — иерархия + IA в порядке. Если на «ближайший похожий» — false affordance.

### 8.4 Greyscale test

Удали цвет (CSS `filter: grayscale(100%)`). Иерархия всё ещё работает? Если нет — опирался только на цвет, что ломается у colorblind users.

### 8.5 Eye-tracking (senior+)

Реальный tracking (Tobii, GazeRecorder, WebGazer) — где смотрят пользователи. Дорого, но даёт ground truth. Типично только в research-heavy компаниях / UX labs.

### 8.6 Printer test

Распечатай на принтере. Если на бумаге macет не читается (иерархия пропала) — ты полагался на цвет/hover/motion вместо структуры.

---

## 9. Тон бренда через иерархию

**Premium** (Apple, Linear, Stripe):
- Один focal point на экран.
- 50–70% whitespace.
- Sparse typography scale (2–3 размера).
- Тонкие weights, нейтральные цвета.
- Минимум accent colors.

**Friendly / consumer** (Notion, Figma, Slack):
- 2–3 focal points.
- Medium density.
- Bold weights для headings.
- Warm accent colors, иллюстрации.
- Эмодзи, playful illustrations.

**Enterprise / serious** (Salesforce, SAP, Jira):
- Dense layouts.
- Function-over-form (меньше whitespace).
- Blue / neutral palette.
- Много inline controls.

**Editorial** (NYT, The New Yorker, Medium):
- Serif headlines huge.
- Long-form measure optimized.
- Layer cake heading structure.
- Sparse visual chrome (minimum buttons/UI).

**Brutalist / anti-design** (Are.na, Gumroad 2024):
- Deliberate «ugly» — system fonts, dense info.
- Low hierarchy — всё равнозначно.
- Reaction against slick SaaS uniformity.

См. [`06_design_principles.md`](06_design_principles.md) §8 (Brutalism/neomorphism).

---

## 10. Scanability: микро-принципы

**Chunking:**
- Группируй связанное через proximity (gap 8) vs 24 между группами.
- Заголовки каждые 3–5 абзацев.
- Bullet-lists вместо walls of text.

**Anchor points:**
- Цветные status dots.
- Avatars для имён.
- Icons рядом с labels.
- Bold key terms внутри параграфа.

**Progressive disclosure:**
- Skeleton summary → expand details.
- Accordion / collapsible sections.
- «Show more» после 3–5 rows.

**Primary/secondary action clarity:**
- Primary — solid filled, brand color.
- Secondary — outlined или ghost.
- Tertiary — text-only.

Никогда два одинаково сильных CTA рядом.

---

## 11. ASCII-сравнение: плохая и хорошая иерархия

### Плохо (без иерархии)

```
Welcome to Dashboard
You have 24 new items
Last login: 2h ago

[Go to settings]    [View activity]    [Create new]
[Export data]    [Import]   [Help]

Recent items:
Project A       Active      Updated
Project B       Active      Updated
Project C       Paused      Updated
```

- Всё одинаковый вес/размер.
- 6 CTAs одинаковой силы.
- Нет «где я / что важно».

### Хорошо (есть иерархия)

```
WELCOME BACK, ALEX                                 ← eyebrow (caps sm, grey)

You have 24 new items                              ← h1 (bold 32)
Last login 2h ago                                  ← meta (regular 14 grey)

    [ +  Create new project ]                       ← primary CTA (large, brand)
    View activity · Settings                        ← secondary (text link)

───────────────────────────────────────
RECENT ITEMS                                        ← section heading (caps sm)

● Project A      Active       2h ago
● Project B      Active       Yesterday
○ Project C      Paused       3d ago
```

- Чёткий primary focal (h1).
- Один dominant CTA.
- Tertiary навигация ослаблена.
- Section разделён горизонтальной структурой.
- Status dots выделяют анкер-колонку.

---

## 12. Tools

**Figma plugins:**
- `Contrast` / `Stark` — контраст-чекинг (влияет на иерархию через цвет).
- `Low-Fi Wireframe Kit` — greyscale тест быстро.
- `Mockuuups` / `Clay Mockups` — проверить иерархию в context (device mockup).

**Browser / web:**
- Chrome DevTools — Accessibility panel → Hierarchy (heading outline).
- [HeadingsMap](https://chrome.google.com/webstore/detail/headingsmap/) — extension для проверки h1–h6 outline.
- Figma Dev Mode — видно weight/size для каждого элемента.

**Testing:**
- [Lyssna / UsabilityHub](https://www.lyssna.com) — 5-sec, first-click.
- [Maze](https://maze.co) — unmoderated usability.
- [Hotjar / FullStory](https://www.hotjar.com) — heatmaps на реальных пользователях.

**Reference:**
- [Mobbin](https://mobbin.com) — тысячи screens с явной иерархией.
- [Land-book](https://land-book.com) — landing patterns.
- [Page Flows](https://pageflows.com) — длинные скриншоты.

---

## 13. Red flags / частые ошибки

1. **h1, h2, h3 близки по размеру** (32, 28, 24) — иерархия размыта.
2. **Все CTAs filled + brand color** — primary теряется.
3. **Icons на каждом label** — шум, не помогает.
4. **Alternating row colors + border + hover + shadow** — stacking сигналов.
5. **Primary CTA в footer** — пользователь не доходит.
6. **Emphasis через italic + bold + color + underline** одновременно — overkill.
7. **«Important notice»** в teal box — пользователь воспринимает как decoration, не notification.
8. **6+ tertiary links в header** — рассеивание focus.
9. **Tooltip как primary channel** — спрятанная критичная инфа.
10. **Identical-size cards** без внутренней иерархии — не понять что главное.
11. **Modal без focal hierarchy** — все 5 кнопок одинаковые.
12. **Empty state без CTA** — тупик.
13. **Disabled-looking primary** (grey background) — выглядит как inactive.
14. **Section headings уровень h4 для major sections** — визуальный downgrade.
15. **Navigation bold/large vs content regular/small** — внимание на nav, не на task.
16. **10+ colors в статусах** — нет приоритета, нужен semantic map (success/warning/error/info).
17. **«Best of all worlds» — и premium и dense** — compromise = mediocre.
18. **Text-heavy hero** (200+ слов) — 5-sec test проваливается.
19. **Все fields required** — иерархия «что важно заполнить» потеряна.
20. **Decorative graphics крупнее content** — глаз идёт к картинке, не к headline.

---

## 14. Practical workflow для нового экрана

1. **Определи primary task** — что делает пользователь на этом экране (одна фраза).
2. **Pick focal point** — один элемент, который должен привлечь внимание first.
3. **Black-white wireframe** — сначала без цвета, только size/weight/position.
4. **Squint test** на wireframe — focal виден? Если нет, меняй.
5. **Add type hierarchy** — h1 / h2 / body / caption из scale (см. [`01_typography.md`](01_typography.md)).
6. **Spacing/proximity** — группируй связанное, разделяй независимое.
7. **Add color layer** — accent для CTA, neutral для body, semantic для статусов.
8. **Greyscale test** — иерархия читается без цвета.
9. **5-second test** — коллеге: что запомнилось / что можно сделать.
10. **Review tap targets / a11y** — иерархия работает и для keyboard nav.

---

## 15. Cheat sheet: сравнения hierarchy patterns

| Экран | Focal count | Scan pattern | Density | Primary tool |
|-------|------------|-------------|---------|--------------|
| Landing hero | 1 (headline+CTA) | Z | Sparse (60%+ space) | Size |
| Blog article | 1 (title) | F | Medium | Typography scale |
| Dashboard | 1–3 (KPIs) | Grid/Z | High-medium (30%) | Size + color |
| Form | 1 (current field) | Linear | Medium | Position + focus state |
| Table/list | Header + status | F | High (20%) | Color + weight on status |
| Detail record | 1 (title) | F with tabs | Medium-high | Headings + breadcrumb |
| Empty state | 1 (CTA) | Centered | Sparse | Position + illustration |
| Modal | 1 (primary action) | Linear | Medium | Button hierarchy |
| Settings page | Layer cake | Layer cake | Medium | Headings |
| Feed / social | Many (cards) | Spotted | Low-medium | Imagery, card hierarchy |

---

## 16. Further reading

- [NN/g — Visual Hierarchy & Scanning Patterns](https://www.nngroup.com/articles/visual-hierarchy-ux-definition/) — canonical reference от Nielsen Norman Group.
- [NN/g — F-Pattern Original Research](https://www.nngroup.com/articles/f-shaped-pattern-reading-web-content/) — 2006 eye-tracking исследование + updates.
- [Refactoring UI (Adam Wathan, Steve Schoger)](https://refactoringui.com) — книга, секции про hierarchy, emphasis, color.
- [Don't Make Me Think (Steve Krug)](https://sensible.com/dont-make-me-think/) — classic про scanability и attention.
- [Smashing Magazine — Designing For Attention](https://www.smashingmagazine.com/2024/01/designing-attention/) — современные исследования.
- [Laws of UX — Hick's Law, Miller's Law, Fitts's Law](https://lawsofux.com) — принципы, связанные с иерархией.
- [Material 3 — Emphasis](https://m3.material.io/foundations/content-design/style-guide/ux-writing-best-practices) — Material гайды по emphasis.
- [Universal Principles of Design (Lidwell, Holden, Butler)](https://rockpt.com/book/universal-principles-of-design/) — 125 принципов, включая hierarchy, focal point, figure-ground.

---

## Cross-references

- [`01_typography.md`](01_typography.md) — type hierarchy как основной инструмент.
- [`02_color_theory.md`](02_color_theory.md) — color как emphasis.
- [`03_layout_grids_spacing.md`](03_layout_grids_spacing.md) — position, whitespace в layout.
- [`06_design_principles.md`](06_design_principles.md) — CRAP (Contrast), общие принципы.
- [`../01_foundation/03_laws_of_ux.md`](../01_foundation/03_laws_of_ux.md) — Hick's, Fitts's, Miller's — законы, влияющие на иерархию.
- [`../01_foundation/05_visual_perception_gestalt.md`](../01_foundation/05_visual_perception_gestalt.md) — figure-ground, similarity, proximity.
- [`../06_accessibility/02_contrast_typography_a11y.md`](../06_accessibility/02_contrast_typography_a11y.md) — иерархия для screen readers (semantic).
- [`../03_ux_design/01_information_architecture.md`](../03_ux_design/01_information_architecture.md) — информационная иерархия (IA).

---

## Changelog

- **2026-04-20** — создан как часть roadmap. Покрывает 5 инструментов иерархии, F/Z/layer-cake паттерны, focal points, применения к screen-types, squint/5-sec тесты, density vs noise, тон бренда.
