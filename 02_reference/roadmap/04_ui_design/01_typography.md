# 01 — Типографика: scale, ритм, шрифты, кириллица

## TL;DR

Типографика — самый дешёвый способ улучшить интерфейс на 50%. Берёшь modular scale (1.25 для UI, 1.333 для landing), один sans-serif для body (Inter / Geist), pair с serif (Fraunces) для контраста только если нужен brand-голос. Line-height 1.5 для body, 1.2 для headings. Measure 45–75 знаков. Variable fonts с `font-display: swap`. Для кириллицы фильтруй по «Cyrillic subset» — половина «крутых» шрифтов её не имеет.

---

## 1. Зачем типографика — теория

Типографика — это не «выбор красивого шрифта». Это **система правил**, через которую текст становится сканируемым, иерархичным и читаемым. Дизайнер-новичок выбирает шрифт по эмоции; senior — выбирает scale, line-height и pairing, потому что 95% UI это текст.

**Три уровня задач типографики:**

1. **Readability** (можно ли прочитать, не уставая) — measure, line-height, размер, контраст.
2. **Hierarchy** (понятно ли, что главное) — scale, weight, color, spacing.
3. **Voice** (какой бренд говорит) — выбор гарнитуры, pairing, microtypography.

Backend-аналогия: typography ≈ logger format + level + structured fields. Без структуры — стена текста; со структурой — навигируемый поток.

---

## 2. Modular scale: математика размеров

**Modular scale** — последовательность размеров, где каждый следующий = предыдущий × коэффициент. Это даёт визуальную гармонию, как музыкальные интервалы.

| Коэффициент | Музыкальный термин | Применение | Контраст |
|-------------|--------------------|-----------|----------|
| 1.067 | Minor second | Очень компактные dashboard | Очень мягкий |
| 1.125 | Major second | Dense UI, settings, tables | Мягкий |
| 1.2 | Minor third | Стандарт product UI (рекомендуется) | Сбалансированный |
| 1.25 | Major third | Marketing landing, blog | Заметный |
| 1.333 | Perfect fourth | Editorial, hero-секции | Сильный |
| 1.414 | Augmented fourth | Bold landing | Очень сильный |
| 1.5 | Perfect fifth | Editorial, magazine | Максимальный |
| 1.618 | Golden ratio | Hero / display | Драматический |

**Как считается:** база 16px (или 1rem), коэффициент 1.25 → 16 → 20 → 25 → 31.25 → 39 → 49 → 61.

**Практический набор для product UI** (база 16, scale 1.2, округление до 4):

```
xs    12   (caption, labels)
sm    14   (small body, table cells)
base  16   (body)
md    18   (lead paragraph)
lg    20   (h5)
xl    24   (h4)
2xl   30   (h3)
3xl   36   (h2)
4xl   48   (h1)
5xl   60   (display)
6xl   72   (hero display)
```

Для marketing-сайтов используют scale 1.333 — резче иерархия, читается на десктопе.

**Инструменты для подбора:**
- [type-scale.com](https://type-scale.com) — визуальный конструктор
- [Modular Scale Calculator](https://www.modularscale.com)
- Figma plugin `Typescales` — генерирует variables

---

## 3. Vertical rhythm и line-height

**Line-height (leading)** — расстояние между baselines строк. Правила:

| Контекст | Размер шрифта | Line-height | Обоснование |
|----------|--------------|-------------|-------------|
| Body text | 14–18px | 1.5–1.6 | глаз отдыхает, легко перейти на следующую строку |
| Long-form (статьи) | 16–20px | 1.6–1.75 | максимальный комфорт |
| UI labels, buttons | 14–16px | 1.2–1.4 | компактность |
| Headings (h1–h3) | 32–72px | 1.0–1.2 | большим буквам не нужен воздух |
| Captions, metadata | 11–13px | 1.3–1.4 | компромисс |
| Code / monospace | 13–15px | 1.5–1.7 | вертикальное сканирование |

**Эмпирическое правило:** чем больше шрифт, тем меньше line-height (в относительных единицах). Hero-заголовок 64px с line-height 1.5 = 96px — выглядит «расползшимся».

**Vertical rhythm** — привязка всех вертикальных размеров (line-height, padding, margin) к baseline grid (обычно 4 или 8px). На практике в продуктовом UI чистый baseline grid соблюдать сложно (компоненты ломают), поэтому используют **modular spacing** (8px grid) + line-height близкий к baseline.

См. подробнее в [`03_layout_grids_spacing.md`](03_layout_grids_spacing.md).

---

## 4. Measure — длина строки

**Measure** = количество символов в строке. Оптимум — **45–75 символов** (включая пробелы) для long-form, **50–60** для UI body.

- < 40 знаков — глаз слишком часто прыгает на новую строку, теряет ритм
- 45–75 — комфортная зона
- > 90 знаков — глаз не находит начало следующей строки, читатель устаёт

**Практически:** при шрифте 16px одна буква ~7–9px шириной → 60 знаков ≈ 480px. Это объясняет, почему `max-width: 65ch` для основного текста — стандарт.

Для UI это значит:
- В dashboards таблицы — текст в ячейке коротенький, measure не критичен.
- В onboarding / описаниях фичи — параграфы по 50–70 знаков.
- В sidenav lables — 1–3 слова, не имеет смысла говорить о measure.

---

## 5. Type pairing: serif + sans, mono

**Pairing** = комбинация двух гарнитур. Правила:

1. **Контраст или гармония** — либо очень разные (serif + sans), либо явно из одного семейства (Inter + Inter Display).
2. **Не три** — две хватает. Три и больше = chaos.
3. **Хорошая модель**: sans-serif для body + serif для headings (контраст), либо наоборот.
4. **Mono для кода и табличных чисел** — JetBrains Mono, IBM Plex Mono, Geist Mono.

**Проверенные пары для продукта:**

| Body | Headings | Стиль | Когда использовать |
|------|----------|-------|---------------------|
| Inter | Inter Display | Один с двумя начертаниями | Стандарт SaaS |
| Geist Sans | Geist Sans | Single-family | Modern tech, terminal feel |
| IBM Plex Sans | IBM Plex Serif | Sans+Serif от одного автора | B2B, корпоративные |
| Söhne | GT Sectra | Premium pair | Editorial, fintech |
| Inter | Fraunces | Sans + expressive serif | Agency, blog |
| Geist Sans | Geist Mono | Sans + mono | Dev tool, terminal |

**Microtypography** — мелочи, которые делают разницу:
- Tabular numbers (`font-variant-numeric: tabular-nums`) — для чисел в таблицах, чтобы они вертикально выравнивались.
- Lining vs old-style figures — old-style для editorial, lining для UI.
- Stylistic alternates — Inter имеет `ss01` (одноэтажная `g`), `ss02` (открытая `4`).
- Ligatures — `fi`, `fl`. В UI обычно отключают (`font-variant-ligatures: none`) для согласованности.

---

## 6. Web fonts: что выбирать в 2026

**Фавориты для product UI (бесплатные, open-source):**

| Шрифт | Вес | Кириллица | Особенности |
|-------|-----|-----------|-------------|
| **Inter** | 100–900 + variable | да (qualified) | стандарт SaaS, оптимизирован для UI screens |
| **Geist Sans** (Vercel) | 100–900 + variable | да | modern, чище Inter, отлично для tech |
| **Geist Mono** | 100–900 | да | dev/code |
| **IBM Plex Sans** | 100–700 | да (хорошо) | корпоративный, безопасный выбор |
| **JetBrains Mono** | 100–800 | да | code, terminals |
| **Fraunces** | 100–900 + variable | да (latin ext) | expressive serif, opsz axis |
| **Manrope** | 200–800 | да | дружелюбный, slightly rounded |
| **Onest** (IndieStack) | 100–900 | да (хорошо) | modern, нейтральный |
| **Commissioner** | 100–900 + variable | да | universal sans, много начертаний |

**Платные (worth it для бренда):**
- **Söhne** (Klim) — премиум sans, видишь везде в стартап-landing.
- **GT America / GT Sectra** — Grilli Type, modern + expressive.
- **Mark Pro / FF Mark** — нейтральный sans.
- **Maison Neue** — Milieu Grotesque, чистый.

**В Apple/iOS:** SF Pro (системный, уже на устройстве). В Android: Roboto / Roboto Flex (variable). В Windows: Segoe UI Variable.

---

## 7. Variable fonts

**Variable font** — один файл с осями (axes), которые плавно меняют параметры: weight, width, slant, optical size.

```css
@font-face {
  font-family: 'Inter';
  src: url('inter.var.woff2') format('woff2-variations');
  font-weight: 100 900;
  font-style: normal;
}

.heading {
  font-family: 'Inter';
  font-variation-settings: 'wght' 650, 'opsz' 32;
}
```

**Преимущества:**
- Один файл вместо 9–18 (300, 400, 500, 600, 700 × normal/italic).
- Плавные переходы (анимация weight на hover).
- `opsz` (optical size) — буквы сами адаптируются к размеру (тонкие штрихи в больших, толще в мелких).

**Где брать variable fonts:**
- [Google Fonts](https://fonts.google.com/?vfonly=true) — фильтр Variable.
- [Fontshare](https://www.fontshare.com) — Indian Type Foundry, бесплатные variable.
- [v-fonts.com](https://v-fonts.com) — каталог только variable.

---

## 8. Font loading: производительность

Шрифты — частый источник CLS (Cumulative Layout Shift) и FOUT/FOIT (Flash of Unstyled / Invisible Text). Стратегии:

**`font-display`:**
- `swap` — показывает fallback мгновенно, переключается на web font (стандарт для marketing).
- `optional` — если шрифт не загрузился за 100мс, остаётся fallback (best UX, но шрифт может не показаться вообще).
- `block` — короткое FOIT, потом custom (плохо).
- `fallback` — компромисс swap+optional.

**`<link rel="preload">`:**
```html
<link rel="preload" href="/fonts/inter.var.woff2"
      as="font" type="font/woff2" crossorigin>
```

**Self-host > CDN** — Google Fonts CDN заблокирован GDPR-инспекциями в EU, плюс лишний DNS lookup.

**Subsetting:**
- Latin only ≈ 30 KB
- Latin + Cyrillic ≈ 50 KB
- Full ≈ 200+ KB
Используй [glyphhanger](https://github.com/zachleat/glyphhanger) или Google Fonts API `&subset=cyrillic`.

**`size-adjust` + `ascent-override`:** уменьшают CLS, подгоняя метрики fallback под web font. Tools: [Fontaine](https://github.com/danielroe/fontaine), [Capsize](https://seek-oss.github.io/capsize/).

---

## 9. Кириллица: подводные камни

90% «топовых» display-шрифтов с Awwwards имеют **только Latin**. Кириллицу нужно проверять отдельно.

**Хорошо поддерживают кириллицу:**
- Inter, Geist, IBM Plex (sans/mono/serif), Manrope, Onest, Commissioner.
- JetBrains Mono, Fira Sans, PT Sans/Serif (российский, бесплатный).
- Roboto, Open Sans, Source Sans (Adobe).
- Fraunces — частично (Latin extended, базовая кириллица).

**Плохо или никак:**
- Söhne (платный пак отдельно), GT America (Cyrillic — отдельная лицензия), большинство Pangram Pangram, House Industries.

**Российские foundries:**
- [type.today](https://type.today) — Илья Рудерман и команда; Pilar, Ranger, Geometria, Kazimir.
- [TypeType](https://typetype.org) — TT Norms, TT Commons (используются Tinkoff, Yandex).
- [ParaType](https://www.paratype.com) — PT Sans/Serif (бесплатные), Pragmatica.
- [CSTM Fonts](https://cstm.ru) — Tobi, Druk Cyrillic.

**Проверки для кириллицы:**
1. Загрузи `Привет, мир! Съешь же ещё этих мягких французских булок 0123456789` — проверь все буквы.
2. `й` и `Й` — часто кривые, breve акцент не центрирован.
3. `Ё` — присутствует ли (часто пропускают).
4. Капс `БДЖЛП` — проверь пропорции (Latin не делает их стандартом).
5. Курсив (italic) — не Latin italic с таблицами трансформации; должен быть нарисован отдельно.
6. Кернинг кириллических пар — `ГЛ`, `АУ`, `Ра`.

---

## 10. Tools

**Подбор и сравнение:**
- [Fontshare](https://www.fontshare.com) — бесплатные пары, кириллица фильтруется.
- [Fontjoy](https://fontjoy.com) — генерация pairings AI-подсказками.
- [Font Pair](https://www.fontpair.co) — каталог проверенных пар.
- [Wakamai Fondue](https://wakamaifondue.com) — drop файла, видно все features (ligatures, alternates, axes).

**Figma plugins:**
- `Typescales` — генерирует scale-variables.
- `Fontsource` — самостоятельный self-host без Google Fonts.
- `Better Font Picker` — реальный preview шрифтов.

**Web:**
- [Google Fonts](https://fonts.google.com) — фильтры по subset (Cyrillic), variable, weight.
- [Adobe Typekit](https://fonts.adobe.com) — premium, лицензия по подписке.
- [Fontsource](https://fontsource.org) — self-host npm-пакеты, идеально для Next.js.

**Тестирование:**
- [Modern Font Stacks](https://modernfontstacks.com) — system font fallbacks, не тянуть web-fonts вообще.
- [Capsize](https://seek-oss.github.io/capsize/) — точное измерение метрик для line-height / spacing.

---

## 11. Red flags / частые ошибки

1. **5+ начертаний и 3 семьи на одной странице** — chaos. Hold to 2 семьи × 3–5 weights.
2. **Line-height = 1 для body** — глаза кровоточат после абзаца.
3. **Body 12px на десктопе** — нечитаемо после 30. Минимум 14, лучше 16.
4. **`text-transform: uppercase` на длинном тексте** — кричит, читать невозможно.
5. **Justify (выравнивание по ширине) в UI** — без hyphenation образует «реки» пробелов.
6. **Цвет текста `#999` на белом** — контраст 2.85:1, проваливает WCAG AA. См. [`../06_accessibility/02_contrast_typography_a11y.md`](../06_accessibility/02_contrast_typography_a11y.md).
7. **Шрифт без Cyrillic, проект для русского рынка** — ставят default Arial, теряют brand.
8. **Не указан `font-display`** — FOIT, белый экран на 3 секунды на медленном 4G.
9. **Tabular numbers не включены в таблицах** — числа прыгают на пиксель, выглядит косо.
10. **Hero 96px с line-height 1.5** — как будто шрифт развалился на куски.
11. **Один и тот же weight 400 для body и headings** — нет иерархии, всё «серое».
12. **Italic для UI labels** — читается медленнее, не несёт смысла.
13. **Variable font без указания axis ranges** — браузер качает все instances отдельно.
14. **Letter-spacing в больших headings положительный** — должно быть отрицательное (`-0.02em` для display).
15. **Декоративный шрифт для body** — Lobster для абзаца на 200 слов = катастрофа.

---

## 12. Practical workflow для нового проекта

1. **Выбрать 1 sans для body** — Inter или Geist (default), Onest если хочется свежее.
2. **Решить — pair или single-family.** Single (Inter Display + Inter) безопаснее.
3. **Зафиксировать scale** — 1.2 для product, 1.25–1.333 для marketing.
4. **Создать Figma Variables** для font-size, line-height, font-weight (см. [`../07_tools_stack/02_figma_mastery.md`](../07_tools_stack/02_figma_mastery.md)).
5. **Text styles в Figma** — `Display/2XL`, `Heading/H1`, `Body/MD`, `Caption/SM` — иерархия именования.
6. **Self-host через Fontsource** или next/font.
7. **Прогнать через WCAG-checker** — контрасты, размеры (см. accessibility).
8. **Кириллица visual QA** — спецсимволы, italic, числа в таблицах.
9. **Performance audit** — Lighthouse, CLS < 0.1.

---

## 13. Cheat sheet: сравнения

| Параметр | Marketing landing | Product UI | Editorial / blog |
|----------|------------------|-----------|------------------|
| Scale | 1.25–1.333 | 1.2 | 1.333–1.5 |
| Body size | 18–20px | 14–16px | 18–22px |
| Body line-height | 1.5–1.65 | 1.5 | 1.65–1.75 |
| Headings line-height | 1.0–1.15 | 1.2–1.3 | 1.1–1.2 |
| Measure | 50–70 ch | 60+ (UI) | 60–75 ch |
| Pairing | sans + serif | single sans | serif + sans |
| Variable | да (CLS критичен) | да | да |

---

## 14. Further reading

- [Practical Typography (Matthew Butterick)](https://practicaltypography.com) — bible типографики, бесплатно онлайн.
- [Better Web Type (Matej Latin)](https://betterwebtype.com) — курс + книга про web typography.
- [Modular Scale (Tim Brown / Adobe)](https://alistapart.com/article/more-meaningful-typography/) — оригинальная статья A List Apart.
- [Inter font docs](https://rsms.me/inter/) — best practices + features.
- [Smashing: Web Typography Quick Guide](https://www.smashingmagazine.com/2020/07/css-techniques-legibility/) — CSS-специфика.
- [Web Typography (Richard Rutter)](https://book.webtypography.net) — настольная книга для serious web type.
- [Typewolf](https://www.typewolf.com) — ежедневные подборки type-trends с разбором pairings.
- [Fonts In Use](https://fontsinuse.com) — реальные применения по brand / category.

---

## Cross-references

- [`02_color_theory.md`](02_color_theory.md) — контраст текст/фон.
- [`03_layout_grids_spacing.md`](03_layout_grids_spacing.md) — vertical rhythm, baseline.
- [`04_visual_hierarchy.md`](04_visual_hierarchy.md) — type как средство иерархии.
- [`../06_accessibility/02_contrast_typography_a11y.md`](../06_accessibility/02_contrast_typography_a11y.md) — WCAG для текста.
- [`../05_design_systems/02_design_tokens.md`](../05_design_systems/02_design_tokens.md) — tokenизация type-system.

---

## Changelog

- **2026-04-20** — создан как часть roadmap. Покрывает modular scale, line-height, measure, pairing, variable fonts, кириллицу, performance и WCAG.
