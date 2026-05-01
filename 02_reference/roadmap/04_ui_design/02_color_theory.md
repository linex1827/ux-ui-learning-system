# 02 — Цвет: модели, палитры, semantic tokens, dark mode

## TL;DR

Забудь HEX как «единственное представление». Работай в HSL (понятная регулировка), храни в OKLCH (perceptually uniform, 2024+ стандарт). Палитра = 1 brand + 1–2 accent + 9–11 нейтралов + 4 semantic (success/warning/error/info). Контраст body ≥ 4.5:1 (WCAG AA). Dark mode — это не «инвертировать цвета», это отдельная палитра с приподнятыми surface'ами и десатурированными акцентами. Leonardo + OKLCH-инструменты делают весь процесс воспроизводимым.

---

## 1. Зачем цвет — теория

Цвет в UI выполняет четыре функции:

1. **Идентификация** — brand-узнаваемость (Spotify зелёный, Stripe фиолетовый).
2. **Иерархия и фокус** — primary action кнопка должна выделяться.
3. **Семантика** — красное = ошибка, зелёное = успех (но не для всех cultures).
4. **Эмоция / атмосфера** — тёплая палитра на маркетплейсе еды, холодная в финтехе.

Backend-аналогия: цвет ≈ enum-значение. Если у тебя `red`, `crimson`, `error-500`, `danger` означают одно — ты не контролируешь систему. Цветовая палитра — это **типизированный словарь** с правилами применения.

---

## 2. Цветовые модели: что использовать в 2026

### HEX (`#1A73E8`)
- Хорошо для **передачи** значения (короткая запись).
- Плохо для **манипуляций**: `#1A73E8` → как сделать на 10% темнее? Невозможно глядя на код.

### RGB (`rgb(26, 115, 232)`)
- То же самое, что HEX, в десятичной форме.
- Плохо: 0–255 не интуитивно, не perceptual.

### HSL (`hsl(214, 82%, 51%)`)
- **H** — hue (цветовой тон) 0–360°
- **S** — saturation (насыщенность) 0–100%
- **L** — lightness (светлота) 0–100%
- Хорошо: меняешь L → получаешь оттенки одного цвета. Меняешь H → крутишь на палитре.
- Плохо: lightness не perceptual. `hsl(60, 100%, 50%)` (жёлтый) и `hsl(240, 100%, 50%)` (синий) выглядят сильно разной светлоты, хотя L одинаковый.

### LCH / OKLCH (`oklch(70% 0.15 240)`)
- **L** — lightness (perceptually uniform)
- **C** — chroma (≈ насыщенность)
- **H** — hue
- **OKLCH** — улучшенная версия LCH (Björn Ottosson, 2020). Поддержана в CSS Color Module Level 4.
- Хорошо: одинаковые L = одинаковая воспринимаемая яркость. Идеально для палитр.
- Плохо: непривычно, не все devs/designers знают.
- **Поддержка браузеров**: 95%+ (Chrome 111+, Safari 16.4+, Firefox 113+).

**Рекомендация 2026:** строй палитру в OKLCH (через Leonardo / Huetone), храни tokens как OKLCH с HEX fallback'ом, регулируй в HSL когда мозг не сходит с привычного.

```css
:root {
  --color-primary: oklch(60% 0.18 254);
  --color-primary-hex: #2563eb; /* fallback */
}
```

---

## 3. Структура палитры

Хорошая палитра — **система**, не «5 любимых цветов».

```
PRIMITIVE (raw colors)         SEMANTIC (intent)              COMPONENT (specific)
─────────────────────          ───────────────────            ─────────────────────
blue-50  ─ blue-950           bg-primary                       button-primary-bg
gray-50  ─ gray-950           bg-secondary                     button-primary-hover
green-50 ─ green-950          fg-default                       input-border-focus
red-50   ─ red-950            fg-muted                         alert-error-bg
yellow-50 ─ yellow-950        border-default                   ...
                              border-error
                              accent
```

См. [`../05_design_systems/02_design_tokens.md`](../05_design_systems/02_design_tokens.md) — детальнее про слои tokens.

### Roles цветов

1. **Primary / Brand** — главный brand-цвет, кнопки, ссылки (1 цвет, 9–11 оттенков).
2. **Secondary** — поддержка, иногда отсутствует.
3. **Accent** — для редких выделений (можно опустить, если нет нужды).
4. **Neutrals / Gray** — фоны, текст, бордеры (9–11 оттенков, samый частоиспользуемый).
5. **Semantic** — success / warning / error / info (по 5–7 оттенков каждого).
6. **Surface levels** — для elevation (см. dark mode).

### Сколько оттенков в шкале

| Кол-во | Применение |
|--------|-----------|
| 5 (50, 200, 400, 600, 800) | Минимум, slim DS |
| 9 (50, 100, 200, 300, 400, 500, 600, 700, 800, 900) | Tailwind стандарт, оптимум |
| 11 (50, 100, 200…900, 950) | Material 3, Radix UI |
| 12 (Radix scale: 1–12) | Radix Colors — каждый шаг имеет назначение |

**Radix scale** заслуживает отдельного упоминания — каждый из 12 шагов имеет роль (1–2 фоны, 3–5 интерактивные элементы, 6–8 бордеры, 9–10 solid backgrounds, 11–12 текст). Хорошо изучить как mental model: [radix-ui.com/colors](https://www.radix-ui.com/colors).

---

## 4. Подбор палитры на практике

### Шаг 1. Brand color

- Выбираешь 1 hue, который определяет brand. Если работаешь на готовый бренд — берёшь оттуда.
- Для нового продукта: hue 200–250 (синий) — безопасно, доверие. Hue 140–170 — экологично/финансово. Hue 0–30 — энергично.

### Шаг 2. Генерация шкалы

Не делай это вручную. Используй tool:

- **[Leonardo by Adobe](https://leonardocolor.io)** — лучший для tokenized палитр, генерирует через contrast ratios.
- **[Huetone](https://huetone.ardov.me)** — RU-разработка, OKLCH-based, генерирует grids с фиксированной воспринимаемой светлотой.
- **[uicolors.app](https://uicolors.app)** — простой, Tailwind-style.
- **[Realtime Colors](https://realtimecolors.com)** — превью палитры на реальном UI.

Принцип Leonardo: ты задаёшь contrast ratios (например 1.2, 1.5, 2, 3, 4.5, 7, 12, 15) → tool генерирует оттенки с **гарантированным контрастом** на белом и чёрном фоне. Это решает проблему «50 не светлее 100».

### Шаг 3. Neutrals

- Чисто-серые `gray-500: #737373` — холодно, безопасно.
- Тёплые серые (slight красноватый) — Notion, Linear, Vercel.
- Холодные (slight синий) — corporate, Microsoft.
- Цветные нейтралы (slight tint от brand color) — современный приём, добавляет cohesion.

### Шаг 4. Semantic

- **Success**: green hue 140–160, не хирургический
- **Warning**: yellow/amber 35–50
- **Error**: red 0–15 (избегай чисто-красного, добавляй немного оранжевого для warmth)
- **Info**: blue 200–220, обычно != primary, чтобы не путать

### Шаг 5. Контраст-аудит

Прогнать все pairs (text on bg, button on bg) через checker. См. п. 6.

---

## 5. Tailwind / Radix как готовые палитры

90% продуктовых проектов в 2026 используют либо Tailwind palette, либо Radix Colors как стартовую точку. Не строй с нуля без необходимости.

**Tailwind v4** — OKLCH-based по умолчанию, 11-step scale, отлично работает кросс-платформенно.

**Radix Colors** — научный подход:
- 12 steps × light/dark × accessible variant.
- Шаги имеют **семантическое назначение** (см. [docs](https://www.radix-ui.com/colors/docs/palette-composition/scales)).
- Можно micked в свои tokens.

**Material 3** — Tonal palettes (13 tones × 5 roles), key colors + neutrals.

---

## 6. Контраст и WCAG

| Уровень | Соотношение | Применение |
|---------|-------------|-----------|
| WCAG AA normal text | 4.5:1 | Body, метки |
| WCAG AA large text | 3:1 | ≥18pt regular или ≥14pt bold |
| WCAG AAA normal | 7:1 | Высокие требования |
| WCAG AAA large | 4.5:1 | Высокие large text |
| Non-text (UI) | 3:1 | Иконки, focus rings, бордеры |

**APCA (Advanced Perceptual Contrast Algorithm)** — будущий стандарт WCAG 3, лучше учитывает тёмный текст на светлом vs наоборот, размер шрифта.

**Tools:**
- [WebAIM Contrast Checker](https://webaim.org/resources/contrastchecker/)
- [Stark](https://www.getstark.co) — Figma plugin
- [APCA Calculator](https://www.myndex.com/APCA/)
- Chrome DevTools → Elements → Computed → Contrast

См. также [`../06_accessibility/02_contrast_typography_a11y.md`](../06_accessibility/02_contrast_typography_a11y.md).

---

## 7. Color blindness

~8% мужчин и 0.5% женщин имеют какую-то форму дальтонизма.

| Тип | % населения | Что не различают |
|-----|-------------|------------------|
| Deuteranopia | ~6% (мужчины) | красный/зелёный (наиболее распространён) |
| Protanopia | ~2% | красный/зелёный (с другим смещением) |
| Tritanopia | ~0.01% | синий/жёлтый (редкий) |
| Achromatopsia | <0.001% | полная цветовая слепота |

**Принципы:**
1. **Никогда не передавай смысл только цветом.** Красная цифра падения курса + ↓ стрелка. Зелёный success badge + ✓ icon.
2. **Тестируй на симуляторах:**
   - Stark plugin (Figma) — vision simulator.
   - macOS → Settings → Accessibility → Display → Color Filters.
   - Chrome DevTools → Rendering → Emulate vision deficiencies.
3. **Не используй красный + зелёный рядом** для критических состояний (диагрэммы Diff в коде — классический случай).

---

## 8. Dark mode

### Не делай: «инвертировать цвета»

Просто `filter: invert(1)` ломает images, color shifts, контраст рушится.

### Делай: отдельная палитра

Dark mode — **отдельная схема значений semantic tokens**, primitive token shared.

```
SEMANTIC                LIGHT mode               DARK mode
bg-default              gray-50                  gray-950
bg-elevated             white                    gray-900
fg-default              gray-900                 gray-50
fg-muted                gray-600                 gray-400
border-default          gray-200                 gray-800
brand-bg                blue-600                 blue-500     ← десатурированный
brand-fg                white                    gray-50
```

### Принципы dark mode

1. **Не чистый чёрный (#000) фон** — слишком высокий контраст, eye strain. Используй `#0A0A0A` – `#1A1A1A` (gray-950, gray-900).
2. **Elevation = light, не shadow.** В light mode карточки приподнимаются shadows. В dark mode — **более светлым фоном** (surface-1 светлее surface-0).
3. **Десатурируй акценты.** Yandex синий `#0066FF` на тёмном — ядерный. Снизь saturation на 10–20%.
4. **Не делай text чисто-белым.** `#FFFFFF` бьёт по глазам. Используй `#E5E5E5` – `#F5F5F5`.
5. **Контраст 4.5:1 всё ещё нужен.** Светлый текст на тёмном — не значит автоматически читаемо.
6. **Brand color может оставаться или адаптироваться.** Stripe фиолетовый меняется минимально. Linear — заметно.

### Material 3 Surfaces

Material 3 ввёл **surface tonal elevation** — 6 уровней surface, каждый чуть светлее в dark mode, чуть темнее с tint в light mode. Хорошая модель для сложного UI с множественными overlays.

### Pitfalls dark mode

1. **Скриншоты, фото, иллюстрации** — фон 100% не подойдёт. Решения: добавить subtle border, padding, или backdrop.
2. **Color elevation vs shadow** — учитывай, что shadow на чёрном невидимы.
3. **Switch toggle** — давай user'у выбор (light/dark/system).
4. **Persist предпочтение** — `localStorage` + `prefers-color-scheme`.
5. **Chart colors** — отдельная палитра для charts, контрастная на dark.
6. **Disabled states** — в dark mode уменьшение opacity ≠ disabled. Используй другой fg color.

---

## 9. Tools (полный список)

**Подбор палитры:**
- [Leonardo (Adobe)](https://leonardocolor.io) — contrast-driven scale generator.
- [Huetone](https://huetone.ardov.me) — OKLCH grid с perceptual lightness.
- [uicolors.app](https://uicolors.app) — Tailwind-style палитры.
- [Realtime Colors](https://realtimecolors.com) — мгновенный preview UI.
- [Coolors](https://coolors.co) — быстрая генерация палитры.
- [Color Hunt](https://colorhunt.co) — inspiration.
- [Open Color](https://yeun.github.io/open-color/) — open-source основа.

**Контраст / a11y:**
- [WebAIM Contrast Checker](https://webaim.org/resources/contrastchecker/).
- [Polypane](https://polypane.app) — browser с встроенным a11y/contrast.
- [Stark plugin (Figma)](https://www.getstark.co) — color blindness simulator + contrast.
- [Contrast Grid](https://contrast-grid.eightshapes.com) — все pairs палитры в одной таблице.

**Цветовые модели:**
- [OKLCH Color Picker](https://oklch.com) — Evil Martians.
- [Color.review](https://color.review).
- [HSL Picker](https://hslpicker.com).

**Готовые системы:**
- [Radix Colors](https://www.radix-ui.com/colors).
- [Tailwind palette](https://tailwindcss.com/docs/customizing-colors).
- [Material 3 colors](https://m3.material.io/styles/color/system/overview).

---

## 10. Red flags / частые ошибки

1. **20+ оттенков серого** — нет shared scale, каждый дизайнер выбрал свой.
2. **`#000` body text на `#fff`** — слишком контрастно, eye strain. `#1a1a1a` лучше.
3. **Неосторожное использование красного для NEUTRAL elements** — звучит как ошибка.
4. **Зелёный = success / красный = ошибка без icon** — недоступно дальтоникам.
5. **Brand-цвет 100% saturation** — глаз быстро устаёт, плохо для CTA.
6. **Пиксель-перфектно подобранные цвета без semantic tokens** — невозможно поменять brand за 30 мин.
7. **Dark mode = инверсия** — ломается всё.
8. **Чисто чёрный фон в dark mode** — устаревший приём.
9. **Brand-цвет как `#FF6F00` без вариаций** — нет hover/active/disabled state.
10. **Контраст 3.5:1 на body text** — provably недоступно.
11. **«Все цвета имеют осмысленное название»** — `crimson`, `royal-blue`, `mint` — не масштабируется. Используй `red-500`, `blue-500`, `green-500`.
12. **Цветные нейтралы в системе для long-form чтения** — фон `#FFF8F0` (тёплый кремовый) утомляет.
13. **Тестировал палитру только на Mac display P3** — sRGB пользователи увидят тусклое.
14. **Disabled = opacity 50%** — рушит контраст и a11y.
15. **Hover state = opacity 80%** — теряется brand-цвет, выглядит не как hover.

---

## 11. Practical workflow для нового проекта

1. **Спросить про brand.** Существующие гайды? Логотип в каких цветах?
2. **Выбрать base hue + tone (warm/cool/neutral).**
3. **Генерация в Leonardo или Huetone** — 11-step scale brand + neutrals.
4. **Добавить semantic** — success/warning/error/info.
5. **Создать Figma Variables** — primitive (color/blue/500), semantic (color/bg/primary), component (button/primary/bg).
6. **Прогнать через Contrast Grid** — все pairs, видно проблемы.
7. **Сделать dark вариант** — semantic-tokens переопределяются.
8. **Тест color blindness** — Stark или Chrome DevTools.
9. **Документировать do/don't** — где какой цвет, где нельзя.
10. **Export tokens в JSON** через Tokens Studio (см. [`../05_design_systems/02_design_tokens.md`](../05_design_systems/02_design_tokens.md)).

---

## 12. Cheat sheet: minimal палитра

```
PRIMITIVES
─────────
gray:     50, 100, 200, 300, 400, 500, 600, 700, 800, 900, 950   (11)
brand:    50, 100, 200, 300, 400, 500, 600, 700, 800, 900, 950   (11)
green:    50, 200, 500, 700, 900                                  (5)  semantic-only
amber:    50, 200, 500, 700, 900                                  (5)
red:      50, 200, 500, 700, 900                                  (5)
blue:     50, 200, 500, 700, 900                                  (5)  info

SEMANTIC (light)
────────────────
bg-default:      gray-50
bg-elevated:     white
fg-default:      gray-900
fg-muted:        gray-600
fg-subtle:       gray-500
border-default:  gray-200
border-strong:   gray-300
brand-bg:        brand-600
brand-fg:        white
brand-bg-hover:  brand-700
success-bg:      green-50
success-fg:      green-700
warning-bg:      amber-50
warning-fg:      amber-700
error-bg:        red-50
error-fg:        red-700
info-bg:         blue-50
info-fg:         blue-700

SEMANTIC (dark)
───────────────
bg-default:      gray-950
bg-elevated:     gray-900
fg-default:      gray-50
fg-muted:        gray-400
fg-subtle:       gray-500
border-default:  gray-800
border-strong:   gray-700
brand-bg:        brand-500
brand-fg:        gray-50
brand-bg-hover:  brand-400
... (semantic — приподнятые tone, десатурированные)
```

Этого минимума хватит на 80% продуктовых задач.

---

## 13. Further reading

- [Refactoring UI (Adam Wathan, Steve Schoger)](https://www.refactoringui.com) — глава про цвет, must-read.
- [Material Design 3: Color system](https://m3.material.io/styles/color/system/overview).
- [Radix Colors documentation](https://www.radix-ui.com/colors/docs/overview/installation) — научный подход к шкалам.
- [Leonardo: contrast-based color systems](https://leonardocolor.io/about.html) — подход Adobe.
- [OKLCH in CSS (Evil Martians)](https://evilmartians.com/chronicles/oklch-in-css-why-quit-rgb-hsl) — почему OKLCH в 2024+.
- [The Science of Color (Stripe blog)](https://stripe.com/blog/accessible-color-systems) — accessible color systems на примере Stripe.
- [Smashing: Designing the Perfect Color System](https://www.smashingmagazine.com/2021/07/css-color-functions/).
- [Inclusive Components: Color (Heydon Pickering)](https://inclusive-components.design) — a11y перспектива.

---

## Cross-references

- [`01_typography.md`](01_typography.md) — контраст текст/фон, читаемость.
- [`04_visual_hierarchy.md`](04_visual_hierarchy.md) — цвет как средство иерархии.
- [`../05_design_systems/02_design_tokens.md`](../05_design_systems/02_design_tokens.md) — tokenизация палитры.
- [`../05_design_systems/05_theming_versioning.md`](../05_design_systems/05_theming_versioning.md) — multi-theme через tokens.
- [`../06_accessibility/02_contrast_typography_a11y.md`](../06_accessibility/02_contrast_typography_a11y.md) — WCAG contrast детали.

---

## Changelog

- **2026-04-20** — создан как часть roadmap. Покрывает HSL/OKLCH, генерацию палитр, semantic tokens, dark mode pitfalls, color blindness, Leonardo/Huetone/Radix.
