# 05 — Визуальное восприятие: Gestalt, affordances, F/Z-pattern, фовея

## TL;DR

Перед тем как cognitive load обработает интерфейс — глаз и зрительная кора **уже** структурировали увиденное по правилам, которые работают **до сознания**. Gestalt-принципы (proximity, similarity, closure, continuity, common fate, figure/ground) — это grouping algorithms твоего мозга. Норман различил **affordances** (что можно сделать) и **signifiers** (как юзер узнаёт, что можно). F-pattern и Z-pattern — типичные траектории взгляда. Foveal vision охватывает только ~2° визуального поля — всё остальное peripheral, низкого разрешения. Знать обязательно: половина wireframing решений — это manipulation Gestalt'ом и фовеей.

---

## 1. Зачем перцептивная база

Cognitive load (см. `04_user_psychology.md`) обрабатывает уже **структурированную** картинку. Вопрос: кто структурирует? Ответ: low-level visual system, до сознания. Если ты не используешь Gestalt — мозг юзера сделает это сам, только не так как ты задумал.

Цепочка восприятия:

```
photons → retina (фовея 2° + periphery 178°) → V1 (edges, orientation)
       → V2 (textures) → V4 (color) → IT (objects)
       → grouping (Gestalt принципы тут) → attention (selective)
       → cognitive (working memory, decisions) ← наконец сюда!
```

Дизайнер работает на уровне ↑pre-attentive (≤200 ms): цвет, размер, position, motion, orientation. Юзер «видит» структуру за миллисекунды до решения.

---

## 2. Gestalt-принципы (Wertheimer, Köhler, Koffka, 1920-е)

Базовый принцип: «whole is different from sum of parts». 6 практически важных законов.

### 2.1 Proximity (близость)

Близкие элементы воспринимаются как группа.

```
●●●  ●●●  ●●●         ●●● ●●● ●●●
●●●  ●●●  ●●●    vs   ●●● ●●● ●●●
●●●  ●●●  ●●●         ●●● ●●● ●●●

3 группы из 9              горизонтальные ряды
(разный spacing y vs x)
```

**Применение:**
- Form labels близко к своим inputs (8px), далеко от соседних (24px)
- Card padding = group boundary
- Section spacing = 64–96px между, 16–24px внутри
- Footer columns: одинаковый spacing внутри, больший — между

**Анти-паттерн:** одинаковый spacing везде = нет иерархии групп. Юзер не видит структуру.

### 2.2 Similarity (схожесть)

Похожие по цвету / форме / размеру элементы = группа.

**Применение:**
- Все primary CTAs одного цвета и стиля
- Все error states красные
- Все clickable items с underline или одной формой
- Tabs с одним size/spacing visually = peer set

**Анти-паттерн:** 5 разных button styles в одном UI = юзер не понимает иерархии.

### 2.3 Closure (замыкание)

Мозг достраивает неполные формы.

Пример: логотипы IBM, NBC, WWF — частичные формы, мозг достраивает.

**Применение:**
- Иконки минималистичные — мозг достроит
- Cards с partial border (только углы) — feels grouped
- Skeleton screens — мозг ожидает что дозагрузится

### 2.4 Continuity (продолжение)

Глаз следует плавной линии без прерываний.

**Применение:**
- Vertical alignment в формах (все labels left-aligned)
- Хорошо работает list-view (eye scan column)
- Breadcrumbs = горизонтальная continuity
- Charts с smooth lines читаются легче ломаных

**Антипаттерн:** zigzag layout заставляет breaking continuity = effort.

### 2.5 Figure/Ground (фигура/фон)

Мозг отделяет foreground от background.

**Применение:**
- Modal с overlay — modal=figure, overlay=ground
- Card на subtle bg — card=figure
- Drop shadow elevates figure
- Color contrast = figure separation

**Анти-паттерн:** низкий contrast figure/ground (серое на сером) — мозг тратит ресурс на разделение.

### 2.6 Common Fate (общая судьба)

Элементы движущиеся вместе = группа (motion-based grouping).

**Применение:**
- Animation на drag — selected items moving together = clearly group
- Skeleton screens shimmer вместе = одна loading area
- Page transition: содержимое уходит вместе = same context
- Charts with multiple series animating in together = related data

**Анти-паттерн:** случайный motion на 3+ элементах одновременно = chaos.

### 2.7 Дополнительные (полезно знать)

- **Common Region** — элементы внутри общей области = группа (cards, sections)
- **Symmetry** — симметричные формы воспринимаются как объект
- **Connectedness** — соединённые линией элементы = группа (sankey diagrams)

---

## 3. Affordances и Signifiers (Norman)

### 3.1 Определения (важно не путать)

- **Affordance** — что объект **позволяет сделать** (физически возможно)
- **Perceived affordance** — что юзер **думает** можно сделать
- **Signifier** — **сигнал** о том, что possible (текст, иконка, форма)

Норман в *DOET* (1988) ввёл affordance, в 2013 переиздании уточнил: дизайнер не создаёт affordance (она в физике), он создаёт **signifier** для perceived affordance.

### 3.2 Цифровые signifiers

| Signifier | Что сигнализирует |
|-----------|-------------------|
| Underlined blue text | clickable link (универсальный паттерн) |
| Кнопка с shadow / shape | clickable, can press |
| Cursor: pointer | hoverable thing is clickable |
| Hover state change | reactive to mouse |
| Chevron > | drill-down available |
| Three dots ⋮ | more actions menu |
| Drag handle ⋮⋮ | draggable |
| Underline в input | text input field |
| Magnifying glass 🔍 | search |
| ≡ hamburger | menu (Jakob's law) |
| Loading spinner | wait, system busy |
| Disabled grey state | not currently actionable |

### 3.3 Когда affordance ломается (классика)

- Flat design 2014 эра — кнопки без shadow, юзеры не понимают что clickable
- Card без hover state — кажется static
- Icon без label — affordance unclear (особенно non-standard)
- Drop area без dashed border — не понятно что drop возможен
- Image как кнопка без button-treatment

**Правило 2026:** flat design + subtle signifiers (border, hover, cursor:pointer). Чистый flat без signifiers — анти-паттерн.

### 3.4 False affordances

Anti-paradigm: signifier намекает на возможность, которой нет.
- Text underlined но не clickable
- Кнопка-стиль но не button (просто decoration)
- Disabled state без объяснения почему

---

## 4. Reading patterns (F, Z, Layer-cake, Spotted)

NN/g eye-tracking studies показали типичные траектории взгляда.

### 4.1 F-pattern

```
█████████████████████ ← horizontal sweep, top
█████████████░░░░░░░░ ← second sweep, shorter
█░░░░░░░░░░░░░░░░░░░░ ← vertical scan down left
█░░░░░░░░░░░░░░░░░░░░
█░░░░░░░░░░░░░░░░░░░░
```

**Когда:** длинный текст, articles, search results, listings.

**Применение:**
- Важная инфа в первой строке (heading)
- Subheadings слева (попадают в vertical scan)
- Bullet lists с весом на первом слове
- Не клади CTA в right-bottom — F-pattern не доходит

### 4.2 Z-pattern

```
█████████████████████ ← top sweep left → right
                    ▒ ← diagonal down-left
                  ▒
                ▒
              ▒
            ▒
█████████████████████ ← bottom sweep
```

**Когда:** простые landing pages, posters, single-screen designs с few elements.

**Применение:**
- Logo top-left, nav top-right
- Hero CTA на bottom-right (конец Z)
- Diagonal flow для visual hierarchy

### 4.3 Layer-cake pattern

Юзер скачет по headings, игнорируя body — особенно power-users / scanners.

**Применение:**
- Scannable headings, не «creative» titles
- Bold key terms в первых словах параграфа
- Bullet/list форматы для facts

### 4.4 Spotted pattern

Скан focused на specific elements (numbers, prices, names, links).

**Применение:**
- Важные данные с visual emphasis (bold price, color-coded numbers)
- Pricing tables — числа scan'ятся first
- Search results — keyword bolded

### 4.5 Когда какой pattern

| Тип контента | Pattern |
|--------------|---------|
| Article, blog | F |
| Landing page minimal | Z |
| Long-form sales page | F + spotted prices |
| Pricing comparison | spotted |
| Dashboard | layer-cake (scan headings) |
| Search results | F или spotted |
| Form | top-to-bottom (linear), не F/Z |

**Source:** [NN/g — F-Shaped Pattern of Reading](https://www.nngroup.com/articles/f-shaped-pattern-reading-web-content-discovered/)

---

## 5. Foveal vs Peripheral vision

### 5.1 Анатомия

- **Foveal** — central 2° визуального поля, high-resolution, color, detail
- **Parafoveal** — 5° around fovea, medium resolution
- **Peripheral** — outer 178°, low resolution, motion-sensitive, no color detail

На обычном monitor с расстояния 60 cm: фовея ≈ круг ø **4 cm**. Это **очень мало**.

### 5.2 Дизайн-следствия

- Юзер видит **много меньше**, чем кажется. На каждый момент — focused area + blurry peripheral
- **Notifications в углу** — peripheral notices motion, fovea не видит content
- **Toast notifications** — нужны motion + color чтобы peripheral заметил
- **Modal centered** — фовея уже там после взгляда на center
- **Form errors inline** рядом с полем — фовея уже на поле
- **Top-bar notifications** часто ignored — peripheral дальше от фовеи

### 5.3 Saccades (скачки взгляда)

Глаз движется не плавно — saccades по 30 ms каждые 200–300 ms. Между saccades — fixations.

- Юзер делает 3–5 fixations в секунду на сайте
- Fixation на одном элементе ~ 250 ms средне
- Heatmaps eye-tracking показывают fixations

### 5.4 Practical: спроектировать на фовею

- Critical info — там, где юзер уже смотрит (после CTA, после headline)
- Hover-driven UI работает потому что фовея = курсор
- Tooltip near cursor (фовея уже там)
- Modal opens — focus + animation pulls attention center
- Не клади critical info в peripheral (4-й угол страницы)

---

## 6. Pre-attentive features (за <200 ms)

Свойства, которые мозг обрабатывает **до** сознательного внимания. Можно использовать для instant guidance.

| Pre-attentive feature | Пример |
|------------------------|--------|
| **Color** | Один красный dot среди серых — найдёшь instantly |
| **Size** | Один большой элемент |
| **Orientation** | Один tilted среди прямых |
| **Position** | One element off-grid |
| **Motion** | Animated dot среди static |
| **Length** | Bar chart |
| **Shape** | Circle среди squares |
| **Enclosure** | Box around something |

**Правило:** один pre-attentive feature = instant find. **Combination двух не складывается** — поиск становится serial. Поэтому не комбинируй красное + большое + tilted на одном CTA — overkill.

---

## 7. Change Blindness и Inattentional Blindness

### 7.1 Change Blindness

Юзер не замечает изменения, если оно не сопровождается visual cue (motion, flash).

**Эксперимент:** подмена одной картинки на другую с blank screen между = юзер не замечает.

**Применение:**
- Saved badge appears с animation — иначе юзер не заметит
- Real-time updates в UI требуют animation/highlight
- Comments живые — нужен count badge
- Undo notification — toast с motion

### 7.2 Inattentional Blindness

Юзер фокусирован на task → не видит unrelated changes.

Знаменитый эксперимент Chabris/Simons «Invisible Gorilla» — счёт passes, не заметили человека в горилле.

**Применение:**
- Critical alerts во время form filling должны быть aggressive (modal), не subtle banner
- Promo banner на checkout — игнорируется (юзер фокусирован)
- Cookie banner blindness — все игнорируют

**Анти-паттерн:** надеяться, что важная инфа в banner будет прочитана.

---

## 8. Visual hierarchy через perception

### 8.1 Веса элементов (от тяжелого к лёгкому)

```
Heavy ────────────────────────────► Light
       large       saturated        small
       bold        warm             thin
       dark        contrast         pale
       motion      enclosed         peripheral
       isolated    pre-attentive    blended
```

### 8.2 Правило: **3 уровня иерархии максимум на экран**

- **Primary** — 1 элемент, выделен максимально
- **Secondary** — 2–4 элементов, средний weight
- **Tertiary** — остальное, low weight

Больше 3 уровней — юзер не различает.

### 8.3 Squint test

Прищурься на mockup — должна быть видна структура (где primary, где secondary). Если всё одинаково — нет hierarchy.

### 8.4 Grayscale test

Открой mockup в grayscale (или сними hue) — visual hierarchy не должна развалиться. Если только цвет держит структуру — слабый дизайн.

---

## 9. Применение в wireframes (практика)

### 9.1 Типичный wireframe-чек

```
☐ Proximity: groups separated 2–3x от внутреннего spacing?
☐ Alignment: всё на единой grid? Continuity не сломана?
☐ Hierarchy: primary CTA выделен (squint test)?
☐ Affordance: clickable elements имеют signifier (hover, shape)?
☐ F/Z scan: важное в траектории взгляда?
☐ Foveal: critical info там, где юзер уже смотрит?
☐ Pre-attentive: один feature на elements, которые надо найти быстро?
☐ Figure/ground: достаточный contrast между layers?
☐ Change visible: live updates have visual cue?
```

### 9.2 Exercise для бэкенд-дева (1 день)

Открой 5 знакомых сайтов (Stripe, Linear, Notion, GitHub, Airbnb). На каждом:
1. Squint screenshot — что primary?
2. Identify F/Z pattern.
3. Найди 3 affordance + 3 signifier для каждой.
4. Найди где Gestalt proximity группирует.
5. Найди 1 место, где perception нарушена (если есть).

После 5 сайтов — твой visual literacy резко вырастет.

---

## 10. Связь с другими темами

```
PERCEPTION (этот файл)
  ↓ структурирует увиденное
COGNITIVE LOAD (04_user_psychology.md)
  ↓ обрабатывает структурированное
DECISION/ACTION (04 + 03)
  ↓ через Hick/Fitts/heuristics
BEHAVIOR
```

---

## 11. Red flags / частые ошибки

1. **Equal spacing везде** — нарушение proximity, нет visual groups
2. **Flat design без signifiers** — кнопки не выглядят как кнопки
3. **5 разных button styles** — нарушение similarity, нет иерархии
4. **Все элементы primary** — squint test fails, нет hierarchy
5. **Critical info в peripheral** — никто не увидит
6. **Цвет как единственный hierarchy mechanism** — fail для colorblind + fail в grayscale
7. **Animated everything** — common fate ломается, всё движется = chaos
8. **Полагаться на cookie banner / hero alert** — banner blindness
9. **Underlined non-clickable text** — false affordance
10. **Использовать Z-pattern для длинного контента** — Z это для simple landings

---

## 12. Further reading

### Книги
- **Donald Norman — *The Design of Everyday Things*** (revised 2013, ISBN 978-0465050659) — affordances, signifiers, mental models.
- **Colin Ware — *Information Visualization: Perception for Design*** (4th ed, 2020, ISBN 978-0128128756) — глубокий perception для data viz.
- **Jeff Johnson — *Designing with the Mind in Mind*** (3rd ed, 2020, ISBN 978-0128182024) — perception + cognition практически.
- **Stephen Few — *Now You See It*** (2009, ISBN 978-0970601988) — pre-attentive в visualization.

### Статьи
- [NN/g — *F-Shaped Pattern of Reading*](https://www.nngroup.com/articles/f-shaped-pattern-reading-web-content-discovered/) — eye-tracking research.
- [NN/g — *How People Read Online: New and Old Findings*](https://www.nngroup.com/articles/how-people-read-online/) — обновлённое 2024.
- [NN/g — *Gestalt Principles for UI*](https://www.nngroup.com/articles/principles-visual-design/) — практическое.
- [Smashing Magazine — *Design Principles: Visual Perception And The Principles Of Gestalt*](https://www.smashingmagazine.com/2014/03/design-principles-visual-perception-and-the-principles-of-gestalt/) — глубокий обзор.
- [A List Apart — *Gestalt Principles in Web Design*](https://alistapart.com/article/gestalt-principles-applied-in-design/) — прикладная статья.
- [Interaction Design Foundation — *Affordances*](https://www.interaction-design.org/literature/topics/affordances) — Norman угол.

### Курсы
- [Coursera — *Visual Perception and the Brain* (Duke)](https://www.coursera.org/learn/visual-perception) — академический курс.
- [Interaction Design Foundation — *Visual Perception*](https://www.interaction-design.org/courses/) — UX-applied.

### Eye-tracking ресурсы
- [Tobii Pro — UX research case studies](https://www.tobii.com/) — реальные данные по reading patterns.
- [NN/g eye-tracking studies index](https://www.nngroup.com/topic/eyetracking/) — все исследования NN/g.

---

## Cross-references

- [`03_laws_of_ux.md`](03_laws_of_ux.md) — Fitts/Hick применяют perception в interaction
- [`04_user_psychology.md`](04_user_psychology.md) — cognitive layer over perception
- [`../04_ui_design/visual_hierarchy.md`](../04_ui_design/visual_hierarchy.md) — practical hierarchy техники
- [`../04_ui_design/design_principles.md`](../04_ui_design/design_principles.md) — CRAP, proximity, contrast
- [`../03_ux_design/wireframing_prototyping.md`](../03_ux_design/wireframing_prototyping.md) — где применять при проектировании
- [`../06_accessibility/contrast_typography_a11y.md`](../06_accessibility/contrast_typography_a11y.md) — figure/ground через accessibility lens
- [`../12_specializations_and_components/dashboards_data_viz.md`](../12_specializations_and_components/dashboards_data_viz.md) — pre-attentive в data viz

---

## Changelog

- **2026-04-20** — initial. Gestalt 6+ принципов, affordance/signifier различение, F/Z patterns, foveal vision, pre-attentive features, change blindness.
