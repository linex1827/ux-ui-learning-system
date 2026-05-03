# DTCG Design Tokens — состояние спецификации и инструментов на 2026

## TL;DR

DTCG (Design Tokens Community Group, W3C) — стандарт для design tokens. **2025-10-28** опубликована первая стабильная версия Format Module — `v2025.10` (она же DTCG 1.0). Это уровень Candidate Recommendation: финальный `$type` каталог (color, dimension, fontFamily, fontWeight, duration, cubicBezier, number, strokeStyle, border, transition, shadow, gradient, typography), JSON-формат, alias через `{group.token}`. Параллельно в drafts: **Resolver Module 2025.10** (themes/modes — light/dark, mobile/desktop, reduced-motion). Tooling-zoo: **Style Dictionary 4.x** (DTCG-compatible, но `v2025.10` пока в работе для v5), **Tokens Studio 2.x** (DTCG default), **Cobalt UI** (DTCG-first, чище SD), **Terrazzo** (новый игрок). Migration legacy → DTCG: добавить `$type`/`$value`, переименовать alias-синтаксис, прогнать через converter (Tokens Studio плагин или `cobalt convert`).

---

## 1. Что такое DTCG и почему это важно

**DTCG (Design Tokens Community Group)** — рабочая группа при W3C, фиксирующая формат design tokens в JSON. Цель: один файл, переносимый между Figma, Style Dictionary, Tailwind, iOS, Android.

До DTCG каждый инструмент использовал свой формат (Style Dictionary, Theo, Diez, Tokens Studio legacy). Tokens из Figma не открывались в Style Dictionary без converter; ребрендинг ломал три пайплайна.

**Что фиксирует DTCG:**

1. **JSON структура** с обязательными `$type` и `$value` на каждом токене.
2. **Alias-синтаксис** — `{group.token}` вместо платформенных `var(--x)` или `$x`.
3. **Group nesting** — иерархия через вложенные объекты, без отдельного namespace.
4. **Composite tokens** — typography, shadow, gradient, border как объекты.

Backend-аналогия: DTCG ≈ OpenAPI Spec для дизайна. До OpenAPI каждый писал REST-доку как хотел; после — генератор клиентов из YAML на 12 языков. DTCG = source-of-truth JSON, из которого генерируются CSS / Swift / XML / Compose.

---

## 2. Формат Module 2025.10 — что внутри

**Дата релиза:** 2025-10-28. Статус: **Candidate Recommendation** (стабильная для имплементации).

### 2.1 Финальный $type каталог

| `$type` | Что описывает | Пример `$value` |
|---------|---------------|-----------------|
| `color` | Цвет с цветовым пространством | `{ "colorSpace": "srgb", "components": [0.23, 0.51, 0.96], "alpha": 1 }` или `"#3B82F6"` |
| `dimension` | Размер с единицей | `{ "value": 16, "unit": "px" }` |
| `fontFamily` | Семейство шрифтов | `["Inter", "system-ui", "sans-serif"]` |
| `fontWeight` | Вес шрифта | `400` или `"medium"` |
| `duration` | Длительность анимации | `{ "value": 250, "unit": "ms" }` |
| `cubicBezier` | Easing | `[0.4, 0.0, 0.2, 1]` |
| `number` | Безразмерное число | `1.5` (line-height multiplier) |
| `strokeStyle` | Стиль обводки | `"solid"` или объект с dashArray |
| `border` | Composite: width + style + color | `{ "color": "{color.border.subtle}", "width": "{dimension.1}", "style": "solid" }` |
| `transition` | Composite: duration + easing + delay | `{ "duration": "{duration.fast}", "delay": "{duration.0}", "timingFunction": "{cubicBezier.easeOut}" }` |
| `shadow` | Composite: x + y + blur + spread + color | `{ "color": "...", "offsetX": "...", "offsetY": "...", "blur": "...", "spread": "..." }` |
| `gradient` | Composite: stops | `[{ "color": "...", "position": 0 }, { "color": "...", "position": 1 }]` |
| `typography` | Composite: fontFamily + size + weight + lineHeight + letterSpacing | объект из 5 полей |

### 2.2 Базовая структура токена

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
    "background": {
      "primary": {
        "$type": "color",
        "$value": "{color.blue.500}",
        "$description": "Default surface background"
      }
    }
  }
}
```

### 2.3 Alias-синтаксис

Reference на другой токен через фигурные скобки и dot-path: `"{color.blue.500}"`. Resolver разрешает рекурсивно при build.

**Запрещено:** circular references (`a → b → a`). Validator должен ловить.

### 2.4 Что изменилось vs draft до 2025.10

- `color` теперь **обязан** содержать `colorSpace` для accuracy (sRGB / display-p3 / rec2020).
- `dimension` строго объект `{value, unit}` — больше не `"16px"` строкой.
- `fontWeight` принимает и numeric (100–900), и keyword (`"regular"`, `"bold"`).
- Composite tokens (typography, shadow) — финализированы.

---

## 3. Resolver Module — themes & modes (draft, не stable)

**Resolver Module** — параллельная спецификация для multi-context tokens. Статус на 2026-05: **draft, preview**.

### 3.1 Зачем нужен resolver

Format Module описывает один статичный набор. В реальности нужно:
- Light / dark / high-contrast темы
- Mobile / tablet / desktop scale
- Reduced-motion режим (animations off)
- Color-blindness alternative palette

До resolver — каждый делал «по-своему»: Tokens Studio через `themes`, Style Dictionary через separate JSON files, Tailwind через `dark:` prefix. Resolver унифицирует.

### 3.2 Концепция modes

Токен описывает значения **для разных контекстов** в одном месте:

```json
{
  "color": {
    "background": {
      "primary": {
        "$type": "color",
        "$value": {
          "light": "#FFFFFF",
          "dark": "#0A0A0A",
          "high-contrast": "#000000"
        }
      }
    }
  }
}
```

Resolver на build-time выбирает нужное значение по активному mode и генерирует отдельный output (`tokens.light.css`, `tokens.dark.css`).

### 3.3 Permutations

Поддерживается комбинация: `theme × density × motion`. 8 валидных комбинаций → 8 output-bundle'ов, каждый минимальный (только токены с реальными отличиями).

### 3.4 Когда ждать stable

Прогноз: **2026 H2 → 2027 H1** (по аналогии с Format Module — он шёл от draft до stable ~3 года). До stable — экспериментировать в Tokens Studio (поддерживает свою версию modes) и Cobalt (close-to-spec implementation).

<!-- CONFIDENCE: MEDIUM — прогноз основан на ритме DTCG, official roadmap не публикуется -->

---

## 4. Tooling 2026 — обзор

### 4.1 Style Dictionary 4.x — индустриальный стандарт

**Кто:** Amazon. **Версия:** 4.x (2024 → 2025 серия), v5 в разработке.

**DTCG support:**
- v4: **first-class DTCG support** включён, можно работать в DTCG или в legacy Style Dictionary формате — но не миксовать в одном инстансе.
- v4: **format `2025.10` пока не полностью поддержан** — work-in-progress в v5 (issue #1590 на GitHub).
- v5: будет align с финальной DTCG спекой.

**Сильные стороны:**
- Самый большой ecosystem платформ: web, iOS (Swift, Objective-C), Android (XML, Compose), Flutter, React Native, Sketch palettes.
- Кастомизируемые transforms и formats — можно вывести в любой формат.
- Поддержка от Amazon, миллионы download/неделю.

**Слабые стороны:**
- Verbose configuration — для кастомизации часто пишешь JS-handlers.
- Legacy формат требует top-level группировки (`color` верхний ключ обязателен).
- Не все advanced DTCG token types (gradient, typography composite) полно реализованы.

**Когда брать:** проект уже на Style Dictionary, нужны iOS/Android вместе с web, опытная команда не боится JS-конфигов.

### 4.2 Tokens Studio for Figma 2.x — authoring + bridge

**Кто:** Tokens Studio (бывш. Figma Tokens). **Версия плагина:** 2.x.

**DTCG support:**
- **Default format** — теперь DTCG (W3C), legacy переключается опционально.
- Импорт/экспорт DTCG JSON напрямую.
- Sync с Git (GitHub, GitLab, Bitbucket — limit поднят до 100 branches в API call).

**Что умеет:**
- **Authoring tokens прямо в Figma** — UI для создания, редактирования, организации.
- **Apply tokens на слои** — link Figma styles/variables к tokens.
- **Themes & modes** — поддержка multi-mode (своя реализация, близкая к Resolver draft).
- **Math expressions** — `{base} * 1.5` для калькуляций.
- **Boolean tokens** — для `leadingTrim` и других флагов.

**Workflow:**
1. Дизайнер пишет/редактирует tokens в Figma через плагин.
2. Tokens Studio пушит JSON в Git.
3. Style Dictionary / Cobalt / custom build на CI генерит платформенные файлы.
4. Frontend подтягивает обновлённые `tokens.css`.

**Pricing 2026:** Free (single user, base features), Pro ~$15/user/month за collaboration + sync. Уточнять на https://tokens.studio/pricing.

<!-- CONFIDENCE: MEDIUM — pricing меняется чаще раза в год -->

### 4.3 Cobalt UI — DTCG-first, минимализм

**Кто:** Drew Powers + open source. **Подход:** «как можно ближе к DTCG спеке».

**DTCG support:**
- Implementation as close to spec as possible — поддерживает `v2025.10` ближе всех.
- Полный набор token types включая gradient, typography, shadow.

**Outputs:** CSS, Sass, JS/TS, JSON universal, Tailwind config.

**Сильные стороны:**
- Меньше boilerplate чем Style Dictionary.
- Validator находит spec violations.
- `cobalt convert` — миграция Style Dictionary → DTCG.

**Слабые стороны:**
- Нет iOS/Android native outputs (только web + JSON для дальнейшей трансформации).
- Меньше community / меньше plugins чем Style Dictionary.

**Когда брать:** web-only проект, важна чистая DTCG, не нужны нативные платформы.

### 4.4 Terrazzo — новый игрок

**Кто:** Terrazzo team. **Позиция:** modern build pipeline для DTCG.

**Особенности:**
- DTCG-native, fast Vite-style watch mode.
- Plugin architecture: добавляешь plugins для CSS, Sass, JS, Tailwind.
- TypeScript types из tokens автоматически.

**Когда брать:** новый проект, любишь Vite/Vitest dev experience, готов на bleeding edge.

### 4.5 Сравнительная матрица

| Критерий | Style Dictionary 4 | Tokens Studio 2 | Cobalt UI | Terrazzo |
|----------|--------------------|------------------|-----------|----------|
| **DTCG v2025.10** | ~ (v5 in progress) | ✓ | ✓ | ✓ |
| **Authoring в Figma** | — | ✓ | — | — |
| **Web outputs (CSS/Sass/JS)** | ✓ | через build tool | ✓ | ✓ |
| **iOS/Android native** | ✓ | через build tool | — | — |
| **Themes/modes** | через configs | ✓ | ✓ (DTCG draft) | ✓ |
| **Gradient/shadow/typography composite** | ~ | ✓ | ✓ | ✓ |
| **Git sync** | через CI | ✓ (built-in) | через CI | через CI |
| **Validator** | basic | ✓ | ✓ (strict) | ✓ |
| **Maturity** | Senior | Senior | Middle | Junior |
| **Команда «без иконок» (1 dev)** | overkill | ✓ | ✓ | ~ |

Легенда: `✓` нативно, `~` частично/через workaround, `—` нет.

---

## 5. Migration: legacy tokens → DTCG

### 5.1 Сценарий A: Style Dictionary legacy → DTCG

**Исходник (SD legacy):**

```json
{
  "color": {
    "primary": { "value": "#3B82F6", "comment": "Brand blue" }
  }
}
```

**Целевой DTCG:**

```json
{
  "color": {
    "primary": {
      "$type": "color",
      "$value": "#3B82F6",
      "$description": "Brand blue"
    }
  }
}
```

**Шаги:**
1. `npm i -D @cobalt-ui/cli`
2. `npx cobalt convert tokens.json --from style-dictionary --to dtcg --out tokens-dtcg.json`
3. Прогнать validator: `npx cobalt validate tokens-dtcg.json`
4. Обновить build pipeline (Style Dictionary 4 в DTCG mode или Cobalt).
5. Регрессировать выходы — diff old CSS vs new CSS.

### 5.2 Сценарий B: Tailwind config → DTCG

Tailwind `theme.extend.colors` — JS-объект, не tokens. Нужно:
1. Экстрагировать в JSON через скрипт.
2. Обернуть в DTCG структуру (`$type: color`, `$value`).
3. Из DTCG генерировать обратно `tailwind.config.js` через Cobalt plugin или Style Dictionary preset.

**Итого:** Tailwind становится consumer-ом tokens, не источником.

### 5.3 Сценарий C: Tokens Studio legacy → DTCG

В Figma → Tokens Studio плагин → Settings → Token format → переключить с Legacy на W3C DTCG. Plugin перепишет файл под спеку. Перепроверить математику alias'ов.

### 5.4 Чеклист миграции

- [ ] Backup исходных tokens (commit/branch)
- [ ] Convert через Cobalt или вручную для контроля
- [ ] Validate (нет circular refs, все `$type` корректны)
- [ ] Build на новом pipeline → diff outputs
- [ ] Smoke test в Storybook / staging
- [ ] Обновить CI / docs / contributors
- [ ] Drop legacy tokens из репо

---

## 6. Themes & multi-mode workflow на 2026

Поскольку Resolver Module ещё draft, в проде используется одна из 3 стратегий.

### 6.1 Стратегия 1: Tokens Studio themes (production-ready)

В Tokens Studio есть UI для themes — присваиваешь tokens к группам (`light`, `dark`, `density-compact`, `density-comfortable`). При экспорте — отдельный JSON на каждую theme.

**Pros:** работает сейчас, no-code для дизайнеров.
**Cons:** не DTCG спека, при переезде на Resolver Module — конвертация.

### 6.2 Стратегия 2: Style Dictionary multi-source

Несколько JSON-файлов: `tokens.base.json`, `tokens.light.json`, `tokens.dark.json`. SD merges по precedence.

```js
// config.json
{
  "source": ["tokens/base.json", "tokens/light.json"],
  "platforms": { "css": { "buildPath": "dist/light/" } }
}
```

Запускается дважды — для light и для dark.

**Pros:** maximum control, любая комбинация.
**Cons:** verbose configs, easy сломать porqedence.

### 6.3 Стратегия 3: Cobalt + DTCG draft modes

Cobalt поддерживает modes из draft Resolver Module. Описываешь modes в `tokens.json`, Cobalt генерит outputs per mode.

**Pros:** на пути к будущему стандарту.
**Cons:** draft меняется — может сломать совместимость.

---

## 7. Practice: 1-day setup для нового проекта

### 7.1 Минимальный pipeline

```
Figma (design) → Tokens Studio plugin (authoring) → Git (JSON) → Style Dictionary 4 (build) → CSS variables → Tailwind / vanilla CSS
```

**Шаги:**

```bash
# 1. Init project
npm init -y
npm i -D style-dictionary

# 2. Создать tokens.json (DTCG формат)
mkdir tokens
# tokens/colors.json, tokens/spacing.json, tokens/typography.json

# 3. Конфиг
# config.json с DTCG-mode
```

```json
{
  "source": ["tokens/**/*.json"],
  "preprocessors": ["dtcg"],
  "platforms": {
    "css": {
      "transformGroup": "css",
      "buildPath": "dist/",
      "files": [{ "destination": "tokens.css", "format": "css/variables" }]
    }
  }
}
```

```bash
# 4. Build
npx style-dictionary build

# Результат: dist/tokens.css с :root { --color-blue-500: #3B82F6; ... }
```

### 7.2 Critical: NPM-пакет для distribution

Tokens идут как **отдельный npm-пакет** (`@yourorg/tokens`):
- Версионирование по SemVer (color rename = major; добавление token = minor; fix typo = patch)
- Consumers подписываются на patch/minor, контролируют major вручную
- CI/CD автопубликует на merge в main с changeset

### 7.3 GitHub Actions pipeline

```yaml
# .github/workflows/build-tokens.yml
on:
  push:
    paths: [ 'tokens/**' ]
jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
      - run: npm ci
      - run: npx style-dictionary build
      - run: npm test          # validator + visual regression если есть
      - run: npx changeset publish
```

---

## 8. Red flags при работе с DTCG

1. **Использовать draft format в проде до stable** — если сегодня выберешь draft Resolver, через 6 месяцев будет breaking change. Используй authored stable spec + workaround для themes.
2. **Миксовать DTCG и legacy в одном инстансе** — Style Dictionary 4 явно запрещает; ошибки при build будут невнятные.
3. **Composite tokens для всего** — `typography` объект удобен, но `$type: typography` хуже поддержан tooling-ом, чем разнесённые `fontSize` + `fontWeight` + `lineHeight`. Проверь outputs до commit'а.
4. **Игнорировать `colorSpace`** — `"#3B82F6"` без явного `colorSpace: srgb` в проектах с display-p3 будет рендериться неточно. На Apple Pro Display видно.
5. **Token name без semantic слоя** — `color-blue-500` в компонентах напрямую = ребрендинг невозможен. Всегда добавляй semantic layer (`color-bg-primary → color-blue-500`).
6. **Без validator в CI** — circular alias или missing `$type` упадёт в проде. Прогоняй `cobalt validate` или эквивалент.
7. **Pretend everything is `$type: color`** — `border-radius` это `dimension`, не `number`. Tooling будет генерировать неверный CSS.

---

## Further reading

- [Design Tokens Format Module 2025.10](https://www.designtokens.org/tr/2025.10/format/) — официальная стабильная спека (W3C, Oct 2025)
- [Design Tokens Resolver Module 2025.10 (draft)](https://www.designtokens.org/tr/drafts/resolver/) — themes/modes preview
- [Design Tokens Community Group spec announcement](https://www.w3.org/community/design-tokens/2025/10/28/design-tokens-specification-reaches-first-stable-version/) — release notes 2025-10-28
- [Style Dictionary docs — DTCG support](https://styledictionary.com/info/dtcg/) — как использовать DTCG mode в SD 4.x
- [Style Dictionary v5 issue #1590 — DTCG v2025.10 alignment](https://github.com/style-dictionary/style-dictionary/issues/1590) — статус полной поддержки
- [Tokens Studio — W3C DTCG vs Legacy](https://docs.tokens.studio/manage-settings/token-format) — формат-переключатель
- [Cobalt UI documentation](https://cobalt-ui.pages.dev/) — DTCG-first build tool
- [Terrazzo DTCG guide](https://terrazzo.app/docs/guides/dtcg/) — modern alternative
- [Cobalt vs Style Dictionary — discussion](https://www.nickyt.co/videos/style-dictionary-vs-cobalt-for-design-tokens-kaelig-deloumeau-prigent/) — by Kaelig (ex-SD lead)

## Cross-references

- `../05_design_systems/design_tokens.md` — основы 3-уровневой модели tokens (откуда читать первым)
- `../05_design_systems/theming_versioning.md` — themes и multi-brand на tokens
- `../05_design_systems/atlassian_design_system.md` — пример продакшн-токенов в больших DS
- `../07_design_tools/figma_mastery.md` — Tokens Studio в контексте Figma workflow

## Changelog

- 2026-05-03 — создан
