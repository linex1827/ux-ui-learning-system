# 02 — Design Tokens: 3-уровневая модель, W3C DTCG, Style Dictionary

## TL;DR

Design tokens — single source of truth для всех дизайн-решений (цветов, отступов, радиусов, типографики), хранимый в platform-agnostic формате (JSON) и экспортируемый на все платформы (CSS, iOS Swift, Android XML). 3-уровневая иерархия: **Primitive** (сырые значения: `color-blue-500`, `space-8`) → **Semantic** (намерение: `color-bg-primary`, `space-md`) → **Component** (специфичное: `button-primary-bg`). W3C Design Tokens Community Group (DTCG) фиксирует стандарт: JSON с `$type` / `$value` / `$description`. Инструменты: Tokens Studio (Figma plugin, authoring), Style Dictionary (Amazon, build/export), GitHub Actions (pipeline). Semantic tokens — фундамент theming (light/dark, multi-brand) без переписывания компонентов.

---

## 1. Зачем токены — теория

До tokens дизайнер вбивал `#3B82F6` в Figma, фронтендер — `color: #3B82F6` в CSS, iOS-разработчик — `UIColor(hex: "3B82F6")` в Swift. Три источника правды, которые расходились на первом же ребрендинге. Tokens решают это, превращая дизайн-решения в **именованные константы**, которые живут в одном месте и синхронизируются на все платформы.

**Три задачи, которые решают tokens:**

1. **Consistency across platforms.** Web, iOS, Android используют одни и те же значения.
2. **Theming без переписывания компонентов.** Поменял `color-bg-primary` — переключилась тема, кнопки не трогал.
3. **Refactoring safe.** Переименовал primitive — tooling показывает, где ломается; значение меняется в одном месте.

Backend-аналогия: tokens ≈ env vars + config service. Primitive = raw constants; semantic = named config (`DATABASE_URL` вместо `postgres://5432`); component = feature flags / per-service overrides. Без этого — магические числа везде.

---

## 2. Три уровня: Primitive → Semantic → Component

### 2.1 Level 1: Primitive (raw tokens, global tokens)

**Что это:** сырые значения без контекста использования. Палитра возможных.

**Примеры:**

```
color-blue-50    #EFF6FF
color-blue-100   #DBEAFE
color-blue-500   #3B82F6
color-blue-900   #1E3A8A

space-0          0px
space-1          4px
space-2          8px
space-4          16px
space-8          32px
space-16         64px

radius-none      0px
radius-sm        4px
radius-md        8px
radius-lg        12px
radius-full      9999px

font-size-xs     12px
font-size-sm     14px
font-size-base   16px
font-size-lg     18px
font-size-xl     24px

weight-regular   400
weight-medium    500
weight-bold      700

duration-fast    150ms
duration-base    250ms
duration-slow    400ms
```

**Правила для primitives:**
- Имя описывает **что это**, а не **зачем**. `color-blue-500`, не `color-primary`.
- Числовая шкала (50, 100, ..., 900) — позволяет добавлять промежуточные без ломки.
- Никогда не используются прямо в компонентах (использование: только через semantic).

### 2.2 Level 2: Semantic (alias tokens, purpose tokens)

**Что это:** токены, описывающие **намерение** — зачем мы используем это значение. Слой, который читает компонент.

**Примеры:**

```
color-bg-primary       → color-blue-500
color-bg-secondary     → color-slate-100
color-bg-surface       → color-white
color-bg-elevated      → color-white
color-bg-inverse       → color-slate-900

color-text-primary     → color-slate-900
color-text-secondary   → color-slate-600
color-text-muted       → color-slate-500
color-text-inverse     → color-white
color-text-link        → color-blue-600

color-border-default   → color-slate-200
color-border-strong    → color-slate-400
color-border-focus     → color-blue-500

color-feedback-success → color-green-500
color-feedback-warning → color-amber-500
color-feedback-danger  → color-red-500

space-xs    → space-1  (4px)
space-sm    → space-2  (8px)
space-md    → space-4  (16px)
space-lg    → space-8  (32px)
space-xl    → space-16 (64px)

radius-default  → radius-md
radius-pill     → radius-full

text-heading    → font-size-xl + weight-bold
text-body       → font-size-base + weight-regular
text-caption    → font-size-sm + weight-regular
```

**Правила для semantic:**
- Имя описывает **зачем**. `color-bg-primary`, не `color-blue-500`.
- Ссылается на primitive (через alias/reference).
- Переключается при смене темы — `color-bg-primary` в dark = `color-blue-400` (другой primitive).
- **Это слой, через который идёт theming.**

### 2.3 Level 3: Component (component tokens, specific tokens)

**Что это:** токены специфичные для компонента и state. Слой максимальной специфики.

**Примеры:**

```
button-primary-bg          → color-bg-primary
button-primary-bg-hover    → color-blue-600
button-primary-bg-pressed  → color-blue-700
button-primary-bg-disabled → color-slate-200
button-primary-text        → color-text-inverse
button-primary-text-disabled → color-text-muted
button-primary-border      → transparent
button-primary-radius      → radius-md
button-primary-padding-x   → space-md
button-primary-padding-y   → space-sm

input-bg                   → color-bg-surface
input-bg-hover             → color-slate-50
input-bg-focus             → color-bg-surface
input-border               → color-border-default
input-border-focus         → color-border-focus
input-border-error         → color-feedback-danger
input-text                 → color-text-primary
input-placeholder          → color-text-muted
input-radius               → radius-md
input-padding              → space-sm space-md

card-bg                    → color-bg-elevated
card-border                → color-border-default
card-radius                → radius-lg
card-shadow                → shadow-md
card-padding               → space-lg
```

**Правила для component:**
- Имя: `component-variant-property-state`.
- Ссылается на semantic, иногда на primitive (для edge cases).
- **Опциональный уровень.** Стартует команда без него, вводится когда Button поддерживает 10+ вариантов и semantic-токенов не хватает.

### 2.4 Матрица уровней

| Характеристика | Primitive | Semantic | Component |
|---------------|-----------|----------|-----------|
| Имя описывает | Что это | Зачем | Где и когда |
| Пример | `color-blue-500` | `color-bg-primary` | `button-primary-bg` |
| Меняется при theming | нет | да | да (через semantic) |
| Используется в компонентах | нет (almost never) | да | да |
| Количество | 100–300 | 30–80 | 50–500 |
| Вводится на этапе | Day 1 | Week 1 | Month 3+ (когда нужно) |

### 2.5 Поток значения

```
design decision
     │
     ▼
┌─────────────────┐
│ PRIMITIVE       │  color-blue-500 = #3B82F6
│ (палитра)       │
└─────────────────┘
     │ reference
     ▼
┌─────────────────┐
│ SEMANTIC        │  color-bg-primary = {color-blue-500}
│ (намерение)     │
└─────────────────┘
     │ reference
     ▼
┌─────────────────┐
│ COMPONENT       │  button-primary-bg = {color-bg-primary}
│ (специфика)     │
└─────────────────┘
     │ used in code
     ▼
  <Button variant="primary" />
```

При theming меняется только **reference** у semantic-токена (`color-bg-primary = {color-blue-400}` в dark). Primitive и component не трогаются. Компонент не знает, какая тема.

---

## 3. W3C Design Tokens Community Group (DTCG) формат

**DTCG** — Community Group при W3C (design-tokens.github.io/community-group), задача которой — стандартизировать формат токенов для cross-tool interop. В 2024 — Working Draft, в 2026 — близко к stabilization.

### 3.1 Базовая структура

JSON с вложенностью по group/category:

```json
{
  "color": {
    "blue": {
      "500": {
        "$type": "color",
        "$value": "#3B82F6",
        "$description": "Primary brand blue"
      }
    },
    "bg": {
      "primary": {
        "$type": "color",
        "$value": "{color.blue.500}",
        "$description": "Default background for primary actions"
      }
    }
  },
  "space": {
    "4": {
      "$type": "dimension",
      "$value": "16px"
    },
    "md": {
      "$type": "dimension",
      "$value": "{space.4}"
    }
  }
}
```

**Ключевые свойства:**
- `$type` — тип (color, dimension, fontFamily, fontWeight, duration, cubicBezier, number, ...).
- `$value` — значение или reference `{token.path}`.
- `$description` — документация.
- `$extensions` — vendor-specific (например, `com.figma` для Figma metadata).

### 3.2 Поддерживаемые типы

| Type | Пример value | Использование |
|------|-------------|---------------|
| `color` | `"#3B82F6"`, `"rgb(...)"` | цвета |
| `dimension` | `"16px"`, `"1rem"` | размеры, отступы |
| `fontFamily` | `["Inter", "sans-serif"]` | шрифты |
| `fontWeight` | `"bold"`, `700` | вес |
| `duration` | `"150ms"` | анимации |
| `cubicBezier` | `[0.4, 0, 0.2, 1]` | easing |
| `number` | `1.5` | line-height multipliers |
| `shadow` | `{ color, offsetX, offsetY, blur, spread }` | тени |
| `gradient` | массив color stops | градиенты |
| `typography` | composite: fontFamily + size + weight + lineHeight | type styles |
| `strokeStyle` | `"solid"`, `"dashed"` | границы |
| `border` | composite: color + width + style | бордеры |
| `transition` | composite: duration + easing + delay | переходы |

### 3.3 References (aliases)

```json
{
  "color": {
    "blue": {
      "500": { "$type": "color", "$value": "#3B82F6" }
    },
    "bg": {
      "primary": {
        "$type": "color",
        "$value": "{color.blue.500}"
      }
    }
  }
}
```

Синтаксис `{path.to.token}` — универсальный alias. Он резолвится на build-time.

### 3.4 Themes / modes (draft)

DTCG в 2026 ещё не финализировал theming spec. Current approach в инструментах — multiple files / multiple collections:

```
tokens/
├── primitives.json
├── semantic-light.json
├── semantic-dark.json
└── components.json
```

Figma Variables использует Collections с Modes (light/dark/brand-x), Tokens Studio — Sets.

---

## 4. Tokens Studio (Figma plugin)

**Tokens Studio** (tokens.studio) — главный authoring-tool для tokens в Figma. Плагин + Web studio.

### 4.1 Что умеет

- Определение tokens в JSON формате, UI-редактор, привязка к Figma Variables.
- Sets и Themes — мульти-brand, light/dark.
- Sync с GitHub, GitLab, Bitbucket, Azure DevOps — push/pull JSON.
- Math expressions: `{space.base} * 2`.
- Composition tokens: группы (shadow, typography).
- Figma Variables auto-sync.

### 4.2 Типичный workflow

```
1. Дизайнер создаёт/редактирует tokens в Tokens Studio plugin
2. Применяет к Figma компонентам (Variables bound to tokens)
3. Push to GitHub — JSON в репозиторий
4. CI: Style Dictionary build → CSS/iOS/Android
5. Dev подтягивает из npm / CocoaPods
6. Bug/change обнаружен в деве
7. Либо дизайнер правит в Figma → push
   либо дев правит JSON → pull в Figma
```

### 4.3 Pricing (2026)

- Free: личное использование, без sync.
- Pro: $6/user/мес — sync с Git, Themes.
- Enterprise: $20+/user — больше.

### 4.4 Альтернативы Tokens Studio

- **Specify** (specifyapp.com) — Design data platform, больше ориентирован на automated sync.
- **Supernova** (supernova.io) — documentation + tokens в одном.
- **Knapsack** (knapsack.cloud) — similar.
- **Figma Variables + own script** — self-rolled, без плагина. Работает, если команда в коде.

---

## 5. Style Dictionary (Amazon)

**Style Dictionary** (amzn.github.io/style-dictionary) — open-source build-tool от Amazon. Берёт JSON с tokens, экспортирует на все платформы.

### 5.1 Концепция

```
tokens/*.json
      │
      ▼
┌─────────────────┐
│ Style Dict      │  parse → resolve aliases → transform → format
│ pipeline        │
└─────────────────┘
      │
      ├─► build/web/tokens.css        (CSS custom properties)
      ├─► build/web/tokens.scss       (SCSS variables)
      ├─► build/web/tokens.js         (JS/TS)
      ├─► build/ios/Tokens.swift      (Swift constants)
      ├─► build/android/colors.xml    (Android resources)
      └─► build/web/tokens.json       (documentation)
```

### 5.2 Config пример

```js
// sd.config.js
module.exports = {
  source: ['tokens/**/*.json'],
  platforms: {
    css: {
      transformGroup: 'css',
      buildPath: 'build/web/',
      files: [{
        destination: 'tokens.css',
        format: 'css/variables'
      }]
    },
    ios: {
      transformGroup: 'ios-swift',
      buildPath: 'build/ios/',
      files: [{
        destination: 'Tokens.swift',
        format: 'ios-swift/class.swift',
        className: 'DesignTokens'
      }]
    },
    android: {
      transformGroup: 'android',
      buildPath: 'build/android/',
      files: [
        { destination: 'colors.xml', format: 'android/colors' },
        { destination: 'dimens.xml', format: 'android/dimens' }
      ]
    }
  }
};
```

### 5.3 Пример output

**Input** (`tokens/color.json`):

```json
{
  "color": {
    "blue": {
      "500": { "value": "#3B82F6" }
    },
    "bg": {
      "primary": { "value": "{color.blue.500.value}" }
    }
  }
}
```

**CSS output:**

```css
:root {
  --color-blue-500: #3B82F6;
  --color-bg-primary: #3B82F6;
}
```

**Swift output:**

```swift
public class DesignTokens {
    public static let colorBlue500 = UIColor(red: 0.231, green: 0.510, blue: 0.965, alpha: 1)
    public static let colorBgPrimary = UIColor(red: 0.231, green: 0.510, blue: 0.965, alpha: 1)
}
```

**Android XML:**

```xml
<resources>
    <color name="color_blue_500">#FF3B82F6</color>
    <color name="color_bg_primary">#FF3B82F6</color>
</resources>
```

### 5.4 Transforms

Style Dictionary — набор трансформаций:
- `attribute/cti` — парсит имя `color.blue.500` → category/type/item/subitem.
- `color/hex`, `color/rgb`, `color/UIColor` — конверсии.
- `size/px`, `size/rem`, `size/dp` — размерные.
- `name/kebab`, `name/camel` — именование.

Можно писать custom transforms/formats.

### 5.5 Альтернативы Style Dictionary

- **Theo** (Salesforce) — старее, Python/Ruby-first; сейчас maintenance-mode.
- **Cosmos** (Superhuman) — closed, не общедоступен.
- **Supernova export** — commercial, с UI.
- **Specify** — closed, commercial.
- **Own script** (Node.js + fs) — часто достаточно для простых случаев.

---

## 6. End-to-end pipeline: Figma → production

```
┌─────────────────────────────────────────────────────────────┐
│ DESIGNER                                                     │
│  ├── Figma file + Variables                                  │
│  └── Tokens Studio plugin                                    │
└─────────────────────────────────────────────────────────────┘
              │ Push via plugin
              ▼
┌─────────────────────────────────────────────────────────────┐
│ GITHUB REPO  (source of truth)                               │
│  tokens/                                                     │
│  ├── primitives/                                             │
│  │   ├── color.json                                          │
│  │   ├── space.json                                          │
│  │   └── typography.json                                     │
│  ├── semantic/                                               │
│  │   ├── light.json                                          │
│  │   └── dark.json                                           │
│  └── components/                                             │
│      └── button.json                                         │
└─────────────────────────────────────────────────────────────┘
              │ PR → merge → trigger CI
              ▼
┌─────────────────────────────────────────────────────────────┐
│ CI (GitHub Actions)                                          │
│  1. Lint tokens (schema validation, DTCG)                    │
│  2. style-dictionary build                                   │
│  3. Run tests (contrast, reference integrity)                │
│  4. Publish npm package @acme/tokens                         │
│  5. Trigger downstream (web/ios/android repo update)         │
└─────────────────────────────────────────────────────────────┘
              │ consumed by
              ▼
┌──────────────┬──────────────┬──────────────┐
│ Web app      │ iOS app      │ Android app  │
│ CSS vars     │ Swift enum   │ XML resources│
│ @acme/tokens │ SPM          │ Maven        │
└──────────────┴──────────────┴──────────────┘
```

**Feedback loop:** dev обнаружил issue → PR к tokens repo → merge → обратно в Figma через Tokens Studio pull.

---

## 7. Theming через semantic tokens

### 7.1 Light / Dark

Primitive один на обе темы:

```json
{
  "color": {
    "slate": {
      "50":  { "$value": "#F8FAFC" },
      "100": { "$value": "#F1F5F9" },
      "900": { "$value": "#0F172A" }
    }
  }
}
```

Semantic — два файла:

```json
// semantic-light.json
{
  "color": {
    "bg": {
      "primary": { "$value": "{color.slate.50}" },
      "elevated": { "$value": "{color.white}" }
    },
    "text": {
      "primary": { "$value": "{color.slate.900}" }
    }
  }
}

// semantic-dark.json
{
  "color": {
    "bg": {
      "primary": { "$value": "{color.slate.900}" },
      "elevated": { "$value": "{color.slate.800}" }
    },
    "text": {
      "primary": { "$value": "{color.slate.50}" }
    }
  }
}
```

Output CSS:

```css
:root {
  --color-bg-primary: #F8FAFC;
  --color-text-primary: #0F172A;
}

[data-theme="dark"] {
  --color-bg-primary: #0F172A;
  --color-text-primary: #F8FAFC;
}
```

Компонент использует `var(--color-bg-primary)` и не знает, какая тема.

### 7.2 Multi-brand

Те же primitives (возможно разные палитры), semantic mapping для каждого бренда:

```
tokens/
├── primitives/
│   ├── brand-a.json  (свои blue/red/...)
│   └── brand-b.json
├── semantic/
│   ├── brand-a-light.json
│   ├── brand-a-dark.json
│   ├── brand-b-light.json
│   └── brand-b-dark.json
```

Style Dictionary билдит разные bundles.

### 7.3 High-contrast

Отдельный semantic set, где контрасты усилены:

```json
// semantic-light-hc.json
{
  "color": {
    "text": {
      "muted": { "$value": "{color.slate.700}" }  // вместо slate.500
    }
  }
}
```

Users с a11y needs включают через `prefers-contrast: more` или app setting. См. [`../06_accessibility/02_contrast_typography_a11y.md`](../06_accessibility/02_contrast_typography_a11y.md).

---

## 8. Naming conventions

### 8.1 Структура имени

Канон от Nathan Curtis (EightShapes):

```
category - concept - property - variant - state - scale
```

Примеры:
- `color-text-primary` — category=color, property=text, variant=primary.
- `color-bg-danger-hover` — plus state=hover.
- `space-padding-inline-md` — property=padding, direction=inline, scale=md.
- `button-primary-bg-hover` — component=button, variant=primary, property=bg, state=hover.

### 8.2 Правила

1. **Иерархия от общего к частному.** `color-text-primary`, не `primary-text-color`.
2. **Kebab-case.** `color-bg-primary`, не `colorBgPrimary` (в JSON nested — camelCase не нужен).
3. **Не использовать значения.** `color-text-secondary`, не `color-gray-600-text` (после редизайна текст может стать не gray).
4. **Шкала T-shirt (xs/sm/md/lg/xl)** — для размеров. Числовая — для palette (50–900).
5. **Avoid optical names.** Не `color-light-blue`, лучше `color-blue-300`.
6. **State suffix в конце.** `-hover`, `-active`, `-disabled`, `-focus`.

### 8.3 Красные флаги именования

- `color-primary` — что primary, bg или text? Добавить уровень.
- `color-brand` — слишком общо, расширить: `color-bg-brand`, `color-text-brand`.
- `space-10` вместо `space-sm/md/lg` — при resize темы tokens не релаивятся.
- `blue-button-color` — три ошибки в одном: порядок, primitive-bind, специфика.

---

## 9. Figma Variables и tokens

### 9.1 Как соотносятся

Figma Variables (GA 2023) — native способ хранить токены в Figma. Поддерживают:
- Типы: Color, Number, String, Boolean.
- Collections: группы переменных.
- Modes: варианты (light/dark, brand-a/brand-b).
- Scopes: ограничение, где можно применить (fill / stroke / corner radius).

### 9.2 Маппинг на DTCG

| Figma | DTCG |
|-------|------|
| Collection | Group |
| Variable | Token |
| Mode | Theme variant |
| Color variable | `$type: color` |
| Number variable | `$type: dimension` или `number` |
| String variable | `$type: string` (custom) |

Figma не полностью DTCG-compliant из коробки, но Tokens Studio и Code Connect нормализуют.

### 9.3 Variables в Figma — ограничения

- Typography tokens нельзя полноценно: `font-family`, `font-size`, `font-weight` — отдельные Variables, но нет composite-token (придёт в 2026).
- Shadow / transition — пока не variables (работа идёт).
- Нет nested aliases глубже 1 уровня (ограничено, но хватает).

### 9.4 Publishing Variables

Variables публикуются как часть Figma library. Другие файлы импортируют и используют. Mode switching делается per-instance.

См. [`../07_tools_stack/02_figma_mastery.md`](../07_tools_stack/02_figma_mastery.md).

---

## 10. Tools

### 10.1 Authoring

- **Tokens Studio** — Figma plugin + Web, main authoring tool.
- **Figma Variables** — native, без плагинов.
- **Specify** — design data platform.
- **Supernova** — authoring + docs.

### 10.2 Build / Transform

- **Style Dictionary** (Amazon) — de facto standard, open-source.
- **Theo** (Salesforce) — устарел, но есть in legacy.
- **@cobalt-ui** — modern DTCG-compliant, растёт.
- **Terrazzo** — новый TS-first builder.

### 10.3 Validation / Lint

- **ajv** schema validation по DTCG spec.
- **token-lint** (community) — правила naming.
- **Chromatic visual regression** — обнаруживает regressions после tokens change.

### 10.4 Storage / Sync

- **GitHub** — JSON в Git. Pull requests как governance.
- **Specify**, **Supernova**, **Knapsack** — managed sync.

---

## 11. Red flags / частые ошибки

1. **Хардкод primitive в компоненте.** `background: #3B82F6` вместо `var(--color-bg-primary)` — ломается theming.
2. **Semantic = primitive alias 1:1.** `color-bg-primary` всегда `color-blue-500`, никаких themes — зачем semantic-уровень.
3. **Слишком тонкая категоризация.** `color-text-primary-on-primary-bg-hover` — имя длиннее значения.
4. **Component tokens без semantic.** `button-primary-bg = #3B82F6` прямо — при новом Button-варианте копипаста.
5. **Нет validation pipeline.** Опечатка `color-bg-primry` не ловится до production.
6. **Figma → code манual sync.** Дизайнер правит, никто не знает, что код расходится.
7. **Mode switching через class без data-attribute.** `.dark` на body — не работает для per-component theming.
8. **Tokens published как CSS only.** iOS / Android разработчики пересобирают руками.
9. **Semantic-имена с брендом:** `color-bg-acme-blue` — не годится для multi-brand.
10. **Одна collection со всеми ролями.** Primitives + semantic + component в одной куче.
11. **Tabular numbers не в tokens.** Типографика не описана — разработчики разбираются каждый раз.
12. **Переименование без deprecation.** `space-md → spacing-4` в одном PR → падает в проде.
13. **Нет $description.** Через полгода никто не помнит, что `color-bg-elevated` значит.
14. **References не резолвятся build-time.** В runtime разбираться в alias-chain — perf hit.
15. **Dark mode как afterthought.** Primitive добавлены «для темной», semantic — нет; все компоненты чинятся ручно.

---

## 12. Practical workflow: внедрение tokens с нуля

1. **Audit текущих CSS / Figma.** Найти все `#хх`, все `16px`, все `0.8s`. Excel-таблица: сколько уникальных.
2. **Build primitive palette.** 50–150 цветов (9 shades × 10–15 hues + neutrals), 10–15 spacing, 5–7 radius, 5 durations.
3. **Define semantic.** 30–60 tokens: bg-primary/secondary/surface/elevated/inverse, text-primary/secondary/muted/inverse, border-default/strong/focus, feedback-success/warning/danger/info. Для spacing — xs/sm/md/lg/xl.
4. **Пропустить component-level** на старте. Вводится, когда Button имеет 8+ variants и semantic-слоя не хватает.
5. **Figma Variables + Tokens Studio.** Authoring.
6. **GitHub repo `@acme/tokens`.** JSON + Style Dictionary config.
7. **CI: build + publish npm.** `@acme/tokens/css`, `@acme/tokens/js`.
8. **Migrate components.** Замена hardcoded на `var(--...)`. Начинай с atoms.
9. **Dark theme.** Сначала semantic-dark.json, компоненты не трогать.
10. **Docs.** Tokens в zeroheight / Supernova — human-readable описания. См. [`04_documentation_governance.md`](04_documentation_governance.md).

Время на full token system для MVP-продукта: 3–6 недель senior-дизайнера + 1 frontend. Для enterprise-scale (multi-brand) — 3–6 месяцев.

---

## 13. Cheat sheet

| Задача | Решение |
|--------|---------|
| Theming light/dark | Semantic tokens с двумя modes |
| Multi-brand | Primitive + semantic per бренд |
| A11y high-contrast | Semantic set с усиленными значениями |
| Rebrand без переписывания UI | Поменять primitives, semantic rebind |
| Cross-platform | Style Dictionary export → CSS + Swift + XML |
| Figma ↔ code sync | Tokens Studio + GitHub + Style Dictionary |
| Документация tokens | zeroheight / Supernova / Storybook addon |
| Regression после change | Chromatic visual regression |
| Hot swap дизайна | CSS variables (no rebuild required) |

---

## 14. Further reading

- [Design Tokens Community Group (W3C DTCG)](https://design-tokens.github.io/community-group/format/) — официальная спецификация.
- [Style Dictionary docs](https://amzn.github.io/style-dictionary/) — Amazon open-source builder.
- [Tokens Studio docs](https://docs.tokens.studio) — Figma plugin.
- [Nathan Curtis: Naming Design Tokens](https://medium.com/eightshapes-llc/naming-tokens-in-design-systems-9e86c7444676) — каноническая статья про именование.
- [Intro to Design Tokens (Jina Anne, Salesforce)](https://www.youtube.com/watch?v=wtTstdiBuUk) — первое объяснение от автора термина.
- [Figma Variables guide](https://help.figma.com/hc/en-us/articles/15339657135383) — native Figma tokens.
- [Practical Design Tokens book (Louis Chenais)](https://www.practicaldesigntokens.com) — книга 2024, end-to-end.
- [Cobalt UI](https://cobalt-ui.pages.dev) — modern DTCG-compliant builder, alternative к Style Dictionary.

---

## Cross-references

- [`01_atomic_design.md`](01_atomic_design.md) — tokens как L0 под atoms.
- [`03_component_architecture.md`](03_component_architecture.md) — как компоненты потребляют tokens.
- [`04_documentation_governance.md`](04_documentation_governance.md) — документирование tokens.
- [`05_theming_versioning.md`](05_theming_versioning.md) — theming через semantic, versioning tokens.
- [`../04_ui_design/02_color_theory.md`](../04_ui_design/02_color_theory.md) — палитры для primitives.
- [`../04_ui_design/01_typography.md`](../04_ui_design/01_typography.md) — typography tokens.
- [`../04_ui_design/03_layout_grids_spacing.md`](../04_ui_design/03_layout_grids_spacing.md) — space tokens.
- [`../06_accessibility/02_contrast_typography_a11y.md`](../06_accessibility/02_contrast_typography_a11y.md) — WCAG и semantic tokens.
- [`../07_tools_stack/02_figma_mastery.md`](../07_tools_stack/02_figma_mastery.md) — Figma Variables.

---

## Changelog

- **2026-04-20** — создан как часть roadmap. Покрывает 3-уровневую модель (primitive/semantic/component), W3C DTCG, Tokens Studio, Style Dictionary, end-to-end pipeline, theming, naming, Figma Variables.
