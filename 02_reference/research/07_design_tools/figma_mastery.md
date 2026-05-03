# 02 — Figma mastery: Auto Layout, Variables, Components, Dev Mode

## TL;DR

Figma — IDE современного дизайнера. Без свободного владения **Auto Layout, Variables, Components+Variants+Properties** ты не дотягиваешь до middle. С 2024 добавились **Slots** и расширенные **Variable modes** для theming. **Dev Mode** + **Code Connect** + **MCP server** (open beta март 2026) — production-handoff. Performance матерится после ~10 000 нод; держи файлы разделёнными по library + page. Этот файл — глубокий разбор каждой системы, top-20 хоткеев, must-have плагинов и performance-tips. Apr 2026: Figma AI Suite (Make, AI image tools, MCP) — отдельный слой, см. [`../09_ai_design_tools/figma_ai_suite.md`](../09_ai_design_tools/figma_ai_suite.md) и [`../09_ai_design_tools/ai_augmented_workflow.md`](../09_ai_design_tools/ai_augmented_workflow.md).

---

## 1. Auto Layout: deep dive

Auto Layout (AL) — **Flexbox внутри Figma**. Без него макет — статическая иллюстрация. С ним — живой компонент, способный пережить ребрендинг, локализацию, изменение copy.

### 1.1 Базовая модель

Frame с включённым AL имеет:
- **Direction**: horizontal / vertical / wrap (с 2024 — `wrap` доступен).
- **Spacing**: gap между children (px или auto = space-between).
- **Padding**: top / right / bottom / left (можно индивидуально).
- **Alignment**: 9 опций (по 3 на каждую ось — start/center/end).
- **Resizing children**: каждый child может быть `Fixed`, `Hug contents`, `Fill container`.
- **Resizing self**: то же самое для самого frame.

Hotkey: `Shift+A` — добавить AL к выделению. `Alt+Shift+A` — убрать.

### 1.2 Resizing — самое важное и самое путаное

| Тип | Когда использовать |
|--|--|
| **Fixed (W: 200, H: 40)** | Иконка, button с фиксированным width, badge |
| **Hug contents** | Кнопка с текстом — width растёт по тексту |
| **Fill container** | Card в grid — берёт всю доступную ширину |

Pattern для button:
- Frame: `Hug × Hug`, padding 12 16, AL horizontal, gap 8.
- Inside: иконка (`Fixed 16×16`) + текст (`Hug × Hug`).
- Результат: button расширяется/сжимается по тексту, иконка фиксирована.

Pattern для form field:
- Outer frame: `Fill × Hug`, AL vertical, gap 4.
- Label: `Fill × Hug`.
- Input frame: `Fill × Fixed 40`, padding 8 12.
- Helper text: `Fill × Hug`.
- Результат: form поле растягивается по контейнеру, высота — по контенту.

### 1.3 Абсолютное позиционирование

С 2023 — внутри AL frame можно сделать child **«Position: Absolute»**. Tooltip у иконки в углу карточки, badge на аватаре, close-X в right-top модалки.

Hotkey: правый клик → "Position absolute", или toggle в Design panel.

Anchoring: child получает constraints (top-left, top-right, etc.) — позиция относительно AL parent.

### 1.4 Wrap (с 2024)

Direction = `Wrap`. Children переносятся на следующую строку при переполнении. Эквивалент `flex-wrap: wrap`.

Используется для: tag-list, gallery, responsive button group.

Параметры: horizontal gap, vertical gap (отдельно).

### 1.5 Min/Max width-height

Можно задать min/max на frame с AL. Полезно: card имеет `min-width: 240, max-width: 400` — растёт-сжимается, но в пределах.

### 1.6 Common pitfalls

- **Двойной padding** — frame с padding 16 + child с margin 8 → итого 24, странно. Внутри AL margin не существует, всё через gap+padding.
- **Hug на children, у parent Fill** — родитель растёт сколько угодно, у child нет ограничения.
- **AL внутри AL без Fixed где надо** — иногда compound layout «прыгает», обычно из-за Fill в обоих направлениях без Fixed-якоря.

---

## 2. Variables (с 2023)

Variables — **типизированные переменные** Figma. Заменили styles в роли «семантического слоя» дизайна.

### 2.1 Типы

| Тип | Применение |
|--|--|
| **Color** | Fill, stroke, effect color |
| **Number** | Width, height, padding, gap, corner radius, font-size, opacity |
| **String** | Text content, font family |
| **Boolean** | Visibility (через `visible: var`), variant property |

### 2.2 Modes

Каждая variable имеет один или несколько **modes**:
- **Light / Dark** — для theming.
- **Density: compact / comfortable** — spacing presets.
- **Brand: A / B / C** — мульти-бренд.
- **Locale: en / ar (RTL)** — direction-зависимые свойства.

На frame можно применить mode → все children наследуют. Можно nested override.

### 2.3 Variable scopes

С 2024 можно ограничить, **где применима** variable. Например, `--color-text` доступен только в text fills, не в backgrounds. Уменьшает шум в picker'е.

### 2.4 Aliases

Variable может ссылаться на другую variable.

```
--color-blue-500: #3B82F6     (primitive)
--color-action-primary: → --color-blue-500  (semantic)
--color-button-bg: → --color-action-primary (component)
```

Это эквивалент **3-tier token architecture** (W3C). См. [`../05_design_systems/design_tokens.md`](../05_design_systems/design_tokens.md).

### 2.5 Variables vs Styles

| | Variables | Styles |
|--|--|--|
| Modes (light/dark) | ✓ | — |
| Aliases | ✓ | — |
| Scopes | ✓ | — |
| Number/string/boolean | ✓ | — |
| Effect / shadow / blur | — (через primitive с Effect Style) | ✓ |
| Text style (font + size + spacing) | частично | ✓ (composite) |

**Practical:** color, spacing, radius — Variables. Text style и эффекты — пока styles (или комбо).

### 2.6 Local vs Library

Variables живут в local file или в **shared library**. Library publishing — в Pro+.

Для DS: variables + components + styles → published library → consumed в product files.

### 2.7 Tokens Studio integration

Для production-grade pipeline — **Tokens Studio** ([tokens.studio](https://tokens.studio)) plugin: $49/user/month. Поддерживает W3C DTCG token spec, синхронизация с GitHub, export в Style Dictionary, многоуровневая иерархия.

См. [`../05_design_systems/design_tokens.md`](../05_design_systems/design_tokens.md).

---

## 3. Components, Variants, Properties

### 3.1 Component (`Cmd+Alt+K`)

Reusable элемент. Master component → instances наследуют изменения.

Двойной клик в instance — **override** (не модификация master).

### 3.2 Variants (с 2020)

Группа компонентов с одинаковым контрактом, но разными состояниями. Например, Button с variants:
- `state: default | hover | active | disabled`
- `variant: primary | secondary | ghost`
- `size: sm | md | lg`
- `icon: true | false`

Variants создаются через "Combine as variants". В property panel — выбор варианта.

### 3.3 Component Properties (с 2022)

Расширение variants для не-перечислимых параметров:

| Property type | Применение |
|--|--|
| **Boolean** | Toggle visibility (показать/скрыть icon, badge) |
| **Text** | Изменить content (label кнопки) |
| **Instance Swap** | Заменить nested instance (свапнуть иконку) |
| **Variant** | Выбрать из enum |

Property панель собирает всё в одну удобную форму. Дизайнер instance меняет всё в одном месте, не внутри nested.

Pattern: Button с properties:
- `Label` (text)
- `LeftIcon` (instance swap, default: «search»)
- `ShowLeftIcon` (boolean)
- `Variant` (variant)
- `Size` (variant)

### 3.4 Nested instances

Component A может содержать instance компонента B. На уровне A можно exposed properties от B (через "Expose nested instances" в property panel).

Используется: Card компонент, который содержит Button, Avatar, Tag — на уровне Card можно изменить Button label / Avatar src.

### 3.5 Slots (с 2024)

Slot — **placeholder для произвольного контента** в компоненте. Аналог React `children` или Vue `<slot />`.

Use case: Card с slot для body content. Каждый instance вставляет своё (text, table, chart) в slot, остальные части (header, footer) — управляемы как обычно.

Реализация: создать sub-component «Slot», добавить в master, в instance — Instance Swap на нужный контент.

### 3.6 Best practices архитектуры компонентов

1. **Имена с / для иерархии**: `Button/Primary/Default`, `Button/Primary/Hover` → автоматически combined as variants.
2. **Boolean свойства dla показать/скрыть** — а не отдельный variant `with-icon: true|false`.
3. **Instance swap для иконок**, не nested icon-фрейм.
4. **Avoid 5+ variant axes** — создаёт matrix explosion. 4 axes = 81 variant. Лучше — 2-3 + boolean'ы.
5. **Use Component Properties для labels** — не override text directly. Иначе при ребрендинге пройдёшь по всем экранам.
6. **Documentation in description** — что делает component, когда не использовать. Описание попадает в Dev Mode.
7. **Publish в library** — не оставлять в product file.

См. [`../05_design_systems/component_architecture.md`](../05_design_systems/component_architecture.md).

---

## 4. Libraries

Library — published file, который можно subscribe из других файлов.

### 4.1 Architecture

```
Foundation library (variables, primitives)
    └── consumed by →
        Components library (Button, Input, Card)
            └── consumed by →
                Patterns library (Login, Onboarding flows)
                    └── consumed by →
                        Product files (Marketing, Dashboard, Settings)
```

Дробить позволяет независимый release-cycle.

### 4.2 Updates

Изменения в library → notification в product file → "Update components" → instances обновляются.

**Breaking change:** удалить property → instances ломаются. Альтернатива: add new property с default, deprecate old через description.

### 4.3 Branching

Figma Branching (Organization+) — git-like работа с library. Создаёшь branch, эксперимент, потом merge в main.

---

## 5. Dev Mode + handoff

См. подробно — [`05_handoff_devmode_storybook.md`](05_handoff_devmode_storybook.md).

Кратко:
- Dev Mode ($25/seat, или включён в Full seat по плану) — режим для разработчика. Inspect, code export, variables view, annotations.
- **Code Connect** (2024) — связывает Figma component с реальным React/Vue/SwiftUI source.
- **MCP server** (open beta март 2026) — IDE интеграция. Cursor / Claude Code запрашивают Figma через MCP, получают actual variables и component code.
- **Annotations** — leave notes для dev'а прямо на frame.
- **Sections + ready-for-dev mark** — управление статусом handoff.

---

## 6. Top-20 хоткеев

Mac (Win — заменить Cmd → Ctrl).

| Хоткей | Действие |
|--|--|
| `V` | Move tool |
| `F` или `R` | Frame / Rectangle |
| `T` | Text |
| `Shift+A` | Add Auto Layout |
| `Cmd+G` / `Cmd+Shift+G` | Group / Ungroup |
| `Cmd+Alt+K` | Create component |
| `Cmd+\\` | Toggle UI panels (для presentation) |
| `Cmd+/` | Search actions / quick command |
| `Alt+drag` | Duplicate |
| `Shift+drag` | Constrain (axes) |
| `Cmd+Alt+G` | Wrap in frame |
| `Cmd+D` | Duplicate (без drag) |
| `Cmd+]` / `Cmd+[` | Bring forward / send backward |
| `Cmd+Alt+]` / `Cmd+Alt+[` | Bring to front / back |
| `Cmd+Alt+C` / `Cmd+Alt+V` | Copy / paste properties (style transfer) |
| `Alt+hover` | Show distance from cursor to element |
| `Cmd+R` | Rename layer (or Rename It plugin batch) |
| `Cmd+Shift+H` | Hide/show layer |
| `Cmd+Alt+L` | Lock/unlock |
| `Esc` | Up to parent |

Bonus:
- `Tab` — next sibling
- `Enter` — into selection (drill down)
- `Shift+Enter` — into deepest selection
- Number key (`1`-`9`) — opacity 10-90%, `0` = 100%

Освоить за неделю — твой производительность × 2.

---

## 7. Must-have плагины

### Контент / placeholder
- **Iconify** — 200K+ icons (Lucide, Heroicons, Phosphor, etc.) one click insertion.
- **Feather Icons / Lucide** — нативные Lucide.
- **Unsplash** — фото-плейсхолдеры.
- **Content Reel** — реалистичные имена, тексты, аватары.
- **Lorem Ipsum** — текст-плейсхолдер.

### Дизайн-system / tokens
- **Tokens Studio** — token management ($49/мес, must для DS-ролей).
- **Variables Importer** — bulk import variables.
- **Design Tokens** — basic token export.

### Accessibility
- **Stark** — contrast, vision simulator, focus order ($60/year Pro).
- **Able** — contrast checks, free.
- **A11y Annotation Kit** (CVS Health) — handoff a11y notes.

### Layout / production
- **Autoflow** — рисует стрелки между frame'ами (для user-flow).
- **Rename It** — batch rename layers (regex).
- **Similayer** — выделить все слои с похожими свойствами.
- **LottieFiles** — preview / insert Lottie animations.
- **Figmotion** — animation timeline в Figma.

### Code / handoff
- **html.to.design** — webpage → Figma layers.
- **Figma to Code (HTML/Tailwind/React)** — basic export.

### Mockup
- **Mockuuups Studio** — devices mockups.
- **Artboard Studio Mockups** — printed materials.

### AI
- **Claude / GPT** через web/IDE, не plugin (Figma AI Suite встроен).

Установка top-10 — first thing после Figma signup.

---

## 8. Performance: как файл не превращается в кирпич

Figma обрабатывает CPU + GPU; >10 000 нод в одном файле начинает заметно лагать. Жалобы 2026 — типичная ([Reddit reviews](https://reddgrow.ai/directory/design-tools/figma)).

### 8.1 Симптомы

- Прокрутка с лагом.
- Открытие файла > 10 сек.
- Нет ответа при выделении вложенного элемента.
- Браузер «съел» 4+ GB RAM.

### 8.2 Причины

- Embedded raster images высокого разрешения (4K фото в каждом slide).
- Тысячи нод (особенно: дублированные icons вместо instance).
- Глубокая вложенность Auto Layout (10+ levels).
- Много Effect (drop-shadow, blur) — GPU-tax.
- Большое количество подключённых libraries (загружают metadata).

### 8.3 Лечение

- **Split file**: один большой → несколько маленьких (per page → per file).
- **Use components**: вместо copy-paste — instance.
- **Replace big images with placeholders** на этапе draft.
- **Flatten complex vector** (Cmd+E) — превращает в один path.
- **Remove unused styles/components**: Plugin "Clean Document".
- **Hide pages в side panel** — снижает работу UI.
- **Disable plugins in background**.
- **Use latest Figma desktop app**, не браузер.

### 8.4 Архитектура файлов

| Тип | Рекомендация |
|--|--|
| Foundation/tokens | Один dedicated library file |
| Components | Один dedicated library file |
| Patterns | Один dedicated library file |
| Product feature | Один file на feature, page-per-screen |
| Marketing | Отдельный file |

Не пихать всё в один «design.fig» — это путь к кирпичу.

---

## 9. Theming через variables

### 9.1 Минимальный setup light/dark

1. Создать collection «Color».
2. Создать modes: Light, Dark.
3. Primitives: `--blue-500: #3B82F6` (одинаково в обоих modes).
4. Semantic: `--bg-primary` → Light: white, Dark: `#0a0a0f`. `--text-primary` → Light: `#0a0a0f`, Dark: white.
5. На frame применить mode (через right-click → "Apply variable mode").

Все instances semantic-tokens автоматически переключаются.

### 9.2 Density

Mode «Compact» / «Comfortable» в collection «Spacing»:

```
--space-md: Compact: 8, Comfortable: 12
--space-lg: Compact: 12, Comfortable: 16
```

Тот же frame в разных density — разный визуал. Полезно для B2B vs B2C, mobile vs desktop.

### 9.3 Multi-brand

Mode «Brand A» / «Brand B» / «Brand C» в collection. Primary color и т.д. меняются. Используется в white-label SaaS.

См. [`../05_design_systems/theming_versioning.md`](../05_design_systems/theming_versioning.md).

---

## 10. Figma AI Suite (апрель 2026)

Краткий обзор — детально см. [`../09_ai_design_tools/figma_ai_suite.md`](../09_ai_design_tools/figma_ai_suite.md).

- **Rename layers with AI** — auto-name по контексту.
- **First Draft** — текст → wireframe.
- **AI image tools** (Erase, Expand, Vectorize, Remove BG, Boost Resolution) — Gemini 3.0 Pro / GPT Image 1.
- **Figma Make** — prompt-to-React-app, Claude 4.6 / Gemini 3.
- **MCP server** — IDE integration.

Цена: **AI кредиты** включены в план. Pro $16 = 3 000/мес, ≈50-70 промптов в Make. Top-up $24 за 1 000 — дорого.

Рекомендация для middle: Make для ideation, не для production. Auto-rename — экономит часы.

---

## 11. Workflow tips от senior'ов

1. **Page per topic**: cover, components, patterns, screens (or per feature).
2. **Sticky comments в углу**: open questions, deferred decisions, recent changes log.
3. **Cover page как portfolio**: для каждого file — title, status, last update, links.
4. **Naming convention**: `[ProductArea]/[Component]/[Variant]` — `Marketing/Hero/Default`.
5. **Branch для experimentation**: Figma Branching, не для каждой мелочи, а для major rework.
6. **Library updates batched** — раз в неделю, не ad-hoc, чтобы dev/teammate не теряли контекст.
7. **Use Sections** для группировки экранов (с 2022 — first-class concept).
8. **Sticky observation room в FigJam** для research notes; ссылка из Figma → FigJam.

---

## 12. Red flags

1. **Все компоненты в одном file без library** — невозможно scale, ты в локальной vacuum.
2. **No Auto Layout, всё абсолютно** — макет не переживёт ни одного изменения copy.
3. **Variants через duplicate vместо variants** — невозможно update centrally.
4. **Color hardcoded, не Variable / Style** — ребрендинг = catastrophe.
5. **Иконки как paste, не instance** — 100 копий одного иконки = update нигде.
6. **Component без description** — dev открывает Dev Mode, не понимает зачем нужен.
7. **5+ axes variant matrix** — 100+ variants, не поддерживается.
8. **Один gigantic file 80MB** — файл «нет ответа», команда жалуется.
9. **Игнорируешь Tokens Studio при tokenized DS** — Figma Variables живут отдельно от code, drift гарантирован.
10. **Update library без сообщения dev/team** — instances ломаются по живому.
11. **Override property на instance вместо изменения master** — массовая правка позже забирает дни.
12. **Нет page «Components» / cover** — newcomer теряется в файле.

---

## 13. Further reading

- [Figma Help Center](https://help.figma.com/) — официальные docs.
- [Figma — Auto Layout](https://help.figma.com/hc/en-us/categories/360002051613-Auto-layout) — основа.
- [Figma — Variables](https://help.figma.com/hc/en-us/articles/15145852043927-Overview-of-variables) — официальный гайд.
- [Figma — Component properties](https://help.figma.com/hc/en-us/articles/5579474826519-Explore-component-properties).
- [Figma Config 2024 Recap](https://www.figma.com/blog/config-2024-keynote/) — Slots, AI Suite.
- [Figma Config 2025 — What's new](https://help.figma.com/hc/en-us/articles/30965205437975-What-s-new-from-Config-2025).
- [Joey Banks tutorials](https://www.youtube.com/@joeybanks) — practical Figma тutorials.
- [Mike Hince Auto Layout](https://www.youtube.com/@MikeHince) — глубокие AL разборы.
- [Smashing Magazine — Mastering Figma](https://www.smashingmagazine.com/category/figma).
- [Figma Best Practices](https://www.figma.com/best-practices/) — design system, components.

---

## Cross-references

- [`01_stack_by_seniority.md`](01_stack_by_seniority.md) — Figma в общем стеке
- [`03_prototyping_tools.md`](03_prototyping_tools.md) — Figma Prototype vs alternatives
- [`05_handoff_devmode_storybook.md`](05_handoff_devmode_storybook.md) — Dev Mode + Code Connect + MCP
- [`../05_design_systems/design_tokens.md`](../05_design_systems/design_tokens.md) — tokens architecture
- [`../05_design_systems/component_architecture.md`](../05_design_systems/component_architecture.md) — component design
- [`../05_design_systems/theming_versioning.md`](../05_design_systems/theming_versioning.md) — multi-mode theming
- [`../09_ai_design_tools/ai_augmented_workflow.md`](../09_ai_design_tools/ai_augmented_workflow.md) — Figma AI Suite в workflow
- [`../09_ai_design_tools/figma_ai_suite.md`](../09_ai_design_tools/figma_ai_suite.md) — глубокий research

---

## Changelog

- **2026-04-20** — создан. Auto Layout deep dive, Variables + modes + scopes + aliases, Components/Variants/Properties + Slots, Libraries, performance, top-20 hotkeys, plugins, AI Suite reference.
