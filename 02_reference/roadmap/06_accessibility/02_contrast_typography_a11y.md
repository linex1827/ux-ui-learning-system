# 02 — Контраст и типографика для accessibility

## TL;DR

Контраст — самая частая ошибка a11y и самый легко проверяемый критерий. WCAG 2.1: **4.5:1** для normal text, **3:1** для large (≥18pt или ≥14pt bold), **3:1** для UI-компонент и графики. **APCA** (готовится в WCAG 3) — другая математика, основана на восприятии, не на физике; уже используется в Material 3 и некоторых DS, но **не заменяет 2.x для compliance**. Типографика a11y: **минимум 14–16px body**, **line-height 1.5+**, **letter-spacing 0.12em+** для длинного текста, **left-align** (не justify), избегать all-caps и italics для длинных блоков. **OpenDyslexic — спорный** (нет доказательств эффективности), правильнее — хороший общий sans-serif + достаточный spacing. Tools: **Stark, Polypane, axe DevTools, Contrast app**.

---

## 1. Почему контраст — отдельная тема

Из всех ~50 SC AA-уровня, **самые часто проваливаемые** — про контраст. WebAIM Million 2024 (анализ 1M популярных сайтов): **81% имеют low-contrast text errors**, среднее число ошибок на главной — 36. Это >50% всех найденных автоматизируемыми тулами проблем.

Дизайнеру: **контраст — не «дизайнерский каприз», а математика яркости**. Игнорировать — терять часть аудитории + проваливать AA-аудит первым же запуском axe.

---

## 2. Формула WCAG 2.x (luminance)

### Relative luminance (L)

```
L = 0.2126 × R + 0.7152 × G + 0.0722 × B
```

где R, G, B — линеаризованные значения каналов (gamma-correction):
- если c ≤ 0.03928: c = c / 12.92
- иначе: c = ((c + 0.055) / 1.055) ^ 2.4

(c — нормализованное 0..1 значение канала.)

### Contrast ratio

```
ratio = (L_lighter + 0.05) / (L_darker + 0.05)
```

Диапазон 1:1 (одинаковые) до 21:1 (white on black).

### Пороги WCAG 2.1 AA

| Что | Минимум | Уровень | SC |
|--|--|--|--|
| Normal text (< 18pt и < 14pt bold) | 4.5:1 | AA | 1.4.3 |
| Large text (≥ 18pt regular или ≥ 14pt bold) | 3:1 | AA | 1.4.3 |
| Normal text | 7:1 | AAA | 1.4.6 |
| Large text | 4.5:1 | AAA | 1.4.6 |
| UI component boundaries (border, focus ring) | 3:1 | AA | 1.4.11 |
| Graphical objects (icons, chart lines) | 3:1 | AA | 1.4.11 |
| Inactive / disabled / decorative | нет требования | — | — |

### Конверсия pt ↔ px

WCAG думает в pt (типографское). Но CSS — в px. Ориентир:
- 1pt = 1.333px (по умолчанию 96dpi)
- 18pt ≈ **24px** regular
- 14pt bold ≈ **18.66px ≈ 19px** bold

Проще: «**24px+ regular ИЛИ 19px+ bold = large**, тогда хватит 3:1».

### «Disabled» — лазейка, не лицензия

WCAG explicit: disabled UI **исключены** из 1.4.3. Дизайнеры этим злоупотребляют: тёмно-серый по светло-серому в кнопке «Disabled» — формально OK. Но если пользователь не понимает почему disabled, или не понимает, что элемент существует — это UX-провал. Лучшая практика: disabled с минимум 3:1, плюс tooltip на hover/focus с причиной.

---

## 3. APCA — будущее (но не сегодня compliance)

**APCA (Advanced Perceptual Contrast Algorithm)**, автор Andrew Somers ([git.apcacontrast.com](https://github.com/Myndex/apca-w3)). Включён в **WCAG 3 Working Draft** как кандидат.

### В чём проблема WCAG 2.x формулы

- Основана на физике (luminance), не на восприятии.
- Чёрный и белый одинаково «контрастят» относительно серого — но воспринимаются по-разному.
- Слишком наказывает тёмные палитры (white on dark blue часто проваливает).
- Не учитывает font weight, size — только два бакета (normal/large).

### Что делает APCA

- Возвращает **Lc value** (Lightness contrast), от ~-108 до +106. Знак — направление контраста (тёмный на светлом / светлый на тёмном).
- Учитывает **font weight + size matrix** (требование зависит от того, что рисуешь).
- Ориентир: |Lc| **≥ 75** для body text, **≥ 60** для headers/large, **≥ 45** для большой графики.

### Где уже используется

- **Material Design 3** ([m3.material.io](https://m3.material.io/)) — учитывает APCA при tone mapping.
- **GitHub Primer** — частично.
- **Tailwind / Radix** — обсуждается.
- Многие современные DS (Linear, Vercel) ориентируются на APCA в темных темах.

### Что делать дизайнеру в 2026

1. **Compliance**: проверять по WCAG 2.1 AA (axe, Stark) — это юридический baseline.
2. **Quality**: для тёмных тем смотреть APCA-результат как «второе мнение».
3. **НЕ** менять conformance reports на «APCA Bronze» — пока не recommendation. Smith vs WebFlow и др. суды — на 2.x.

Калькулятор APCA — [apcacontrast.com](https://www.apcacontrast.com/).

---

## 4. Цвет и контраст — практические рецепты

### 4.1 Палитра, готовая к a11y

Подход: **не выбираешь цвета — выбираешь tone scale**.

```
Brand color (например, blue-500) → genereate 50, 100, 200, ..., 900, 950
```

Tools: [accessible-palette.com](https://accessiblepalette.com/), [huetone](https://huetone.ardov.me/), [Leonardo](https://leonardocolor.io/) (Adobe).

Для каждой пары (text-color × background-color), которая в DS встречается, должен быть **протестирован контраст**.

В семантике DS (см. [`../05_design_systems/02_design_tokens.md`](../05_design_systems/02_design_tokens.md)):
- `--color-text-primary` на `--color-bg-primary` ≥ 4.5:1 (часто 7:1+ — ок)
- `--color-text-secondary` на `--color-bg-primary` ≥ 4.5:1 (типично 4.6–6:1, легко промахнуться)
- `--color-text-tertiary` — sometimes только large (3:1)
- `--color-border-strong` ≥ 3:1 (для focus, divider в чарте)
- `--color-border-default` < 3:1 — допустимо (decorative), но focus-state должен переходить в strong

### 4.2 Типичные ошибки контраста

- **Серый по серому placeholder**. Чаще всего < 4.5:1. Replace с label + visible default.
- **Светло-серый текст на белом** для «второстепенного» — `#999 on #fff = 2.85:1`, провал AA.
- **Brand color на нем самом размытом**. Корпоративный синий #2196F3 на белом — 3.07:1, не проходит для normal text.
- **White на цветной кнопке**. CTA с brand color может проваливать, если brand «pastel» — `#10b981` (emerald-500) с white = 2.5:1, fail.
- **Текст на фото/градиенте**. Нужен overlay/shadow/scrim.
- **Light mode пройден — dark mode не проверен**. Каждая тема — отдельный аудит.

### 4.3 Как починить, не убивая брендинг

1. **Сместить tone**, не hue. brand-500 → brand-600/700 для текста на белом, оставить brand-500 для крупных элементов.
2. **Подложка-чип**. Brand-500 текст на brand-50 фоне — почти всегда проходит и читается «брендово».
3. **Иконка + текст**. Если в кнопке brand-цвет провал — добавь bold + ratio растёт через large text.
4. **Tinted background**. Алерты: warning text на warning-tinted bg, не warning text на white.

---

## 5. Типографика для a11y

### 5.1 Размер

- **Body: ≥ 16px CSS** в десктопе (большинство user-agents = 16px дефолт). 14px допустимо для UI-meta (caption, label), но не для основного контента.
- На мобильном **минимум 14–16px**, никаких 12-13. Apple HIG: 17pt = 22.6px effective. Material: body 14sp.
- **Не использовать px фиксированно** на body — использовать `rem`. `font-size: 1rem` уважает user zoom.

### 5.2 Line-height

- **Body: 1.5+** (WCAG 1.4.12 рекомендует 1.5 для AA при text spacing).
- **Headings: 1.1–1.3** (визуально tighter).
- **UI dense (tables): 1.3–1.4**.

WCAG 1.4.12 (Text Spacing) — пользователь должен иметь возможность установить:
- line-height ≥ 1.5
- spacing under paragraphs ≥ 2× font-size
- letter-spacing ≥ 0.12× font-size
- word-spacing ≥ 0.16× font-size

И сайт должен это пережить без потерь. Тест в DevTools или [Text Spacing bookmarklet](https://dylanb.github.io/bookmarklets.html).

### 5.3 Letter-spacing

- **Body: 0** или + чуть для тонких шрифтов. Не отрицательное.
- **All-caps: +0.05em–0.1em** (всегда). Без этого читать невозможно.
- **WCAG 1.4.12**: пользователь должен иметь возможность увеличить до 0.12em.

### 5.4 Line-length (measure)

- **45–75 символов на строку** (типографская традиция, поддержано WCAG 1.4.8 AAA — не более 80 ch).
- Длиннее — взгляд теряет начало строки (особенно при низком vision).
- На широком экране — `max-width: 65ch` для текстовых блоков.

### 5.5 Alignment

- **Left-align (LTR) / right-align (RTL)** для body. Justify создаёт «реки белого» — проблема для dyslexic readers (WCAG 1.4.8 AAA).
- **Center-align** только для коротких блоков (1-2 строки), заголовков.
- Не центрировать многострочный текст.

### 5.6 Шрифт

Параметры «accessible-friendly» шрифта:
- **Чёткое различие** I (заглавная i), l (l нижняя), 1 (один), | (pipe). Тест: `Il1|`. Inter, IBM Plex, Lexend — проходят. Helvetica — нет.
- **a и e не округлены до неразличия** при small size. Roboto, Source Sans — ок.
- **Достаточный x-height** (высота строчных букв). Низкий x-height — Garamond, Times — хуже на body screen.
- **Sans-serif на UI**, serif допустим только на длинных текстах (article body, large size).
- **Не геометрические gimmick-шрифты** (Avenir Next в body — не лучшая идея).

Хорошие screen-friendly шрифты:
- **Inter** (Rasmus Andersson) — стандарт DS на 2024-2026, free.
- **IBM Plex Sans** — открытый, отличная типографика.
- **Source Sans 3** — Adobe open.
- **Atkinson Hyperlegible** (Braille Institute, [brailleinstitute.org](https://brailleinstitute.org/freefont)) — спроектирован для low-vision.
- **Lexend** ([lexend.com](https://www.lexend.com/)) — research-based для readability proficiency.

### 5.7 Italic, all-caps, underline

- **Italic** — для emphasis в коротких фрагментах. Длинные параграфы в italic — нечитаемы для dyslexic readers.
- **All-caps** — для labels (TAGS, BADGES). Не для абзацев. Обязательно letter-spacing.
- **Underline** — резервируй ТОЛЬКО для ссылок (3.2.4). Не подчёркивай не-ссылки. Обратное — ссылки **должны быть отличимы** от обычного текста не только цветом (1.4.1) — типично подчёркивание.

---

## 6. Дислексия и шрифты — что говорят исследования

**OpenDyslexic** (бесплатный, [opendyslexic.org](https://opendyslexic.org/)) — самый известный «dyslexia-friendly». Heavy bottom форма букв, чтобы «не переворачивались».

**Проблема:** систематические исследования (Rello & Baeza-Yates 2013; Wery & Diliberto 2017; British Dyslexia Association 2018) показали:
- Преимущество OpenDyslexic перед обычными sans-serif **статистически не значимо**.
- Дизлексики читают медленнее на любом шрифте; помогают **общие** факторы, не специфический шрифт.

**Что реально работает** (по данным исследований и BDA guidelines):
- **Sans-serif** общий: Arial, Verdana, Tahoma, Trebuchet MS, **Lexend**, Inter, Atkinson Hyperlegible.
- **Размер 14pt+** (~18px+).
- **Line-height ≥ 1.5**.
- **Достаточное letter-spacing**.
- **Left-align**, ragged right.
- **Короткие строки** (45-75 символов).
- **Тёмный текст на off-white** (cream, soft yellow) bg — иногда легче, чем на чистом white. Но **дать пользователю выбор**, не навязывать.
- Никакого justify, никакого italic в длинном тексте, минимум all-caps.

**Lexend** (Bonnie Shaver-Troup + Thomas Jockin) — дизайн на основе исследований по reading proficiency. Variable font, есть на Google Fonts. Применять для контента, где приоритет — readability (e-books, news, education).

**Atkinson Hyperlegible** — оптимизирован для low-vision. Хорош как альтернатива.

**Practical:** не пихай OpenDyslexic в основной DS. Дай пользователю **font-size control + theme toggle (light/dark/sepia)** — это покрывает 90% потребностей.

---

## 7. Темные темы и a11y

### Pure black vs near-black

`#000000` фон + `#ffffff` текст = 21:1 контраст, технически идеален. Но:
- **Halation**: для пользователей с астигматизмом white-on-pure-black «расплывается».
- **OLED smearing** на движении.

**Лучше**: `#0a0a0f` или `#11151a` фон + `#e6e6e6` или `#f0f0f0` текст. Контраст 17–18:1, halation меньше.

### Saturation в dark

В тёмной теме яркий насыщенный цвет «жжёт». Понижай saturation на 10-30% и lightness корректируй для контраста.

### APCA для dark — чаще полезен

WCAG 2.x иногда ругает rich-dark схемы, которые APCA одобряет. Для DS dark mode проверяй обоими.

---

## 8. Инструменты

### Контраст-чекеры (моментальная проверка)

- **WebAIM Contrast Checker** — [webaim.org/resources/contrastchecker](https://webaim.org/resources/contrastchecker/), эталон.
- **Stark** ([getstark.co](https://www.getstark.co/)) — Figma plugin, реал-тайм проверка контраста, focus order, vision simulator. Free + Pro $60/year.
- **Contrast app** (macOS, [usecontrast.com](https://usecontrast.com/)) — color picker + measure из любого окна.
- **Polypane** ([polypane.app](https://polypane.app/)) — браузер с встроенными a11y и contrast виджетами; $12-16/мес.
- **Colour Contrast Analyser** (TPGi, free desktop) — eyedropper для всего экрана.
- **axe DevTools** (browser ext, Deque) — auto-scan, ловит ~50% a11y issues включая контраст.
- **Lighthouse a11y** (Chrome DevTools) — встроен, дешевый baseline.

### APCA

- **APCA Contrast Calculator** — [apcacontrast.com](https://www.apcacontrast.com/).
- **Polypane** — встроенный APCA viewer.
- **Figma plugin "Contrast"** by WillowTree — APCA опция.

### Палитры

- **Accessible Palette** — [accessiblepalette.com](https://accessiblepalette.com/) — автогенерация tone-scale с проверкой пар.
- **Leonardo** (Adobe) — [leonardocolor.io](https://leonardocolor.io/), генерация по contrast targets.
- **Huetone** — [huetone.ardov.me](https://huetone.ardov.me/) — open-source, perceptual color spaces.
- **Realtime Colors** — [realtimecolors.com](https://www.realtimecolors.com/) — тест палитры на реальном UI.

### Шрифт-тестирование

- **Modular Scale** — [modularscale.com](https://www.modularscale.com/) — расчёт type scale.
- **Type Scale** — [typescale.com](https://typescale.com/) — preview в браузере.
- **WhatTheFont** — для идентификации шрифта в скриншоте.

---

## 9. Process: a11y typography в дизайн-системе

1. **Token tier 1 — primitives**: `--color-blue-500`, `--font-size-100..900`. Без семантики.
2. **Token tier 2 — semantic**: `--color-text-primary`, `--font-size-body-md`. Каждый semantic token имеет contrast contract: `--color-text-primary` гарантирует ≥7:1 на `--color-bg-primary`, `--color-text-secondary` ≥4.5:1.
3. **Lint в CI**: проверка, что все semantic-пары соответствуют. Tools: [pa11y/contrast-ratio](https://github.com/LeaVerou/contrast-ratio) или кастомный скрипт.
4. **Component docs** — каждый компонент в Storybook прогоняется через axe + visual regression в Chromatic.
5. **Token doc** в zeroheight перечисляет «когда использовать какой token, какой контраст гарантирован».

См. [`../05_design_systems/02_design_tokens.md`](../05_design_systems/02_design_tokens.md).

---

## 10. Red flags

1. **Используется только Stark в Figma, не axe в браузере** — Stark не видит финальный rendered контент с динамикой.
2. **Disabled-кнопка с серым на сером 1.5:1** — прошёл compliance (исключение), но UX broken.
3. **Placeholder вместо label** — placeholder исчезает, у него часто < 4.5:1, и screen reader не announce-ит как label.
4. **Brand color = текст** — почти всегда нужно темнее для текста, ярче для UI.
5. **Контраст не проверен в темной теме** — типичная пропущенная половина работы.
6. **Подчеркнут не-ссылочный текст** — confusing для всех, не только AT-юзеров.
7. **Italic для целых параграфов** — для dyslexic readers катастрофа.
8. **Justified text** — «реки» белого, нечитаемо.
9. **All-caps без letter-spacing** — нечитаемо после 2-3 слов.
10. **Шрифт < 14px на mobile** — фейл на любых guidelines.
11. **`font-size: 12px` на «secondary text»** — даже если контраст ок, размер слишком мал для AAA-readability.
12. **Полагаться на `:hover` для критической инфы** — нет hover на тач, нет hover на keyboard.

---

## 11. Cheat-sheet (распечатать)

```
КОНТРАСТ
- Body text:   ≥ 4.5:1   (WCAG 2.1 AA, 1.4.3)
- Large text:  ≥ 3:1     (≥18pt regular или ≥14pt bold)
- UI/icons:    ≥ 3:1     (1.4.11 AA)
- Disabled:    нет требования (но желательно 3:1)
- Focus ring:  ≥ 3:1 к фону (2.4.13 AA в WCAG 2.2)

ТИПОГРАФИКА
- Body:        ≥ 16px desktop, ≥ 14-16px mobile
- Line-height: 1.5+ для body, 1.1-1.3 headings
- Line-length: 45-75 ch
- Letter-sp:   0 body; +0.05-0.1em для all-caps
- Alignment:   left (LTR) / right (RTL); никогда justify
- Italic:      только для emphasis, не длинные блоки
- All-caps:    только labels, с letter-spacing
- Underline:   только ссылки

WCAG 1.4.12 Text Spacing (пользовательский контроль):
- line-height ≥ 1.5
- paragraph spacing ≥ 2 × font-size
- letter-spacing ≥ 0.12em
- word-spacing ≥ 0.16em
```

---

## 12. Further reading

- [WebAIM: Contrast and Color Accessibility](https://webaim.org/articles/contrast/) — основа.
- [WCAG 2.1 SC 1.4.3 Contrast Minimum](https://www.w3.org/WAI/WCAG21/Understanding/contrast-minimum.html) — official.
- [APCA Documentation](https://github.com/Myndex/SAPC-APCA/blob/master/documentation/README.md) — Andrew Somers.
- [Material 3: Color system](https://m3.material.io/styles/color/system/overview) — пример с APCA-aware.
- [Adam Argyle: Building a Color Scheme](https://web.dev/articles/building/a-color-scheme) — практика для DS.
- [Tags Smashing Magazine: Designing for Readability](https://www.smashingmagazine.com/2020/07/css-techniques-legibility/).
- [British Dyslexia Association: Style Guide](https://www.bdadyslexia.org.uk/advice/employers/creating-a-dyslexia-friendly-workplace/dyslexia-friendly-style-guide).
- [Atkinson Hyperlegible: Braille Institute](https://brailleinstitute.org/freefont).
- [Lexend research](https://www.lexend.com/about) — Shaver-Troup methodology.
- [The A11Y Project: Color contrast](https://www.a11yproject.com/posts/what-is-color-contrast/).

---

## Cross-references

- [`01_wcag_principles.md`](01_wcag_principles.md) — POUR, conformance, законодательство
- [`03_keyboard_screenreader_aria.md`](03_keyboard_screenreader_aria.md) — focus indicators (3:1 контраст к фону)
- [`04_inclusive_design.md`](04_inclusive_design.md) — за пределами контраста
- [`../04_ui_design/01_typography.md`](../04_ui_design/01_typography.md) — типографика общая
- [`../04_ui_design/02_color_theory.md`](../04_ui_design/02_color_theory.md) — палитры
- [`../05_design_systems/02_design_tokens.md`](../05_design_systems/02_design_tokens.md) — semantic tokens с contrast-контрактом

---

## Changelog

- **2026-04-20** — создан. WCAG 2.x формула, пороги, APCA preview, типографика для a11y, dyslexia мифы и реальность, dark mode, инструменты, чек-лист.
