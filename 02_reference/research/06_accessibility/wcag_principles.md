# 01 — WCAG: принципы POUR, версии 2.1/2.2, законодательство (EAA, ADA)

## TL;DR

WCAG (Web Content Accessibility Guidelines) — стандарт W3C, на котором держится цифровая accessibility. Структура: **4 принципа POUR** (Perceivable, Operable, Understandable, Robust) → 13 guidelines → 78–86 success criteria (SC) с уровнями A / AA / AAA. **WCAG 2.1 AA — обязательный минимум** на 2026 год для коммерческих продуктов. **WCAG 2.2 (опубликован 5 октября 2023)** добавил 9 новых SC — focus not obscured, target size 24×24, accessible authentication. **EAA (European Accessibility Act)** вступил в силу **28 июня 2025** — теперь в EU за неcompliance штраф. **ADA (US)** ссылается на WCAG в судебной практике де-факто. Без понимания POUR и базовых SC дизайнер не доходит до middle.

---

## 1. Зачем это backend-разработчику

A11y — это не «фича для слепых». Это:

1. **Legal risk.** Domino's Pizza проиграл Верховному суду США (2019), Target заплатил $6M в 2008. EAA с 28.06.2025 распространил аналогичную ответственность на ЕС.
2. **Аудитория.** ~16% мирового населения имеет ту или иную форму инвалидности (WHO, 2023). Плюс ситуативные ограничения (солнце на экране, шум, одна рука занята).
3. **SEO и качество кода.** Семантический HTML, корректные landmark'и, alt-тексты — побочно дают SEO-buff.
4. **Engineering hygiene.** Доступный фронт = тот, который думали о состояниях, фокусе, контракте «клавиатура — экран — речь». Это ровно та же дисциплина, что инварианты в backend.

WCAG — это **спецификация**, а не «гайд по красоте». Читается как RFC. Каждый SC — testable assertion с пометкой уровня (A/AA/AAA). Дизайнер обязан знать, к какому SC он апеллирует, когда защищает решение.

---

## 2. Структура WCAG: POUR → guidelines → success criteria

### POUR — четыре принципа

```
P — Perceivable      контент должен быть воспринимаем (зрение, слух, осязание)
O — Operable         элементы управления должны быть доступны (мышь, клавиатура, voice)
U — Understandable   контент и UI должны быть понятны
R — Robust           контент должен надёжно работать с assistive tech (screen readers и т.д.)
```

Под каждым принципом — guidelines (1.1, 1.2, 2.1, …). Под каждым guideline — success criteria (1.1.1, 1.4.3, 2.4.7, …).

Уровни:
- **A** — must-have, без этого продукт исключает целые группы.
- **AA** — индустриальный стандарт, цель регуляторов.
- **AAA** — высочайший. Не везде применим (некоторые SC противоречат сами себе на complex UI).

### Полный mental-model

```
WCAG 2.1
├── 1. Perceivable
│   ├── 1.1 Text Alternatives        → 1.1.1 Non-text Content (A)
│   ├── 1.2 Time-based Media          → captions, audio description
│   ├── 1.3 Adaptable                 → 1.3.1 Info & Relationships (A)
│   ├── 1.4 Distinguishable           → 1.4.3 Contrast Min (AA), 1.4.11 Non-text Contrast (AA)
├── 2. Operable
│   ├── 2.1 Keyboard Accessible       → 2.1.1 Keyboard (A), 2.1.2 No Keyboard Trap (A)
│   ├── 2.2 Enough Time               → 2.2.1 Timing Adjustable (A)
│   ├── 2.3 Seizures                  → 2.3.1 Three Flashes (A)
│   ├── 2.4 Navigable                 → 2.4.3 Focus Order (A), 2.4.7 Focus Visible (AA)
│   ├── 2.5 Input Modalities          → 2.5.5 Target Size 44×44 (AAA в 2.1)
├── 3. Understandable
│   ├── 3.1 Readable                  → 3.1.1 Language of Page (A)
│   ├── 3.2 Predictable               → 3.2.3 Consistent Navigation (AA)
│   ├── 3.3 Input Assistance          → 3.3.1 Error Identification (A), 3.3.2 Labels (A)
├── 4. Robust
│   └── 4.1 Compatible                → 4.1.2 Name, Role, Value (A), 4.1.3 Status Messages (AA)
```

В 2.2 добавились 2.4.11/2.4.12 (focus not obscured), 2.5.7/2.5.8 (dragging, target size 24×24), 3.2.6 (consistent help), 3.3.7/3.3.8 (redundant entry, accessible authentication).

---

## 3. POUR на практике: что делает дизайнер по каждому принципу

### 3.1 Perceivable (воспринимаемо)

**Что обязан обеспечить дизайнер:**
- **Alt-тексты на изображения**, не несущие декоративной нагрузки (1.1.1, A). Decorative — `alt=""`, не пропуск.
- **Captions для видео** (1.2.2, A). Auto-captions YouTube — стартовый минимум, transcript — лучше.
- **Контраст текста ≥ 4.5:1** для normal, **3:1** для large (≥18pt или ≥14pt bold), **3:1** для UI-компонент и графики (1.4.3, 1.4.11; AA). Подробно — [`02_contrast_typography_a11y.md`](02_contrast_typography_a11y.md).
- **Не передавать смысл цветом одним** (1.4.1, A). Красный обвод = ошибка, плюс иконка / текст.
- **Resize text до 200%** без потери функциональности (1.4.4, AA).
- **Reflow на 320 CSS-px ширине** без горизонтального скролла (1.4.10, AA).

### 3.2 Operable (управляемо)

- **Всё доступно с клавиатуры** (2.1.1, A). Если только hover — это barrier.
- **Нет keyboard trap** (2.1.2, A). Из модалки можно выйти Esc или Tab за пределы.
- **Видимый focus indicator** (2.4.7, AA). И его контраст ≥ 3:1 к фону (новое в 2.4.13 — WCAG 2.2, AA).
- **Logical tab order** (2.4.3, A). По колонкам, по визуальной иерархии.
- **Skip link** "Skip to main content" (2.4.1, A) — особенно для длинных навигационных блоков.
- **Target size ≥ 24×24 CSS-px** для интерактивных элементов (2.5.8, AA в 2.2). Раньше было 44×44 в AAA.
- Подробно — [`03_keyboard_screenreader_aria.md`](03_keyboard_screenreader_aria.md).

### 3.3 Understandable (понимаемо)

- **`<html lang="en">`** на странице (3.1.1, A). На фрагментах с другим языком — `lang="ru"`.
- **Consistent navigation** (3.2.3, AA). Header/menu в одном месте на всех страницах.
- **Labels на полях форм** (3.3.2, A). Placeholder ≠ label.
- **Error identification + suggestion** (3.3.1 / 3.3.3). Не просто «invalid», а «email должен содержать @».
- **Plain language**. WCAG 3.1.5 рекомендует уровень нижней средней школы (AAA, но влияет на всё).

### 3.4 Robust (надёжно)

- **Корректный HTML, валидные роли** (4.1.2, A). `<button>` вместо `<div onclick>`.
- **Status messages** для динамики без shift фокуса (4.1.3, AA) — `role="status"`, `aria-live="polite"`.
- **ARIA только когда HTML нечем выразить** (правило #1 ARIA). См. [`03_keyboard_screenreader_aria.md`](03_keyboard_screenreader_aria.md).

---

## 4. Что нового в WCAG 2.2 (опубликовано 5 октября 2023)

9 добавленных SC. Релевантные для UI-дизайнера:

### 2.4.11 Focus Not Obscured (Minimum) — AA

Когда элемент получает фокус, он **не должен полностью** перекрываться другим контентом (sticky header, cookie banner, sticky footer, открытый modal). Хотя бы часть фокусируемого элемента должна быть видна.

**Практика дизайнера:** проверять interaction со sticky header'ом. Дать `scroll-padding-top` контейнеру, или sticky header не делать, или модалки/баннеры не должны накладываться на focusable area.

### 2.4.12 Focus Not Obscured (Enhanced) — AAA

Полностью видимый focus, **никаких** перекрытий.

### 2.5.7 Dragging Movements — AA

Любое действие, требующее drag (slider, kanban-карточка, zoom-pinch), должно иметь альтернативу одним указателем (click/tap). Slider — `+/-` кнопки, kanban — context-menu «move to column». Исключение: если drag — единственно возможный способ (например, signature).

### 2.5.8 Target Size (Minimum) — AA

Интерактивные target'ы ≥ **24 × 24 CSS-px**. Если меньше, должна быть «exception» — undo-link в toast, например.

Раньше 44 × 44 был AAA в 2.1; теперь 24 × 24 — AA в 2.2 как минимум, 44 × 44 остался AAA (2.5.5).

### 3.2.6 Consistent Help — A

Если механизм помощи (chat, support email, contact form, FAQ) повторяется на нескольких страницах — он должен быть в одном и том же относительном порядке.

### 3.3.7 Redundant Entry — A

Не заставлять вводить ту же информацию дважды в рамках процесса. Auto-fill адреса доставки в biling, кнопка «same as shipping».

### 3.3.8 Accessible Authentication (Minimum) — AA

Запрещены **cognitive function tests** (запомнить пароль, разгадать picture-puzzle, transcribe из памяти) если нет альтернативы. Допустимо: распознавание объектов, password manager (autocomplete не ломать), отправка кода на email/SMS.

### 3.3.9 Accessible Authentication (Enhanced) — AAA

Запрещены даже распознавание объектов и личного контента.

---

## 5. Законодательство 2026

### EAA — European Accessibility Act

- **Директива 2019/882**, вступила в силу **28 июня 2025**.
- Применяется к: e-commerce, банкингу, e-books, ATM, ticket-машинам, smartphone, ОС, audiovisual media services и др.
- Требует **WCAG 2.1 AA** как технический baseline (через стандарт **EN 301 549**).
- Штрафы: страна-зависимы. Германия — до €100 000, Италия — до 5% оборота за нарушение.
- Малый бизнес (< 10 employees, < €2M оборот) частично исключён, но не для всех категорий.

### ADA — Americans with Disabilities Act

- 1990 года, не упоминает digital прямо.
- DOJ официально признал применимость к web в **апреле 2024** (Title II — государственный сектор), для **Title III** (бизнес) — через судебную практику.
- 2023 год: **4 605** ADA web lawsuits в США (UsableNet trend report). Стандартом по факту считается WCAG 2.1 AA.

### Section 508 (US Federal)

- Фед. правительство и подрядчики. Привязан к WCAG 2.0 AA с 2018, идёт обновление к 2.1.

### Другие

- **AODA** (Accessibility for Ontarians with Disabilities Act) — Канада, Ontario; deadline 1 января 2025.
- **UK Public Sector Bodies Accessibility Regulations 2018** — WCAG 2.1 AA.
- **Israeli Standard 5568** — WCAG 2.0 AA.
- **Australia DDA**, **Japan JIS X 8341** — все в орбите WCAG.

Тренд: **WCAG 2.1 AA — общемировой минимум к 2026.** WCAG 2.2 уже принят в UK Public Sector с октября 2024.

---

## 6. WCAG 3.0 — что готовится

WCAG 3.0 (рабочее название «Silver») — следующее поколение. Public Working Draft с 2021, **не финализирован**, не рекомендован к compliance'у в 2026.

Что меняется концептуально:
- Заменяет binary pass/fail на **scoring** (bronze/silver/gold).
- Включает не только web, но и любой digital content.
- Контраст — переход на **APCA (Advanced Perceptual Contrast Algorithm)** от Andrew Somers вместо WCAG 2.x формулы. См. [`02_contrast_typography_a11y.md`](02_contrast_typography_a11y.md#апca).
- Пока — НЕ ссылаться на «WCAG 3» в product docs/contracts. Использовать 2.1 AA как baseline + 2.2 как стрейч.

---

## 7. Conformance: как объявить страницу/продукт «WCAG 2.1 AA compliant»

Формальное соответствие требует **5 conditions** (WCAG conformance):

1. **Conformance level** заявлен (A / AA / AAA).
2. **Full pages** — каждая страница соответствует, не «99%».
3. **Complete processes** — multi-step flow (checkout, регистрация) — все шаги соответствуют.
4. **Only accessibility-supported technologies** — фичи браузера, на которые опираешься, должны поддерживаться assistive tech.
5. **Non-interference** — нон-conformant контент не должен мешать остальной странице.

**Practical takeaway:** «AA-compliant» — это пройдённый аудит со зафиксированной датой и scope, а не «мы стараемся». Юридически — требует accessibility statement.

### Accessibility statement

Должен содержать:
- Название/URL продукта, scope (что покрыто).
- Целевой conformance level (AA).
- Дата оценки + кто проводил.
- Список known issues + ETA на fix.
- Контакт для feedback.
- Альтернативы для non-conformant частей.

Шаблон: [W3C Accessibility Statement Generator](https://www.w3.org/WAI/planning/statements/generator/).

---

## 8. Где WCAG не помогает (и что добавлять)

WCAG покрывает **техническую сторону**. НЕ покрывает:
- **Cognitive accessibility глубоко.** Plain language, predictable patterns, error recovery — частично в 3.x, но недостаточно. Дополнить — [`04_inclusive_design.md`](04_inclusive_design.md).
- **Mental health / sensory overload.** Анимация, плотность, motion — есть `prefers-reduced-motion`, но дизайн-решение шире.
- **Cultural inclusivity** — RTL, локализация, color symbolism. Internationalization — отдельная дисциплина.
- **Design choices.** WCAG разрешает плохой дизайн с правильным контрастом. Heuristics + UX research — дополнение, не замена.

---

## 9. Roadmap внедрения a11y в продукт (как процесс)

Уровень 0 — chaos. Уровень 4 — embedded.

| Уровень | Признаки | Как двинуться вперёд |
|--|--|--|
| 0 | Нет понимания, что такое WCAG | Прочитать этот файл и три соседних в `06_accessibility/` |
| 1 | Дизайнер знает контраст, focus | Чек-лист в Figma-template, Stark plugin |
| 2 | a11y в Definition of Done | axe DevTools в каждой PR, ручной keyboard test |
| 3 | a11y в дизайн-системе | Component-level docs «as accessible», ARIA-recipe per pattern |
| 4 | a11y owned by team | Регулярные user-test'ы со screen reader users, axe в CI/CD, accessibility statement, training |

Большинство продуктов застревает на 1-2.

---

## 10. Инструменты

### Аудит и проверка
- **axe DevTools** (browser ext + CLI + CI) — золотой стандарт, [deque.com/axe](https://www.deque.com/axe/). Обнаруживает ~50% автоматизируемых нарушений.
- **WAVE** (WebAIM) — [wave.webaim.org](https://wave.webaim.org/). Visual-overlay аудит.
- **Lighthouse a11y** (Chrome DevTools) — встроен. Минимум на каждую PR.
- **IBM Equal Access Toolkit** — open-source альтернатива axe.
- **Pa11y** — CLI/CI [pa11y.org](https://pa11y.org/).
- **Polypane** — браузер для дизайнеров, встроены a11y, contrast, viewport simulation; $12-16/мес.

### Figma-плагины
- **Stark** ([getstark.co](https://www.getstark.co/)) — contrast checker, focus order simulator, vision simulator. Free + Pro $60/year.
- **Able** — contrast & blindness checks. Free.
- **Contrast** by WillowTreeApps — quick check.
- **A11y Annotation Kit** — для разметки handoff'а.

### Screen readers (для ручного тестирования — обязательно)
- **NVDA** (Windows, free, [nvaccess.org](https://www.nvaccess.org/)) — самый используемый.
- **JAWS** (Windows, paid) — enterprise.
- **VoiceOver** (macOS/iOS, встроен) — `Cmd+F5`.
- **TalkBack** (Android, встроен).

Используй комбинацию NVDA + Firefox/Chrome (Windows VM или real machine) и VoiceOver + Safari (Mac/iOS) — это >90% реальных пользователей.

Подробно — [`03_keyboard_screenreader_aria.md`](03_keyboard_screenreader_aria.md).

### Документация и compliance
- [W3C ARIA Authoring Practices](https://www.w3.org/WAI/ARIA/apg/) — как реализовывать комбобоксы, диалоги, табы.
- [WCAG 2.1 Quick Reference](https://www.w3.org/WAI/WCAG21/quickref/) — кликабельный чек-лист по SC.
- [WCAG 2.2 What's New](https://www.w3.org/WAI/standards-guidelines/wcag/new-in-22/) — диff к 2.1.

---

## 11. Red flags

1. **«У нас нет таких пользователей»** — есть, ты их не знаешь. Screen reader пользователи редко жалуются — уходят молча.
2. **«Сделаем accessibility в v2»** — никогда не делается. Технический долг растёт нелинейно. Стоимость retrofit ≈ 30× стоимости initial design.
3. **Полагаться на overlay-tools** (accessiBe, UserWay, EqualWeb) — не работает (см. [overlayfactsheet.com](https://overlayfactsheet.com/) — заявление 700+ a11y-экспертов). Юристы судят даже сайты с overlay.
4. **Только automated tests** — axe ловит ~50% issues. Manual + screen-reader test обязателен.
5. **«Контраст пройден — значит accessible»** — контраст это один SC из ~50 в AA.
6. **`alt="image"`** — это вреднее, чем `alt=""`. Decorative — пустой alt; смысловое — описание.
7. **`<div onclick>` вместо `<button>`** — не focusable, не announced как button, не keyboard-доступен.
8. **Outline:none без замены** — убираешь focus indicator → ломаешь 2.4.7.
9. **Цвет как единственный сигнал** — красное поле = ошибка, нужен ещё текст и/или иконка.
10. **Auto-play видео со звуком** — нарушает 1.4.2 (A).

---

## 12. Cheat-sheet: minimal AA-чеклист для дизайнера

При сдаче макета должно быть TRUE по каждому пункту:

- [ ] Контраст текста ≥ 4.5:1 (или 3:1 для large/bold)
- [ ] Контраст UI-границ, иконок ≥ 3:1
- [ ] Видимый focus indicator на всех interactive (≥ 3:1 контраст к фону)
- [ ] Touch target ≥ 24×24 (лучше 44×44)
- [ ] Информация дублирована не только цветом
- [ ] Все формы имеют видимые labels
- [ ] Error message конкретный и рядом с полем
- [ ] Tab-order логичный (соответствует визуальному)
- [ ] Skip link / landmarks предусмотрены
- [ ] Все изображения имеют alt (или decorative)
- [ ] Видео имеет captions, аудио — transcript
- [ ] Reflow до 320px ширины без горизонтального скролла
- [ ] Анимация уважает `prefers-reduced-motion`
- [ ] Modal: focus-trap + Esc + return focus
- [ ] Динамические обновления используют live regions

Распечатать, повесить рядом с монитором первые 6 месяцев.

---

## 13. Further reading

- [WCAG 2.1 (W3C Recommendation)](https://www.w3.org/TR/WCAG21/) — официальный текст.
- [WCAG 2.2 (W3C Recommendation, Oct 2023)](https://www.w3.org/TR/WCAG22/) — диф и новые SC.
- [WAI Quick Reference](https://www.w3.org/WAI/WCAG21/quickref/) — чек-лист для дизайнеров.
- [WebAIM: WCAG checklist](https://webaim.org/standards/wcag/checklist) — практическая интерпретация.
- [Deque University](https://dequeuniversity.com/) — курсы (платные, золотой стандарт).
- [The A11Y Project](https://www.a11yproject.com/) — community ресурсы.
- [Anna E. Cook: WCAG 2.2 explained](https://www.smashingmagazine.com/2023/10/wcag-2-2-changes-developers-need-know/) — на Smashing Magazine.
- [European Accessibility Act overview](https://accessibility.blog.gov.uk/2024/02/29/european-accessibility-act/) — UK Government Digital Service.
- [UsableNet 2024 ADA report](https://blog.usablenet.com/the-2024-midyear-report-on-ada-digital-accessibility-lawsuits) — судебная статистика.
- [Microsoft Inclusive Design](https://inclusive.microsoft.design/) — фреймворк.
- [W3C ARIA Authoring Practices Guide](https://www.w3.org/WAI/ARIA/apg/) — паттерны реализации.

---

## Cross-references

- [`02_contrast_typography_a11y.md`](02_contrast_typography_a11y.md) — формулы контраста, APCA, шрифты
- [`03_keyboard_screenreader_aria.md`](03_keyboard_screenreader_aria.md) — keyboard, screen reader, ARIA на практике
- [`04_inclusive_design.md`](04_inclusive_design.md) — за пределами WCAG: cognitive, situational, i18n
- [`../05_design_systems/component_architecture.md`](../05_design_systems/component_architecture.md) — встроенная a11y в компоненты
- [`../07_design_tools/handoff_devmode_storybook.md`](../07_design_tools/handoff_devmode_storybook.md) — axe в pipeline
- [`../11_practice_workflow/dev_handoff_qa.md`](../11_practice_workflow/dev_handoff_qa.md) — accessibility в DoD

---

## Changelog

- **2026-04-20** — создан. POUR + WCAG 2.1 AA + 2.2 новые SC + EAA / ADA + WCAG 3 / APCA preview + roadmap внедрения + чек-лист.
