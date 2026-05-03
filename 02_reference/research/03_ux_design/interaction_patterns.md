# 04 — Interaction Patterns: общие UI-паттерны и микро-взаимодействия

## TL;DR

UI-паттерны — переиспользуемые решения распространённых задач взаимодействия (modal, drawer, tabs, accordion, stepper и т.д.). Не выбираешь паттерн «потому что красиво» — выбираешь по задаче (Jakob's Law: соответствие конвенциям). Микровзаимодействия (Dan Saffer) состоят из 4 частей: trigger / rules / feedback / loops & modes. Ключевые источники истины — Material Design 3, Apple HIG, NN/g articles, библиотеки ui-patterns.com и Mobbin (real-world examples). Антипаттерн: своя «уникальная» интерпретация модала вместо стандартного — пользователь теряется.

---

## 1. Зачем паттерны и почему backend-инстинкт «давайте сделаем по-своему» — ловушка

Backend-инженер часто спрашивает: «А почему модал, а не drawer?» — и ответ обычно «так принято». Звучит слабо, но это **Jakob's Nielsen Law**: пользователи проводят большую часть времени на других сайтах, ваш сайт работает по их ожиданиям.

Паттерны не отнимают креатив — они освобождают его. Решение «modal vs drawer vs page» — рутинное, не требующее «изобретать». Креатив тратишь на **что внутри**, не на форму обёртки.

```
┌──────────────────────────────────────────────────────────┐
│ ТРИ ПРИНЦИПА ВЫБОРА UI-ПАТТЕРНА                            │
│                                                            │
│ 1. CONVENTIONS first (Jakob's Law)                         │
│    Стандартный паттерн → нулевая когнитивная нагрузка     │
│                                                            │
│ 2. CONTEXT determines exact pattern                        │
│    Modal — для blocking, drawer — для secondary, etc.     │
│                                                            │
│ 3. PLATFORM-NATIVE wins on platform                        │
│    iOS → HIG, Android → Material, Web → web conventions   │
└──────────────────────────────────────────────────────────┘
```

**Когда нарушать паттерн:** только если у вас real-world evidence что стандартный не работает в вашем контексте, ИЛИ задача realy unique. И тогда документируешь decision в design system.

---

## 2. Источники паттернов

| Источник | Что | Когда смотреть |
|----------|-----|----------------|
| **Material Design 3** | Google's spec для Android + web | Default для Android, Web-app |
| **Apple HIG** | Apple Human Interface Guidelines | iOS, iPadOS, macOS, watchOS, visionOS |
| **Microsoft Fluent 2** | Windows + Office spec | Windows desktop, B2B |
| **W3C ARIA APG** | Web Accessibility Initiative patterns | Любая web-разработка с a11y |
| **NN/g articles** | Research-based articles по паттернам | Когда нужно «почему» |
| **ui-patterns.com** | Каталог паттернов с примерами | Browse по задаче |
| **Mobbin** | Скриншоты real apps по паттернам | Что делают конкуренты сейчас |
| **Page Flows** | Видео flows known products | Как соединяются паттерны во flow |
| **Refactoring UI (Steve Schoger)** | Visual patterns с advice | Когда tactically dive in visual |
| **Tailwind UI / Untitled UI** | Готовые компоненты | Reference + кастомизация |

Регулярно проверяй источники — паттерны меняются (см. падение «hamburger menu on desktop», уход «carousel» из best-practices).

---

## 3. Common UI patterns: каталог решений по задачам

Паттерны группируем по решаемой задаче, не по форме.

```
┌──────────────────────────────────────────────────────────┐
│ ЗАДАЧА → ПАТТЕРНЫ                                          │
│                                                            │
│ DISPLAY EXTRA INFORMATION                                  │
│   • Tooltip (hover, краткое)                              │
│   • Popover (clicked, средне)                             │
│   • Modal/Dialog (blocking, важное)                       │
│   • Drawer/Sidebar (non-blocking, контекстное)            │
│   • Toast/Snackbar (временное notification)               │
│   • Inline help (рядом с элементом)                       │
│                                                            │
│ ORGANIZE SECTIONS                                          │
│   • Tabs (2–7 равноправных)                              │
│   • Accordion (последовательное раскрытие)                │
│   • Stepper (multi-step process)                         │
│   • Carousel (ограниченное место для сравнимых items)     │
│   • Disclosure / Show more (опциональное расширение)      │
│                                                            │
│ NAVIGATE LARGE DATA                                        │
│   • Pagination (контролируемая навигация)                 │
│   • Infinite scroll (continuous discovery)                │
│   • Load more button (явный triggered)                    │
│   • Virtual scroll (10K+ items)                          │
│                                                            │
│ SEARCH & FILTER                                            │
│   • Search bar with autosuggest                          │
│   • Faceted filters (sidebar)                            │
│   • Filter chips (active filters)                        │
│   • Sort dropdown                                        │
│                                                            │
│ INPUT & SELECTION                                          │
│   • Text field, textarea                                 │
│   • Dropdown, autocomplete                               │
│   • Radio, checkbox, toggle                              │
│   • Date / time picker                                   │
│   • Slider, stepper number                               │
│   • File upload, drag-and-drop                           │
│   (См. 05_forms_inputs.md)                               │
│                                                            │
│ CONFIRMATION & FEEDBACK                                    │
│   • Confirmation dialog (destructive)                     │
│   • Inline validation                                     │
│   • Success/Error toast                                  │
│   • Empty/Error/Loading states                           │
│   (См. 06_empty_error_loading_states.md)                  │
└──────────────────────────────────────────────────────────┘
```

---

## 4. Modals и dialogs: blocking interaction

**Modal** (он же dialog) — overlay блокирующий доступ к остальному UI до решения.

**Когда:**
- Destructive action (delete, sign out) — confirmation dialog
- Critical information requires acknowledgement
- Self-contained task (create new item, share)
- Single-task focus needed

**Когда НЕ:**
- Просто показать инфо — Popover или новая страница
- Сложная многоэтапная задача — отдельная страница / wizard
- На mobile — drawer или full-screen лучше
- Навязчивые маркетинговые «подпишись» — антипаттерн

**Спец видов:**
- **Alert dialog** — критическая информация / confirm (3 кнопки max)
- **Form dialog** — short form внутри modal (login, share)
- **Full-screen dialog** — на mobile часто заменяет regular modal

**Best practices:**
- **Trigger reason explicit** — не открывать модал «случайно» на скролле
- **Close** — `X` top-right, кнопка `Cancel`, click outside, Esc key — все три
- **Focus trap** — Tab остаётся внутри модала
- **Restore focus** — после закрытия фокус возвращается на trigger
- **Backdrop dim** — chiaroscuro показывает blocking
- **Не открывать modal из modal** (anti-pattern; если нужно — заменяй stack-paradigm)
- **Mobile: bottom sheet** часто лучше regular modal
- **A11y: role="dialog", aria-labelledby, aria-modal="true"**

**Confirmation dialog wording:**
- Title: вопрос с глаголом действия (`Delete this item?`)
- Body: последствия (`This action cannot be undone.`)
- Кнопки: глаголы действий, не Yes/No (`Delete`, `Cancel`)
- Destructive button: красный/danger color
- Cancel = default focus (safe by default)

---

## 5. Drawers / sidebars: non-blocking secondary UI

**Drawer** (sidebar, side panel) — выезжающая сбоку панель, не блокирует main content.

**Когда:**
- Secondary content (filters, navigation, details panel)
- Sustained interaction (открыта пока работаешь)
- Mobile navigation (hamburger drawer)
- Editing item without leaving list (master-detail pattern)

**Drawer vs Modal:**
| | Modal | Drawer |
|---|---|---|
| Блокирует main UI? | Да | Нет (или partially) |
| Когда | Critical / atomic | Contextual / sustained |
| Размер | Compact, центр | Растянут вертикально, сбоку |
| Mobile | Bottom sheet | Полноэкранный или drawer |

**Виды:**
- **Persistent drawer** (always visible) — desktop file manager, IDE
- **Push drawer** — раздвигает main content
- **Overlay drawer** — поверх content (blocking)
- **Mini drawer** (collapsed) — иконки только

**Best practices:**
- **Запоминай состояние** (open/closed между сессиями)
- **Resize handle** если ширина важна (ide-style)
- **Mobile: full-width drawer** или bottom sheet
- **Close affordance**: X, Esc, click outside (для overlay)

---

## 6. Tooltips и popovers

**Tooltip** — короткая подсказка при hover/focus, всегда supplementary.

**Правила:**
- ≤2 строки текста
- Не для critical info (на mobile нет hover)
- Появляется через 500мс delay (избежать noise)
- Исчезает при mouse-leave или Esc
- A11y: `aria-describedby`, появляется на focus тоже

**Popover** — clicked dropdown с rich content (не tooltip).

**Когда popover:**
- Дополнительные actions (overflow menu)
- Краткое form (date picker)
- Profile preview, notifications

**Best practices popover:**
- Click trigger (не hover)
- Anchor к trigger с arrow/caret
- Close: click outside / Esc / explicit close
- A11y: `aria-haspopup`, `role="dialog"`

**Антипаттерны:**
- Tooltip с критичной info — пользователь не увидит
- Popover вместо modal для сложного действия
- Tooltip на disabled element (часто не работает в браузерах) — оборачивай wrapper'ом

---

## 7. Accordion: постепенное раскрытие

**Accordion** — список секций, каждая раскрывается по клику.

**Когда:**
- Длинный текст, который пользователь читает выборочно (FAQ)
- Settings группы (collapsible sections)
- Mobile-навигация (раскрывающиеся подменю)
- Сравнение (показать details одного item)

**Когда НЕ:**
- ≤4 секции с коротким контентом — лучше показать всё
- Когда важно видеть все одновременно
- Когда быстрый scan важнее, чем экономия места

**Single vs Multi-expand:**
- **Single** (только одна секция открыта одновременно) — для exclusive контента, FAQ
- **Multi** (несколько одновременно) — для settings, навигации

**Best practices:**
- Heading с **affordance** (chevron или плюс/минус)
- Animate (200–300мс) — без animation выглядит «прыжок»
- Default state — открыто или закрыто consistent
- Keyboard support: Enter/Space toggle, arrow keys между secciones (per ARIA APG)
- A11y: `aria-expanded`, `aria-controls`

**Антипаттерны:**
- Accordion на desktop с большим экраном — пустота вокруг
- Accordion внутри accordion — confusing
- Раскрытие по hover — нестабильно

---

## 8. Tabs: переключение между равноправными views

**Tabs** — горизонтальный/вертикальный набор переключателей с active state.

**Когда:**
- 2–7 равноправных views одного объекта (Profile / Activity / Settings)
- Когда пользователь переключается часто
- Когда содержимое compact в каждом tab

**Когда НЕ:**
- 1 tab — бессмысленно
- 8+ tabs — переходи в sidebar nav или dropdown
- Если tabs представляют steps процесса — это stepper, не tabs
- Если это primary navigation — это nav, не tabs

**Виды:**
- **Underline tabs** (Material default)
- **Boxed tabs** (Bootstrap-style)
- **Pill tabs** (rounded, segmented control style)
- **Vertical tabs** (settings sidebar pattern)

**Best practices:**
- Active state visually clear (color + underline + bold)
- Default tab — first or most used
- Keyboard: Arrow keys между tabs, Tab → tab content
- URL — каждый tab ideally имеет URL (deep linkable)
- Lazy load — content tab по requested

**Антипаттерны:**
- Tabs со scrollable content внутри — confusing scroll
- Tabs с разной по сути informaion — пользователь не понимает «где»
- Tabs изменяющие main flow — лучше step или page

---

## 9. Stepper / wizard: multi-step process

**Stepper** — индикатор и контроль multi-step процесса.

**Когда:**
- 3–7 шагов sequential процесса (signup, checkout, configuration)
- Каждый шаг зависит от предыдущего
- Шаг = логически отдельная единица

**Виды:**
- **Linear** (back/next, нельзя skip)
- **Non-linear** (можно прыгать между шагами)
- **Numbered** (1, 2, 3)
- **Named** («Account», «Address», «Payment»)
- **Progress bar** (минималистичная alternative)

**Best practices:**
- Show all steps upfront (даёт perception of progress)
- Indicate current + completed + remaining
- Can go back without losing data
- Validate per step OR at end (не оба — confusing)
- Save partial state (refresh не сбрасывает)
- Mobile — vertical stepper или compact horizontal

**Антипаттерны:**
- 10+ шагов — переразбей или auto-save и continue later
- Сложные validations across steps — теряется контекст
- Скрытие back-кнопки «чтобы не сбежал» — фрустрация

---

## 10. Carousel / slider: ограниченное место для compared items

**Carousel** — горизонтальный слайдер с серией items.

**Когда CAREFULLY:**
- Hero slider на homepage — почти всегда **антипаттерн** (NN/g research: пользователи не interact)
- Сравнение items одного типа (продукты, фотографии)
- Limited space, но важно показать несколько

**Если используешь — best practices:**
- Показывать индикаторы (dots / numbers)
- Manual control (autoplay raro полезен)
- Pause on hover/focus
- Keyboard support (arrow keys)
- Swipeable on touch
- A11y: `aria-roledescription="carousel"`, slide labels
- Не более 5–7 items (после теряется ориентация)

**Lо-pro alternative:** horizontal scroll с native-momentum (mobile-friendly), без carousel-controls.

**Антипаттерн classic:** carousel на homepage с 5 баннерами и autoplay 3sec. Рекламщики любят, пользователи игнорируют.

---

## 11. Infinite scroll vs pagination vs "Load more"

Один из самых дискутируемых выборов. Зависит от content.

```
┌──────────────────────────────────────────────────────────┐
│ КОГДА ЧТО                                                  │
│                                                            │
│ INFINITE SCROLL                                            │
│   ✓ Discovery контент (feed, social, exploration)         │
│   ✓ Mobile-first                                          │
│   ✗ Goal-oriented (search results где нужно сравнивать)   │
│   ✗ Footer недостижим                                     │
│   ✗ Position не сохраняется при back                      │
│                                                            │
│ PAGINATION                                                 │
│   ✓ Поиск, browse каталога                                │
│   ✓ Когда количество результатов матерится                │
│   ✓ Когда back-navigation важна                           │
│   ✓ SEO-friendly                                          │
│   ✗ Discovery, social feeds                               │
│                                                            │
│ "LOAD MORE" BUTTON                                         │
│   ✓ Compromise: control + continuity                      │
│   ✓ Footer достижим                                       │
│   ✓ Position сохраняется при back                         │
│   ✓ Hybrid с infinite (load more after N pages)           │
└──────────────────────────────────────────────────────────┘
```

**Infinite scroll problems:**
- Footer недостижим (контракт `terms`, `support` теряется)
- Performance degradation (DOM растёт)
- Невозможно «вернуться к 124-му item»
- Скевомерфные браузеры теряют scroll position при back

**Pagination best practices:**
- Show total count если возможно
- First / Last buttons если страниц >10
- URL пагинация (`?page=3`) — back/forward работает
- Default 20–50 items per page

**Hybrid:** infinite scroll первые 2–3 страницы, потом «Load more» — best of both для discovery с control.

---

## 12. Search bar pattern

Простой паттерн, но критичен. Чек-лист «правильного» search:

- **Always visible** или max 1 click reach
- **Lupa-icon на input** не меньше 16×16
- **Placeholder** с подсказкой (`Search products...`, не просто `Search`)
- **Clear button** (X внутри input) когда есть текст
- **Min input length 27 chars** (NN/g)
- **Submit on Enter** (всегда)
- **Autosuggest** (300мс debounce)
- **Recent searches** (если authenticated)
- **Voice input** (mobile)
- **Loading indicator** при slow search
- **Zero-results UX** (см. `06_empty_error_loading_states.md`)
- **Search-as-you-type** только если результаты <100мс
- **Keyboard nav** в autosuggest (arrow + Enter)

См. также §7 в [`01_information_architecture.md`](01_information_architecture.md).

### 12.1 Filter & Sort паттерны: Baymard 2025 benchmark

Baymard Institute изучил 3,200+ дизайнов product list / filter / sort на 240+ leading сайтах и distilled в 83 guidelines. Ключевые findings — **non-compliance rates** на лидерах рынка:

| Что | % сайтов с проблемой | Impact |
|---|---|---|
| Не предоставляют все 4 essential sort types | **64%** | Critical |
| Lack 5 essential filter types | 51% | Critical |
| Нельзя комбинировать значения одного filter type («red OR blue») | 14% | Major |
| Не показывают applied filters в overview chips | 20% | Major |
| Mobile sites с «poor»/«mediocre» Product List UX | **78%** | — |
| Desktop sites с «poor»/«mediocre» Product List UX | 58% | — |

**4 essential sort types** (must-have, в этом порядке):

1. **Featured / Relevance** (default) — algorithm-driven, hides «cold start» problem.
2. **Price** — **only sort which always bidirectional**. Users сортируют:
   - low→high — budget-driven shopping
   - high→low — либо headroom, либо **proxy для quality** (pricing perception bias)
3. **Newest** — для frequent visitors, fashion, electronics.
4. **Rating / Reviews** — most-popular, social proof.

Если пропущен один из 4 — пользователь не может efficient browse. Если все 4 есть, но Price unidirectional — теряешь high-intent buyers.

**5 essential filter types** (зависит от vertical, но baseline):
1. **Category / type** (always)
2. **Price range** (always — slider или bracket)
3. **Brand / source** (если applicable)
4. **Rating** (4+ stars, 3+ stars)
5. **Vertical-specific** (size для apparel, dates для travel, location для housing)

**Filter UI patterns:**
- **Sidebar (desktop)** — default. ≥5 filters → collapse в accordion sections с count.
- **Top-bar horizontal** — для 3-5 filters, breaks при 8+ (см. Baymard «Be Careful with Horizontal Filtering Toolbars»).
- **Drawer (mobile)** — slide-in от right, full-height, sticky «Apply» footer.
- **Bottom sheet (mobile)** — для 1-2 filter, иначе drawer.
- **Filter chips** — applied filters сверху results, click → remove individual.

**Applied filters overview** (20% сайтов fail):
- Chips сверху results: `[Price: $50-200 ✕] [Color: Red ✕] [Size: M ✕]`
- «Clear all» link справа
- Если фильтров >7 chips — collapse в «5 filters applied» с modal expand.

**Faceted filtering** (advanced):
- Real-time count update («Red (47), Blue (23)») при добавлении других фильтров.
- Disable filters с zero results или show «(0)» — но не hide (frustrating).

См. [`../02_ux_research/baymard_institute_2026.md`](../02_ux_research/baymard_institute_2026.md) §4.3 для полного benchmark и §6.2 для travel-specific filter checklist (15 must-comply guidelines).

---

## 13. Microinteractions: Dan Saffer framework

Микровзаимодействие — небольшое interaction, выполняющее одну задачу. Лайк, toggle, search, send. Дэн Саффер в книге «Microinteractions» (2013) предложил 4-частный фреймворк:

```
┌──────────────────────────────────────────────────────────┐
│ MICROINTERACTION = 4 PARTS (Dan Saffer)                    │
│                                                            │
│ 1. TRIGGER                                                │
│    Что запускает: user-initiated (click, type) или        │
│    system (notification, time elapsed)                    │
│                                                            │
│ 2. RULES                                                  │
│    Что произойдёт: validation, conditions, transformations│
│                                                            │
│ 3. FEEDBACK                                               │
│    Что пользователь видит/слышит/чувствует:               │
│    visual / audio / haptic / state change                 │
│                                                            │
│ 4. LOOPS & MODES                                          │
│    Что происходит со временем: повторение, состояния,    │
│    deviation от norm                                      │
└──────────────────────────────────────────────────────────┘
```

**Пример:** like-кнопка
- **Trigger:** click на heart icon
- **Rules:** if not liked → like + increment count; if liked → unlike + decrement
- **Feedback:** color change (grey → red), small pop animation, count update
- **Loops:** disable animation если spam-clicks; show «liked by» if hover; aggregate в notification

**Хорошие микровзаимодействия:**
- Незаметны (не отвлекают)
- Информативны (понятно что произошло)
- Эмоционально приятны (delight без overdoing)
- Consistent (одинаковые triggers → одинаковые feedback)
- A11y (visible-only feedback ломает screen reader users)

**Антипаттерны:**
- Анимация ради анимации (3 секунды confetti на каждый click — шум)
- Только color change без других signals (color-blind users)
- Лишние haptics (агрессивный vibration на каждое касание)

**Tooling для micro-interaction prototype:**
- Figma Smart Animate (basic)
- Figma Variables + transitions (medium)
- Framer (full)
- ProtoPie (rich)
- After Effects + Lottie (production-ready animation)
- Rive (interactive animation)

См. [`../07_design_tools/motion_rive_lottie.md`](../07_design_tools/motion_rive_lottie.md).

---

## 14. Material Design 3 и Apple HIG: что брать, что игнорировать

Эти два документа — фундаменты для платформенно-нативного дизайна.

### Material Design 3 (M3)

**Используется:**
- Android apps (default)
- Web-apps когда не приоритезируете iOS feel
- Google products (Workspace, Pixel)

**Полезное:**
- Color system (HSL-based, dynamic theming)
- Elevation система (shadow + tint)
- Motion principles (durations, easings)
- Component spec (по любому component список states + a11y)
- Typography scale (display, headline, title, body, label)

**Что брать в проект независимо от платформы:**
- 8dp spacing system
- Type scale logic
- Color role concepts (primary / secondary / tertiary / error)
- A11y baseline (touch target 48dp)

**URL:** [https://m3.material.io](https://m3.material.io)

### Apple HIG

**Используется:**
- iOS / iPadOS / macOS / watchOS / visionOS apps (mandatory if shipping to App Store seriously)
- Web с iOS-feel (rare)

**Полезное:**
- iOS native components (segmented control, action sheet, navigation bar)
- SF Symbols icon library
- Typography (SF Pro)
- Touch targets (44pt min)
- Haptic guidelines
- Accessibility (deep, лучшее в индустрии)

**URL:** [https://developer.apple.com/design/human-interface-guidelines/](https://developer.apple.com/design/human-interface-guidelines/)

### Когда mix paradigms

**Web app:** обычно собственная DS, не MD/HIG напрямую. Но ориентируешься на web conventions, которые часто следуют принципам MD.

**Cross-platform:** не используй MD на iOS native — выглядит «чужеродно». Adopt HIG для iOS, MD для Android, single brand layer сверху.

**Hybrid (React Native, Flutter):** часто MD-вариант для обеих платформ или DS-driven approach без direct following.

См. [`../12_specializations_and_components/mobile_ios_material.md`](../12_specializations_and_components/mobile_ios_material.md).

---

## 15. Pattern libraries и reference sources

### ui-patterns.com

Старый (с 2007), но всё ещё ценен. Каталог паттернов с описанием problem → solution → examples.

**Использование:**
- Browse by problem (как сделать pagination?)
- See examples от реальных продуктов
- Read research-based justification

### Mobbin

$25/мес. Скриншоты UI flows реальных приложений (300+ apps), фильтр по паттернам.

**Использование:**
- Compare 5–10 implementations того же pattern
- Study real flows известных приложений (Notion, Linear, Stripe)
- Inspiration для своего pattern

### Page Flows

Видео-записи user flows real apps (signup, onboarding, payment).

**Использование:**
- Понять как известные продукты соединяют patterns во flow
- Inspiration для своего onboarding/signup

### Refactoring UI

Steve Schoger / Adam Wathan. Книга + сайт с visual patterns + advice.

### Tailwind UI / Untitled UI / shadcn/ui

Готовые component libraries. Не для копи-паста, для inspiration + reference implementation.

### Дополнительно

- **Dribbble** — visual inspiration (не trusted для UX)
- **Awwwards** — extreme creative web design (rare for product work)
- **Land-book** — landing page reference
- **Collect UI** — daily UI inspiration

---

## 16. Density и compact patterns

В B2B / dashboard / pro-tools (Linear, Figma, Bloomberg Terminal) — patterns другие, **density важнее affordance**.

**Compact patterns:**
- Smaller buttons (32px вместо 40)
- Inline editing (click value → edit без modal)
- Hover-revealed actions
- Keyboard-first (every action имеет shortcut)
- Multi-select on rows
- Bulk operations
- Resize columns / panels
- Sticky header / footer

**Когда compact:**
- Pro users (daily heavy use)
- B2B internal tools
- Dashboards
- IDE / power tools

**Когда NOT compact:**
- B2C casual products
- Onboarding for new users
- Marketing pages
- Mobile (touch needs more space)

См. [`../12_specializations_and_components/dashboards_data_viz.md`](../12_specializations_and_components/dashboards_data_viz.md).

---

## 17. Анти-паттерны UI

1. **Hamburger на desktop** когда есть место для horizontal nav.
2. **Modal stacking** — modal внутри modal.
3. **Carousel на homepage** с autoplay.
4. **Tooltip с critical info** на mobile (нет hover).
5. **Infinite scroll без footer escape**.
6. **«Are you sure?» на каждое действие** — пользователь учится игнорировать.
7. **Disabled-кнопка без объяснения** — почему disabled?
8. **Loading spinner вместо skeleton** на главной странице.
9. **Iconoграфия без labels** для редко-используемых actions.
10. **Search input без submit на Enter**.
11. **Tabs где нужен stepper** или наоборот.
12. **Accordion с одной секцией** — лишний клик.
13. **Drag-and-drop без альтернативы** (a11y fail).
14. **Hover-only menus на touch devices**.
15. **Confirmation pop-up на signup** «уверен что хочешь зарегистрироваться?».
16. **Анимации >500мс** — пользователь устаёт ждать.
17. **Custom checkbox/radio** теряющий keyboard support.
18. **Progress indicators без actual progress** (spinner вместо bar когда % известен).
19. **Auto-redirect без пользовательского контроля**.
20. **Click-target <44×44dp** на touch.

---

## 18. Practical: как выбираешь паттерн на задаче

Алгоритм когда сидишь над «как сделать секцию X»:

```
1. JOB пользователя
   Что он хочет сделать? Один раз / часто? Critical?

2. CONTEXT
   Где он? (page / modal / drawer / inline)
   На чём? (desktop / mobile / both)
   В каком state? (logged in, first time, returning)

3. CONSTRAINTS
   Нужна полная видимость остальной UI? → не modal
   Sustained interaction? → drawer / inline
   Atomic? → modal / dialog
   Reversible? → soft confirmation (toast undo)
   Destructive? → explicit confirm

4. CONVENTIONS
   Как делают в этом домене? (Mobbin, конкуренты)
   Что DS уже даёт?
   Платформенный стандарт (HIG / MD)?

5. SELECT pattern
   Из стандартного набора (см. §3 выше)

6. VALIDATE
   Stakeholder review → usability test → iterate
```

Если на шаге 5 хочется придумать что-то «уникальное» — **stop**. Скорее всего ошибка в шаге 3 (constraints) или 4 (conventions).

---

## 19. Further reading

- **Книга:** Dan Saffer — «Microinteractions: Designing with Details» (O'Reilly, 2013) — [https://www.oreilly.com/library/view/microinteractions/9781449342821/](https://www.oreilly.com/library/view/microinteractions/9781449342821/)
- **Книга:** Jenifer Tidwell — «Designing Interfaces» (3rd ed., O'Reilly) — каталог паттернов
- **Material Design 3:** [https://m3.material.io](https://m3.material.io)
- **Apple HIG:** [https://developer.apple.com/design/human-interface-guidelines/](https://developer.apple.com/design/human-interface-guidelines/)
- **WAI-ARIA Authoring Practices:** [https://www.w3.org/WAI/ARIA/apg/patterns/](https://www.w3.org/WAI/ARIA/apg/patterns/) — каждый паттерн с keyboard + a11y spec
- **NN/g:** «Modal & Nonmodal Dialogs: When (& When Not) to Use Them» — [https://www.nngroup.com/articles/modal-nonmodal-dialog/](https://www.nngroup.com/articles/modal-nonmodal-dialog/)
- **NN/g:** «Infinite Scrolling Is Not for Every Website» — [https://www.nngroup.com/articles/infinite-scrolling-tips/](https://www.nngroup.com/articles/infinite-scrolling-tips/)
- **NN/g:** «Pagination, Load More, or Infinite Scroll?» — [https://www.nngroup.com/articles/item-list-view-all/](https://www.nngroup.com/articles/item-list-view-all/)
- **NN/g:** «Tabs, Used Right» — [https://www.nngroup.com/articles/tabs-used-right/](https://www.nngroup.com/articles/tabs-used-right/)
- **ui-patterns.com:** [http://ui-patterns.com](http://ui-patterns.com)
- **Mobbin:** [https://mobbin.com](https://mobbin.com) (paid)
- **Page Flows:** [https://pageflows.com](https://pageflows.com)
- **Refactoring UI** (book + site by Steve Schoger): [https://www.refactoringui.com](https://www.refactoringui.com)
- **Baymard — 4 Essential Sort Types:** [https://baymard.com/blog/essential-sort-types](https://baymard.com/blog/essential-sort-types)
- **Baymard — Product List UX 2025:** [https://baymard.com/blog/current-state-product-list-and-filtering](https://baymard.com/blog/current-state-product-list-and-filtering)
- **Baymard — Faceted Sorting:** [https://baymard.com/blog/faceted-sorting](https://baymard.com/blog/faceted-sorting)
- **Baymard — Horizontal Filtering Toolbars (caution):** [https://baymard.com/blog/horizontal-filtering-sorting-design](https://baymard.com/blog/horizontal-filtering-sorting-design)

---

## 20. Cross-references

- [`01_information_architecture.md`](01_information_architecture.md) — IA даёт где паттерны жить
- [`02_user_flows.md`](02_user_flows.md) — flow определяет какие паттерны соединяем
- [`03_wireframing_prototyping.md`](03_wireframing_prototyping.md) — паттерны воплощаются в prototype
- [`05_forms_inputs.md`](05_forms_inputs.md) — форменные паттерны deeper
- [`06_empty_error_loading_states.md`](06_empty_error_loading_states.md) — feedback patterns
- [`07_onboarding_user_success.md`](07_onboarding_user_success.md) — onboarding patterns (tooltips, tours, coachmarks)
- [`../01_foundation/laws_of_ux.md`](../01_foundation/laws_of_ux.md) — Jakob, Hick, Fitts
- [`../05_design_systems/atomic_design.md`](../05_design_systems/atomic_design.md) — паттерны как часть DS
- [`../06_accessibility/keyboard_screenreader_aria.md`](../06_accessibility/keyboard_screenreader_aria.md) — a11y для каждого pattern
- [`../07_design_tools/motion_rive_lottie.md`](../07_design_tools/motion_rive_lottie.md) — motion для microinteractions
- [`../12_specializations_and_components/dashboards_data_viz.md`](../12_specializations_and_components/dashboards_data_viz.md) — density patterns
- [`../02_ux_research/baymard_institute_2026.md`](../02_ux_research/baymard_institute_2026.md) — Baymard product list / filter / sort benchmark (83 guidelines, 64% fail 4 essential sorts)

---

## Changelog

- **2026-04-20** — создан как часть roadmap. Структура: источники паттернов (MD3, HIG, ARIA APG, ui-patterns, Mobbin), каталог паттернов по задачам, modals, drawers, tooltips/popovers, accordion, tabs, stepper, carousel, infinite scroll vs pagination, search, microinteractions (Dan Saffer 4 parts), MD3+HIG обзор, density patterns, антипаттерны, алгоритм выбора паттерна.
- **2026-05-03** — добавлена §12.1 «Filter & Sort паттерны: Baymard 2025 benchmark» с non-compliance rates (64% fail essential sorts, 51% fail essential filters, 78% mobile poor), 4 essential sort types (Price always bidirectional), 5 essential filters, filter UI patterns (sidebar/top-bar/drawer/bottom-sheet), faceted filtering, applied filter overview chips. §19 Further reading дополнен 4 Baymard-specific URLs. §20 cross-ref на baymard_institute_2026.md.
