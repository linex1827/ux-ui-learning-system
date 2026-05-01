# 01 — Atomic Design: методология Брэда Фроста

## TL;DR

Atomic Design — пятиуровневая таксономия компонентов (atoms → molecules → organisms → templates → pages), предложенная Brad Frost в 2013 и сформулированная в книге 2016. Метафора из химии: мелкие неделимые единицы комбинируются в сложные структуры. Работает на DS зрелостью 50+ компонентов и 3+ продуктов; излишня для early-stage (1–20 компонентов — достаточно flat-структуры). Главный риск: atoms fatigue (перепридумывание HTML), перегруженная классификация, границы между уровнями размыты. Альтернативы: Lightning DS (Salesforce, сегментация по domain), segment-based (по фичам, а не по уровню), feature-sliced. Pattern Lab — референсный инструмент для методологии.

---

## 1. Почему понадобилась таксономия — теория

До 2013 дизайн-системы выглядели как «styleguide.html со списком кнопок и форм». Проблема: при масштабе 100+ компонентов плоский список перестаёт навигироваться — design и dev не могут найти, что уже есть, дублируют, ломают согласованность. Нужна была иерархия, в которой:

1. **Есть правила композиции** — более сложные элементы собираются из более простых.
2. **Есть язык**, на котором говорят дизайнер, разработчик и PM.
3. **Есть границы ответственности** — где заканчивается компонент и начинается страница.

Brad Frost предложил метафору из химии — самую понятную модель композиции: атомы → молекулы → организмы → ткани. В дизайне осталось 5 уровней.

Backend-аналогия: atomic design ≈ layered architecture. Atom = primitive type, molecule = DTO, organism = service/aggregate, template = controller layout, page = request instance. Принцип тот же: **композиция снизу вверх, зависимости только в одну сторону**.

---

## 2. Пять уровней: определения и примеры

### 2.1 Atoms (атомы)

Наименьшие функциональные единицы UI, неделимые в рамках DS. Не несут осмысленной функции в отрыве — кнопка без экрана ничего не делает, но является строительным блоком.

**Примеры:**
- Button (без контента, просто оболочка)
- Input (text field одиночный)
- Label, Icon, Badge, Avatar
- Typography token (Heading, Body, Caption)
- Spacing primitive (`space-4`, `space-8`)
- Color swatch (`color-blue-500`)

**Правило:** atom — это то, что нельзя разбить дальше без потери смысла в дизайне. `border-radius` сам по себе не atom (это token). `IconButton` — уже не atom (icon + button), а molecule.

### 2.2 Molecules (молекулы)

Комбинация 2+ atoms, выполняющая одну простую задачу. Минимальная функциональная единица.

**Канонический пример** — search input:

```
┌──────────────────────────────────────────┐
│ [🔍]  Search products...      [ Search ] │
└──────────────────────────────────────────┘
 Icon    Input (atom)            Button (atom)
```

Три atoms (Icon, Input, Button) объединены в одну осмысленную единицу — «поле поиска». Можно переиспользовать как одно целое.

**Другие примеры:**
- Form field: Label + Input + HelpText + ErrorMessage
- Breadcrumb item: Link + Separator
- Card header: Title + Subtitle + Action
- Menu item: Icon + Text + Shortcut + Chevron

### 2.3 Organisms (организмы)

Крупные композиции, объединяющие molecules и atoms в relatively complex, distinct section интерфейса. Часто соответствуют «видимому куску» продукта.

**Примеры:**
- Header: Logo (atom) + NavMenu (molecule) + SearchInput (molecule) + UserAvatar (molecule)
- Product card grid item: Image + Title + Price + Rating + AddToCart
- Comment thread: Avatar + CommentContent + ReplyForm
- DataTable: TableHeader (molecule) + TableRows (many molecules) + Pagination (molecule)
- Footer: Columns of NavLinks + Social + Copyright

**Характеристика organism:** может быть дублирован (несколько карточек), но внутри страницы уже выступает как самодостаточный блок.

### 2.4 Templates (шаблоны)

Скелет страницы — расположение organisms, molecules и atoms, без реального контента. Это layout + композиция.

**Примеры:**
- Product listing template: Header + Filters sidebar + Grid of cards + Footer
- Settings page template: Header + Sidebar nav + Content area + Toolbar
- Dashboard template: Header + Stat cards row + Chart + Recent activity

Шаблон демонстрирует **структуру и поведение**, но не конкретную бизнес-данные.

### 2.5 Pages (страницы)

Конкретная instantiation template с реальным контентом — тем самым, который увидит пользователь. Pages — момент проверки: работает ли система на реальных данных (длинных именах, пустых полях, error states).

**Примеры:**
- Product page «iPhone 17 Pro» с реальными ценой, фотографиями, отзывами.
- Dashboard конкретного пользователя с его данными.
- Landing page конкретной маркетинговой кампании.

Pages — это где проявляются edge cases, на которые template не реагирует.

---

## 3. Визуализация

```
┌─────────────────────────────────────────────────────────────┐
│ PAGES (экземпляры template с реальным контентом)            │
│  ├── /products/iphone-17-pro                                │
│  ├── /dashboard/bekbolsun                                   │
│  └── /settings/account                                      │
└─────────────────────────────────────────────────────────────┘
              ▲  instantiate with real data
┌─────────────────────────────────────────────────────────────┐
│ TEMPLATES (скелет с placeholder-данными)                    │
│  ├── ProductPageTemplate                                    │
│  ├── DashboardTemplate                                      │
│  └── SettingsTemplate                                       │
└─────────────────────────────────────────────────────────────┘
              ▲  compose
┌─────────────────────────────────────────────────────────────┐
│ ORGANISMS (крупные композиции, автономные блоки)            │
│  ├── Header / Footer                                        │
│  ├── ProductCardGrid                                        │
│  ├── DataTable                                              │
│  └── CommentThread                                          │
└─────────────────────────────────────────────────────────────┘
              ▲  compose
┌─────────────────────────────────────────────────────────────┐
│ MOLECULES (комбинации 2+ atoms)                             │
│  ├── SearchInput (Icon + Input + Button)                    │
│  ├── FormField (Label + Input + HelpText)                   │
│  ├── MenuItem (Icon + Text + Chevron)                       │
│  └── BreadcrumbItem                                         │
└─────────────────────────────────────────────────────────────┘
              ▲  compose
┌─────────────────────────────────────────────────────────────┐
│ ATOMS (неделимые единицы)                                   │
│  Button · Input · Icon · Label · Avatar · Badge             │
└─────────────────────────────────────────────────────────────┘
              ▲  driven by
┌─────────────────────────────────────────────────────────────┐
│ TOKENS (design tokens, не uncovered у Frost как слой)       │
│  color-blue-500 · space-8 · radius-md · shadow-lg           │
└─────────────────────────────────────────────────────────────┘
```

Token-слой Frost не выделяет, но на практике это L0, которому подчиняется всё остальное. См. [`02_design_tokens.md`](02_design_tokens.md).

---

## 4. Матрица принятия решения: на каком уровне компонент

Частая проблема: «Button с иконкой — atom или molecule?» Рабочие критерии:

| Вопрос | Atom | Molecule | Organism |
|--------|------|----------|----------|
| Можно разбить дальше без потери смысла? | Нет | Да, на atoms | Да, на molecules |
| Имеет самостоятельную функцию? | Нет | Да, одна | Да, сложная |
| Содержит внутренний state? | Редко | Иногда | Часто |
| Может содержать другой компонент через slot? | Нет | Да, 1–2 слота | Да, много слотов |
| Переиспользуется без обвязки? | Везде | Часто | По контексту |
| Размер в Figma | < 200px | 200–600px | 600px+ |

**Конкретные спорные случаи:**

| Компонент | Уровень | Обоснование |
|-----------|---------|-------------|
| Button без icon | atom | Неделим |
| IconButton (icon-only button) | atom | Вариант Button, не добавляет composition |
| Button с иконкой | atom | Icon — slot, не увеличивает уровень |
| Input | atom | Неделим |
| Input с label + error | molecule | Три atom объединены |
| Search input (icon + input + button) | molecule | Три atom + задача поиска |
| Dropdown / Select | molecule | Trigger + menu |
| DatePicker | organism | Trigger + calendar grid + month nav |
| Modal с шапкой и футером | organism | Содержит несколько molecules |
| Toast | molecule | Icon + message + action + close |
| Card | molecule или organism | Зависит от наполнения |
| Sidebar nav | organism | Состоит из MenuItem-molecules |
| DataTable | organism | Шапка, строки, пагинация |

Правило: если спор `atom vs molecule` занимает > 10 минут — назначай волевым решением, фиксируй в docs, двигайся дальше. Таксономическая точность не самоцель.

---

## 5. Практика: как внедрить в DS

### 5.1 Figma library structure

```
🎨 Foundations
   ├── Colors (primitives + semantic)
   ├── Typography
   ├── Spacing
   └── Effects (shadows, radius)

🧬 Atoms
   ├── Button / (primary, secondary, ghost, destructive)
   ├── Input / (default, disabled, error)
   ├── Badge
   ├── Avatar
   ├── Icon
   └── Checkbox

🧪 Molecules
   ├── FormField
   ├── SearchInput
   ├── MenuItem
   ├── Toast
   └── BreadcrumbItem

🦠 Organisms
   ├── Header
   ├── Sidebar
   ├── DataTable
   ├── ProductCard
   └── CommentThread

📄 Templates
   ├── AppShell
   ├── SettingsLayout
   └── DashboardLayout

🖥 Pages (примеры, не библиотека)
```

Именование: `Level / Category / Name / Variant`. Например: `Atom / Form / Button / Primary`. Это даёт navigable structure в Assets panel.

### 5.2 Storybook таксономия

Mirror Figma-структуры в Storybook:

```
Atoms/Button
Atoms/Input
Molecules/FormField
Molecules/SearchInput
Organisms/Header
Templates/AppShell
Pages/Dashboard
```

См. [`07_tools_stack/05_handoff_devmode_storybook.md`](../07_tools_stack/05_handoff_devmode_storybook.md).

### 5.3 Workflow добавления компонента

```
1. Определить уровень (atom/molecule/organism)
2. Проверить, нет ли дубликата на этом и уровнях ниже
3. Собрать из существующих более низких уровней
4. Не бывает: organism → molecule → ... (только вверх)
5. Если не хватает atom — сначала создать atom, потом molecule
6. Задокументировать uses в docs site
```

---

## 6. Критика методологии

### 6.1 Atoms fatigue

Симптом: команда спорит часами, atom перед вами или molecule. DateRange picker — organism или molecule? Чекбокс с label — atom или molecule? Методология подталкивает к избыточной таксономии.

**Митигация:** фиксируй pragmatic rules (см. матрицу выше), не требуй идеальной чистоты. Brad Frost сам в 2016+ интервью признавал, что границы размыты и это нормально.

### 6.2 Перепридумывание HTML

`<button>` уже atom, `<form>` уже содержит поля. Atomic design в худших вариантах создаёт `<AtomButton>` вокруг нативного `<button>` без добавленной ценности, `<MoleculeInput>` для обычного `<input type="text">`.

**Митигация:** компонент добавляется только когда есть design decision (variants, tokens, behavior). Если компонент — 1:1 обёртка над HTML без логики, он не нужен.

### 6.3 Иллюзия переиспользуемости

Organisms (Header, ProductCard) часто product-specific. На практике переиспользуется atoms и molecules, organisms — редко. Atomic design продаёт идею «universal organisms», которой не существует.

**Митигация:** organisms — не претендуй на переиспользование, это product-level. DS строится на atoms + molecules.

### 6.4 Нет места для tokens

Frost описал модель до W3C design tokens (2019). Tokens не вписываются ни в atoms (они ещё ниже), ни в foundations. Приходится вводить L0.

**Митигация:** добавь уровень tokens ниже atoms, явно.

### 6.5 Плохо подходит к page-driven продуктам

Для marketing-сайтов / editorial — organisms привязаны к конкретным секциям (hero, feature grid). Page > template > organism — вывернуто наизнанку (секции страниц часто уникальны).

**Митигация:** используй segment-based подход (см. ниже).

### 6.6 Конфликт с inner composition

Современный React (compound components, Slot API) позволяет композицию **внутри** компонента. Atomic design был спроектирован до этого и не даёт рекомендаций по slots / render props.

См. [`03_component_architecture.md`](03_component_architecture.md).

---

## 7. Когда работает, когда нет

### Работает (ценность > overhead):

- **Scale 50+ компонентов.** Без таксономии Figma library превращается в кашу.
- **2+ продукта на одной DS.** Нужен общий язык между командами.
- **Большой dev/design штат** (10+ дизайнеров, 20+ фронтендов). Нужна коммуникационная модель.
- **Brownfield с накопленным хаосом.** Rebranding / system reset — хороший момент ввести atomic structure.
- **DS-as-a-product** (публичная библиотека, SaaS-продавцы).

### Не работает (overhead > ценность):

- **Early-stage MVP (1–20 компонентов).** Flat library быстрее и понятнее.
- **Команда 1–3 дизайнера, 1 продукт.** Церемония не нужна.
- **Marketing / landing-heavy сайт.** Page-driven подход лучше.
- **Highly custom / editorial** продукты (редакции, art direction). Каждая страница уникальна.
- **Нет bandwidth на maintenance.** Atomic DS требует постоянного rebalancing — без governance превращается в груду компонентов.

### Матрица: стоит ли вводить

| Контекст | Компонентов | Команда | Вердикт |
|----------|------------|---------|---------|
| Solo freelance | 10 | 1 | flat |
| Startup MVP | 20 | 2 | flat + conventions |
| Seed startup, один продукт | 40 | 4 | flat + folders |
| Series A, 1–2 продукта | 60+ | 8+ | atomic |
| Enterprise, 3+ продукта | 100+ | 15+ | atomic + multi-brand |
| Public DS (Material, Ant) | 200+ | 20+ | atomic |

---

## 8. Альтернативы атомарному подходу

### 8.1 Lightning Design System (Salesforce)

Отказывается от `atom/molecule/organism` в пользу **flat + category**:

```
Components:
  Actions (Button, ButtonGroup, ButtonMenu)
  Forms (Input, Checkbox, Combobox, ...)
  Layout (Card, Grid, Tile, ...)
  Navigation (Breadcrumb, Menu, Tabs, ...)
  Feedback (Toast, Alert, Modal, ...)
  Data (DataTable, Tree, ...)
```

Плюсы: проще навигация, не надо решать taxonomy. Минусы: нет выраженной композиционной иерархии, organisms и molecules лежат рядом. Работает для зрелых enterprise-DS, где компоненты уже стабильны.

### 8.2 Segment-based / Feature-sliced

Группировка **по домену**, а не уровню:

```
Shared:
  Button, Input, Typography, ...  (кросс-продуктовые)
Entities:
  User/UserCard, Product/ProductCard  (привязанные к бизнес-сущности)
Features:
  Auth/LoginForm, Cart/AddToCart  (фичи)
Widgets:
  Header, Sidebar  (композитные блоки)
Pages:
  HomePage, CheckoutPage
```

Inspired by Feature-Sliced Design (fsd-ru.github.io). Хорошо работает, когда продукт монолитный и бизнес-логика проходит сквозь UI. Плохо для мультипродуктовой DS.

### 8.3 Material Design (Google)

Flat, с разделением на **Foundations / Styles / Components / Patterns**:

- Foundations: accessibility, color system, layout.
- Styles: color, typography, elevation, shape.
- Components: кнопки, инпуты и т.д. одного уровня.
- Patterns: error states, empty states, onboarding flows.

Patterns — не в атомарной модели; это recurring UX-решения. Pragmatic для продуктов Google-scale.

### 8.4 IBM Carbon

Flat + domain. Компоненты сгруппированы функционально без иерархии уровней. Дополнительно выделены **templates** (page-level patterns) и **data visualization** как отдельная ветка.

### 8.5 Сравнительная матрица

| Подход | Иерархия | Подходит для | Не подходит |
|--------|----------|--------------|-------------|
| Atomic (Frost) | 5 уровней | Enterprise, multi-product | MVP, marketing |
| Lightning | Flat + category | Stable enterprise DS | Growing DS |
| Material | Flat + patterns | Consumer apps, SaaS | Brand-heavy |
| Carbon | Flat + domain | B2B, data-heavy | Marketing |
| Feature-sliced | По домену | Один монолитный продукт | Multi-brand |
| Segment-based | По фиче | Modular monolith | Cross-product DS |

---

## 9. Pattern Lab — референсный инструмент

**Pattern Lab** (patternlab.io) — open-source static site generator, написанный Brad Frost и Dave Olsen как manifestation atomic design. Создаёт pattern library с живыми компонентами, где видно их на всех уровнях одновременно.

**Структура папок:**

```
source/_patterns/
├── 00-atoms/
│   ├── buttons/
│   │   └── button.twig
│   └── images/
│       └── logo.twig
├── 01-molecules/
│   └── search/
│       └── search.twig
├── 02-organisms/
│   └── header/
│       └── header.twig
├── 03-templates/
│   └── homepage.twig
└── 04-pages/
    └── homepage.json
```

**Фичи:**
- Автоматический сквозной рендер: меняешь atom — видно, как изменились molecules, organisms, pages.
- Pattern inclusion — шаблоны ссылаются друг на друга через specific syntax.
- Annotations рядом с компонентами.
- Responsive viewport toggle.

**Статус 2026:** Pattern Lab в semi-maintenance. Большинство команд мигрировало на Storybook (npm-стек, более developer-friendly), zeroheight или Supernova (см. [`04_documentation_governance.md`](04_documentation_governance.md)). Pattern Lab жив как концепция и эталонный пример, но в проде используется редко.

---

## 10. Figma в контексте atomic design

### 10.1 Library per level или per product?

Два подхода:

**Per-level (чистый atomic):**
```
📚 Foundations library
📚 Atoms library
📚 Molecules library
📚 Organisms library
```

Плюсы: строгость, легко publish atoms отдельно. Минусы: overhead на cross-library-зависимости, component studio (subscription-feature) нужен для cross-lib.

**Per-product (pragmatic):**
```
📚 DS Core (atoms + molecules + tokens)
📚 DS Product X (organisms, templates)
📚 DS Product Y (organisms, templates)
```

Плюсы: меньше файлов, проще governance. Минусы: organisms сразу привязаны к продукту.

**Рекомендация:** per-product. Чистота per-level приносит меньше, чем стоит.

### 10.2 Naming convention

```
Atom/Button/Primary
Atom/Button/Secondary
Molecule/FormField/Default
Organism/Header/Default
```

Figma Assets panel иерархизирует через `/`. Такое именование даёт тот же visual tree, что Brad Frost описывает.

### 10.3 Variants vs separate components

Варианты (Figma Component Properties) — для one-variance axis (size, state, variant). Отдельные компоненты — для structurally different (IconButton ≠ Button with icon, если у IconButton нет text slot).

См. [`03_component_architecture.md`](03_component_architecture.md) для глубины.

---

## 11. Atomic design и tokens: L0

Frost не упоминает tokens как уровень — он писал до W3C DTCG (2019). Современная практика добавляет L0:

```
L0 Tokens           primitive + semantic + component
L1 Atoms            Button, Input, Badge...
L2 Molecules        FormField, SearchInput...
L3 Organisms        Header, DataTable...
L4 Templates        AppShell, DashboardLayout...
L5 Pages            instances
```

Atoms потребляют semantic tokens (`color-bg-primary`, `space-md`), не primitives. Это даёт theming без пересборки atoms (см. [`05_theming_versioning.md`](05_theming_versioning.md)).

Подробно — [`02_design_tokens.md`](02_design_tokens.md).

---

## 12. Red flags / частые ошибки

1. **Споры о уровне > 30 минут.** Замок на taxonomy, а не на работе. Назначайте волевым решением.
2. **Organisms как universal блоки.** На практике organisms product-specific, переиспользуется 10% из них.
3. **Atoms без variants / tokens.** Если Button — atom без variants и цветов, это не дизайн-система, это HTML.
4. **Нет templates — dev делает layout руками.** Template = контракт на layout.
5. **Pages внутри library.** Pages — инстансы, не компоненты, они не должны быть в Figma library.
6. **Разные уровни публикуются в одной библиотеке без префиксов.** Поиск не работает.
7. **Atomic design введён в MVP с 15 компонентами.** Overhead, никто не использует.
8. **Nested components 5 уровней глубины.** Molecule в molecule в molecule — Figma тормозит, разбираться невозможно.
9. **Atom меняется — ломаются organisms, нет visual regression.** См. Chromatic в [`05_theming_versioning.md`](05_theming_versioning.md).
10. **Нет tokens под atoms.** Atoms хардкодят color-blue-500 напрямую — не отделить theming.
11. **«Atomic design» как карго-культ.** Вводят «потому что так делают Google/Airbnb» без понимания, что DS < 50 компонентов этого не требует.
12. **Templates отсутствуют.** Dev сам решает layout — результат: страницы разъехались.
13. **Не мигрируют существующий UI.** Новые компоненты по atomic, старые на коленке — два мира не живут долго.
14. **Нет versioning atoms.** Atom меняется in-place — organisms ломаются silently.

---

## 13. Practical workflow: внедрение atomic design в существующий продукт

Для команды 5–15 человек:

1. **Audit текущего UI.** Скриншоты всех экранов, список видимых «кирпичей».
2. **Таксономизируй.** Каждый кирпич — atom/molecule/organism. Не строго, pragmatic.
3. **Tokens first.** Сначала зафиксируй color/spacing/typography — foundation. См. [`02_design_tokens.md`](02_design_tokens.md).
4. **Atoms — 10–20 штук.** Button, Input, Select, Checkbox, Badge, Avatar, Icon, Link, Toggle, Radio. Всё, что часто повторяется.
5. **Molecules по мере нужды.** Не строй все сразу — добавляй, когда второй продукт/фича требует ту же композицию.
6. **Organisms — per product.** Header, Sidebar, DataTable, Card. Не пытайся унифицировать, если организм специфичен.
7. **Templates — 3–7 штук.** AppShell, DashboardLayout, SettingsLayout, AuthLayout, EmptyLayout.
8. **Docs — zeroheight / Storybook.** См. [`04_documentation_governance.md`](04_documentation_governance.md).
9. **Governance — lightweight.** Одна RFC-доска, раз в месяц review новых atoms/molecules.
10. **Quarterly audit.** Что не используется — depreccate.

Время на 50-компонентный DS с нуля: 2–4 месяца для команды из 2 сеньор-дизайнеров + 1 frontend. Не строй больше, чем используется.

---

## 14. Further reading

- [Atomic Design by Brad Frost (free book online)](https://atomicdesign.bradfrost.com) — первоисточник, 2016, бесплатная онлайн-версия.
- [Pattern Lab](https://patternlab.io) — референсный tool-реализация Frost.
- [Salesforce Lightning Design System](https://www.lightningdesignsystem.com) — flat alternative, enterprise-grade.
- [Material Design 3 (Google)](https://m3.material.io) — foundations + styles + components + patterns модель.
- [IBM Carbon Design System](https://carbondesignsystem.com) — flat domain-based для B2B.
- [Feature-Sliced Design](https://feature-sliced.design) — альтернативная модель, popular в Russian tech-community.
- [Component Driven User Interfaces (Storybook)](https://www.componentdriven.org) — development-angle atomic.
- [Why I don't like Atomic Design (Jeremy Keith, 2017)](https://adactio.com/journal/12463) — критика для баланса.
- [Nathan Curtis: Naming tokens in Design Systems](https://medium.com/eightshapes-llc/naming-tokens-in-design-systems-9e86c7444676) — tokens в контексте atoms.

---

## Cross-references

- [`02_design_tokens.md`](02_design_tokens.md) — L0 под atoms.
- [`03_component_architecture.md`](03_component_architecture.md) — как реализуются atoms/molecules в коде.
- [`04_documentation_governance.md`](04_documentation_governance.md) — как документировать все пять уровней.
- [`05_theming_versioning.md`](05_theming_versioning.md) — versioning atoms / organisms.
- [`../04_ui_design/01_typography.md`](../04_ui_design/01_typography.md) — type-atoms.
- [`../04_ui_design/03_layout_grids_spacing.md`](../04_ui_design/03_layout_grids_spacing.md) — spacing под templates.
- [`../07_tools_stack/01_stack_by_seniority.md`](../07_tools_stack/01_stack_by_seniority.md) — что нужно в стеке для atomic DS.
- [`../07_tools_stack/05_handoff_devmode_storybook.md`](../07_tools_stack/05_handoff_devmode_storybook.md) — Storybook mirroring.

---

## Changelog

- **2026-04-20** — создан как часть roadmap. Покрывает 5 уровней Brad Frost, матрицу решения, критику, альтернативы (Lightning / Material / Carbon / Feature-Sliced), Pattern Lab, Figma-практику.
