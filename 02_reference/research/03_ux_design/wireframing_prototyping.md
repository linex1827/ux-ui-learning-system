# 03 — Wireframing & Prototyping: от sketch до интерактивного hi-fi

## TL;DR

Fidelity ≠ качество. Sketch (10 мин/экран) — для ideation; lo-fi wireframes (30 мин/экран) — для structure & flow review; mid-fi (1–2 ч/экран) — для usability testing и stakeholder alignment; hi-fi (2–4 ч/экран) — для финального review, dev-handoff, marketing. Прототипы делятся на click-through (Figma Prototype), interactive (Framer/Figma w/ variables), и motion-rich (ProtoPie/Origami). Code-prototype (React + DS) — когда нужны реальные данные, performance test, или прототип станет частью продукта. Главная ошибка перехода из backend — сразу высокий fidelity без проверки структуры.

---

## 1. Зачем разные fidelity и почему backend-инженер скатывается в hi-fi

Backend-инженер привык: спецификация точная, иначе непонятно. Перенос в дизайн: сразу хочется hi-fi mockup с реальными цветами, типографикой, иконками, real-content. Это **большая ловушка**.

Что теряется при premature hi-fi:
1. **Время на iteration.** Поменять структуру в hi-fi — день; в sketch — 5 минут.
2. **Стейкхолдеры обсуждают цвета**, а не структуру. «Сделай кнопку зелёнее» вместо «правильно ли мы расположили блоки?».
3. **Ложная уверенность.** Hi-fi выглядит «готовым», команда не сомневается в концепции.
4. **Эмоциональная привязка дизайнера.** 4 часа в hi-fi — жалко выбросить, даже если структура неправильная.

**Принцип:** **fidelity should match purpose**. Не выше, не ниже.

```
┌──────────────────────────────────────────────────────────┐
│ FIDELITY × PURPOSE MATRIX                                 │
│                                                           │
│             │ Ideation │ Structure│ Usability│ Handoff   │
│             │          │   review │   test   │           │
│  ───────────┼──────────┼──────────┼──────────┼─────────  │
│  Sketch     │   ✓      │    ~     │    —     │     —     │
│  Lo-fi wire │   ✓      │    ✓     │    ~     │     —     │
│  Mid-fi     │   ~      │    ✓     │    ✓     │     ~     │
│  Hi-fi      │   —      │    ~     │    ✓     │     ✓     │
│  Code-proto │   —      │    —     │    ✓     │     ✓     │
└──────────────────────────────────────────────────────────┘
```

---

## 2. Уровни fidelity по визуальному, контентному и интерактивному измерениям

Fidelity — не одна шкала, а три ортогональные:

```
       VISUAL FIDELITY
       (sketch ──→ pixel-perfect)
              │
              │
              │
   ───────────┼───────────  CONTENT FIDELITY
              │              (lorem ──→ real content)
              │
              │
              ▼
       INTERACTION FIDELITY
       (static ──→ fully interactive)
```

Можно делать lo-fi visual + real content + click-through interaction. Или hi-fi visual + lorem + static. Комбинация диктуется задачей.

Стандартные точки:

| Уровень | Visual | Content | Interaction |
|---------|--------|---------|-------------|
| **Sketch** | руки/маркер | placeholders | none |
| **Lo-fi wire** | grayscale, серые блоки, basic typo | lorem или labels | static |
| **Mid-fi wire** | b/w + минимум grayscale, real layout, system typo | mix lorem + real | basic click-through |
| **Hi-fi mockup** | full visual, brand colors, real typo | real content | none / click-through |
| **Hi-fi prototype** | full visual | real content | interactions, transitions |
| **Code prototype** | full visual или DS | real или mock data | full + performance |

---

## 3. Sketching — недооцененный уровень

**Бумажный/маркерный скетч** — самый дешёвый и быстрый способ исследовать варианты.

**Когда:**
- Раннее ideation, до открытия Figma
- Workshop с командой (sketch на whiteboard / FigJam)
- Crazy-8 техника (8 вариантов экрана за 8 минут — Stanford d.school)
- Communication с не-дизайнерами (никто не боится критиковать каракули)

**Как:**
1. A4/A3 бумага, маркер (карандаш — соблазн стирать).
2. Templates с шаблоном устройства (mobile/desktop frame) — печатные бланки.
3. 5–10 минут на скетч, не больше.
4. Несколько вариантов одного экрана, не один «идеальный».
5. Аннотации стрелками и текстом — что куда переходит.

**Фотографируй и закинь в Figma/FigJam** — это уже артефакт для команды.

**Crazy-8 — золотой стандарт ideation:**
```
1 лист A4 → сложен на 8 ячеек
8 минут → 8 вариантов экрана
По 1 минуте на каждый
Запрет на «идеальный»
Запрет стирать
```

Результат: 8 разных идей, 1–2 из которых годятся для развития.

**Антипаттерн:** «Я плохо рисую». Не нужно красиво — нужно быстро. Прямоугольник + текст + стрелка достаточно для коммуникации.

**Tooling:** бумага. iPad + Apple Pencil + Procreate / Concepts / Freeform. FigJam с brush tool.

---

## 4. Lo-fi wireframes

**Lo-fi wireframe** — grayscale схема, blocks вместо реального контента, без декора.

**Цель:** обсудить **структуру и иерархию**, не визуал.

**Признаки годного lo-fi:**
- Только серые тона + 1 accent (например для CTA)
- Грубая типографика — system font, 2–3 размера
- Placeholder боксы для image (`X` или серый rect)
- Реальные labels, но lorem для длинных текстов
- Нет иконок brand, или geometric placeholders

**Что НЕ обсуждается на lo-fi:**
- Цвета
- Шрифты конкретные
- Иконки
- Иллюстрации
- Анимации

**Что обсуждается:**
- Что на экране есть и чего нет
- Иерархия: что важнее
- Расположение основных блоков
- Грид и breakpoints
- Где CTA, где навигация
- Заполнение состояний (empty, error, loading в схеме)

**Tooling:**
- Figma + wireframe kit (Untitled UI Wireframe, Wireframe by Joey Banks)
- Whimsical — встроенный wireframe mode
- Balsamiq — классика lo-fi (нарочито «эскизный» вид)
- Excalidraw — sketch-style

**Время:** 20–40 минут на экран опытному дизайнеру, до 1.5ч новичку.

---

## 5. Mid-fi: компромисс

**Mid-fi wireframe** — Most практический уровень для продуктовой работы. Real layout, real components, но без полного визуала.

**Признаки:**
- Используются components из DS (без полного theming)
- Real content или близкий к нему (не lorem)
- System palette (greys + 1–2 accent)
- Real типографика DS, но без иллюстраций / brand
- Click-through prototype для основных переходов
- Edge states присутствуют (хотя бы стиха)

**Когда:**
- Usability testing (lo-fi слишком плохо для real users; hi-fi медленно)
- Stakeholder review за пределами кор-команды
- Спека для PM перед reviews

**Совет:** держи mid-fi как «default working state» — большую часть времени дизайнер проводит здесь. В hi-fi уходишь только для финальных artifacts.

---

## 6. Hi-fi mockup и hi-fi prototype

**Hi-fi mockup** — pixel-perfect static с реальным визуалом, real content, реальной типографикой и иконками.

**Hi-fi prototype** — то же + interactions, transitions, animation.

**Для чего hi-fi:**
- Финальный stakeholder approval
- Marketing / sales materials
- Dev-handoff (вместе с Dev Mode)
- Usability testing близкое к real product
- Portfolio (case studies)

**Что обязано быть в hi-fi:**
- Все edge states (см. [`06_empty_error_loading_states.md`](06_empty_error_loading_states.md))
- Responsive variants (mobile, tablet, desktop)
- A11y compliance (контраст, focus state, см. [`../06_accessibility/`](../06_accessibility/))
- Real-content или близкий (не lorem)
- Все states компонентов: default, hover, active, focus, disabled, loading
- Light + dark theme (если поддерживается)
- Localization (хотя бы критичные screens, см. длинные/короткие тексты)

**Tooling:** Figma — обязательно с Variables + Auto Layout, иначе поддерживать hi-fi непосильно. См. [`../07_design_tools/figma_mastery.md`](../07_design_tools/figma_mastery.md).

**Время:** 2–4 ч на экран, и это с использованием готового DS. С нуля — 4–8 ч.

---

## 7. Прототипы: типы и инструменты

Прототип — это «играбельная» версия дизайна. Тип прототипа определяется тем, что нужно проверить.

```
┌──────────────────────────────────────────────────────────┐
│ ТИПЫ ПРОТОТИПОВ                                           │
│                                                           │
│ 1. CLICK-THROUGH                                         │
│    Просто переходы между экранами по тапу                │
│    Tool: Figma Prototype (basic)                         │
│    Время: 10–30 мин на 5–10 экранов                       │
│    Когда: проверить flow, простой usability test         │
│                                                           │
│ 2. INTERACTIVE                                           │
│    Conditions, variables, state changes                  │
│    Tool: Figma Variables, Framer                         │
│    Время: 1–4 ч на flow                                   │
│    Когда: формы, фильтры, conditional UI                 │
│                                                           │
│ 3. MOTION-RICH                                           │
│    Sophisticated transitions, gestures, sensors          │
│    Tool: ProtoPie, Origami Studio, After Effects+Lottie  │
│    Время: 4–20 ч                                         │
│    Когда: motion-heavy, mobile gestures, AR/spatial      │
│                                                           │
│ 4. CODE PROTOTYPE                                        │
│    Real frontend (React/SwiftUI/...)                     │
│    Tool: Cursor + DS, Framer Sites, Figma Make           │
│    Время: 1–5 дней                                       │
│    Когда: real data, performance, may ship as MVP        │
└──────────────────────────────────────────────────────────┘
```

### 7.1 Click-through prototype в Figma

Базовый Figma Prototype mode:
- Connect frames стрелками (interactions tab)
- Триггеры: On Click, On Drag, While Hovering, On Press
- Actions: Navigate to, Open Overlay, Swap component, Set variable
- Animations: Instant, Dissolve, Smart Animate, Move In/Out

**Smart Animate** — Figma определяет matching layers между frames и tween-ит transition. Для button hover, expanded panels, page transitions.

**Best practices Figma prototype:**
- Используй **named flows** для разных сценариев (Login flow, Signup flow)
- Sticky elements (set fixed position on scroll)
- Variants для interactive components (button states)
- Component properties (instance swap, boolean, text)
- Прототип в presentation mode (cmd+option+enter) для testing

### 7.2 Variables и conditional logic в Figma

С 2023 Figma поддерживает Variables и Conditional Logic — реальный quasi-код в прототипе.

**Variables types:**
- Color (для themes)
- Number
- String
- Boolean

**Conditions:**
- `if variable === value → action`
- `else → action`
- Multi-condition (AND/OR)

**Что можно с этим сделать:**
- Form validation (показать ошибку если поле пустое)
- Toggle states (light/dark theme)
- Counter (cart items, likes)
- Faceted filtering (показать/скрыть компоненты по condition)
- Stateful navigation (active tab)

**Limit:** Figma Variables не Turing-complete. Сложная логика (regex, calculations, API calls) — не сделать. Для них нужны Framer/ProtoPie/code.

### 7.3 Framer

Framer — full-fledged prototyping tool с возможностью publish реального website.

**Сильные стороны:**
- React-based components — кастомные элементы на JS
- CMS — реальные данные в прототипе
- Publish to web (deploy за минуты)
- Forms, integrations
- Анимация через timeline и transitions

**Когда Framer:**
- Marketing site (production-ready)
- Прототип с real data (CMS feed)
- Когда нужно показать interactions, которые в Figma не сделать

**Когда не нужен:**
- Простой click-through — overkill
- Internal admin / B2B — обычно не Framer
- Когда команда уже инвестирована в Figma

### 7.4 ProtoPie

ProtoPie — для **сложных interactions, особенно mobile и motion-heavy**.

**Сильные стороны:**
- Sensor input (accelerometer, GPS, microphone)
- Voice input / output
- Hardware integration (Hue lights, IoT)
- Sophisticated chained interactions
- Multi-device (sync между tablet и phone)
- Cloud-based prototypes доступные через QR

**Когда ProtoPie:**
- Apple Watch / wearables
- AR/VR concepts
- Voice interfaces (Alexa, Siri)
- Sophisticated gestures (pinch, swipe + condition)

**Когда нет:**
- Простые web/mobile flows — overkill
- Кривая обучения steep, не оправдывает себя для простых случаев

### 7.5 Origami Studio (Meta)

Бесплатный, но nodal-based (как Houdini для дизайна). Очень мощный для motion и conditional logic. Steep curve. В основном используется в Meta и среди motion-дизайнеров.

### 7.6 Code prototypes

Когда дизайн перерастает Figma:

```
┌──────────────────────────────────────────────────────────┐
│ КОГДА КОД-ПРОТОТИП ОПРАВДАН                              │
│                                                           │
│ • Нужны REAL DATA из API (не mock)                       │
│ • PERFORMANCE testing (FPS, latency)                     │
│ • RESPONSIVE behavior на real screens (не frames)        │
│ • A11Y validation real screen-readers                    │
│ • Sophisticated animations с physics                     │
│ • Прототип может стать MVP / shipping product            │
│ • DS уже есть в коде, экономнее использовать его         │
└──────────────────────────────────────────────────────────┘
```

**Stack-options 2026:**

| Stack | Кто | Скорость |
|-------|-----|----------|
| **Framer Sites** | Designer-friendly, no-code → low-code | Часы |
| **Figma Make** (AI prompt → React) | Любой дизайнер | Минуты на экран |
| **v0.dev** (Vercel) | Designer + light coding | Минуты |
| **Cursor + Tailwind + DS** | Designer-coder | Часы–дни |
| **Plasmic / Builder.io** | Visual-to-code teams | Дни |

См. [`../09_ai_design_tools/ai_augmented_workflow.md`](../09_ai_design_tools/ai_augmented_workflow.md) для AI-aided code prototyping.

---

## 8. Paper prototyping — всё ещё актуально

Несмотря на цифровые инструменты, paper prototyping не умер. Сценарии:

1. **Очень ранний concept test.** До того как открыл Figma, тестируешь идею с 5 людьми за вечер.
2. **Workshop на whiteboard.** Команда расставляет «экраны» (стикеры) и «жмёт» (палец) — выявляет flow gaps.
3. **Дешёвый usability test.** Один экран = 1 лист, «нажми сюда» = переключаем лист. Пользователь бесплатно даёт feedback по структуре.
4. **Storyboard для презентации.** Серия panels с user в контексте.

**Преимущества:**
- 0 минут setup
- Нет «полированности» — критика откровенная
- Быстрая итерация (минуты)
- Доступно везде, не требует софта

**Tooling:** A4 + маркер. UI Stencils (печатные шаблоны iPhone/Android). POP (Marvel) — фотографируешь скетчи и делаешь click-through prototype.

---

## 9. Wireframe kits для Figma

Не нужно рисовать с нуля. Топ kits 2026:

- **Wireframe Kit by Joey Banks** (free) — клиссика, минималистичные wireframes
- **Untitled UI Wireframe Kit** ($49 once) — extensive, hundreds of components
- **Figma Community: «Wireframes»** — поиск, десятки бесплатных
- **Material Wireframe Kit** — для Android/Material concepts
- **iOS Wireframe Kit by Apple (Sketch/Figma)** — для iOS concepts

Используй kit чтобы сэкономить часы на boilerplate, но не «прячься за ним» — иногда нужен custom layout.

---

## 10. От wireframe к hi-fi: процесс

```
┌────────────────────────────────────────────────────────────┐
│ ЭТАПЫ ОТ ИДЕИ ДО HI-FI                                      │
│                                                             │
│ 1. Sketch (5–10 мин/экран) — Crazy-8 или solo              │
│    │                                                        │
│    ▼                                                        │
│ 2. Lo-fi wireframe (20–40 мин/экран) — Figma/Whimsical     │
│    │                                                        │
│    ├── stakeholder review structure → iterate              │
│    │                                                        │
│    ▼                                                        │
│ 3. Click-through prototype (lo-fi, 30 мин/flow)            │
│    │                                                        │
│    ├── usability test → iterate IA/flow                    │
│    │                                                        │
│    ▼                                                        │
│ 4. Mid-fi (1–2 ч/экран) — DS components, real content      │
│    │                                                        │
│    ├── stakeholder review interaction → iterate            │
│    │                                                        │
│    ▼                                                        │
│ 5. Hi-fi mockup (2–4 ч/экран) — full visual                │
│    │                                                        │
│    ├── design critique → iterate visual                    │
│    │                                                        │
│    ▼                                                        │
│ 6. Hi-fi interactive prototype (1–4 ч/flow)                │
│    │                                                        │
│    ├── final usability test → minor iterate                │
│    │                                                        │
│    ▼                                                        │
│ 7. Edge states, responsive, a11y pass (varies)             │
│    │                                                        │
│    ▼                                                        │
│ 8. Dev handoff (Dev Mode, spec, demo session)              │
│    См. ../11_practice_workflow/dev_handoff_qa.md                 │
└────────────────────────────────────────────────────────────┘
```

**Не пропускай этапы.** Прыжок sketch → hi-fi почти всегда заканчивается переделкой структуры.

**Параллельность:** в больших проектах разные части flow одновременно на разных fidelity (новый раздел ещё в lo-fi, старый уже в hi-fi).

---

## 11. Documentation и аннотации

Wireframe / mockup без аннотаций — половина работы. Команда не угадает поведение.

**Что аннотируется:**
- Поведение динамических элементов (что показать при hover/click)
- Условия отображения (если user logged in / if cart empty)
- Validation rules для форм
- Error messages
- Loading states
- Empty states
- Interactions для prototype (что куда переходит)
- Source данных (API / static / user input)
- Edge cases

**Tooling для аннотаций:**
- Figma Comments (легковесно)
- Аннотации plugin (Annotations Kit, Figma Annotate)
- Figma Dev Mode notes
- Notion / Confluence спека рядом
- Loom — видео-walkthrough (часто эффективнее текста)

---

## 12. Прототип как usability-test material

Прототип, на котором будут тестировать пользователей, должен быть готов к этому:

**Чек-лист prototype для usability test:**
- [ ] Все основные actions работают (clickable то, что нужно)
- [ ] Dead-ends обозначены или ведут куда-то (не «ничего не происходит»)
- [ ] Edge states присутствуют (показать пользователю что-то)
- [ ] Real content (lorem отвлекает, пользователь читает «что за латынь»)
- [ ] Mobile/desktop variant соответствует устройству теста
- [ ] Без обучающих оверлеев / меток (которых не будет в production)
- [ ] Cursor/touch indicators выключены если ломают тест
- [ ] Сохранён shareable link для unmoderated test (Maze)

См. [`../02_ux_research/usability_testing.md`](../02_ux_research/usability_testing.md).

---

## 13. Когда нужен реальный код-прототип, а Figma не хватает

**Сигналы что пора переключаться на код:**

1. **Performance** — нужно проверить что работает на real device (списки, scroll, animations)
2. **Real data scaling** — 1000 элементов в списке выглядят иначе чем 5
3. **Network conditions** — slow 3G, offline behavior
4. **Multi-user / real-time** — collaboration, optimistic UI
5. **Sensors / hardware** — camera, microphone, accelerometer, BLE
6. **Touch interactions** — pinch zoom, complex gestures
7. **Cross-platform проверка** — iOS+Android+Web одной кодбазы
8. **Будет shipped** — если прототип пойдёт в prod, лучше сразу в коде с DS

**Code prototyping stack 2026 (для дизайнеров):**

```
Designer-friendly:
• Framer (visual + React custom code)
• Figma Make (prompt → React via AI)
• v0.dev (prompt → React)

Designer-coder:
• Cursor + Tailwind + shadcn/ui
• Next.js + DS components
• Storybook (для отдельных components)

Production-bound:
• Project DS components + Cursor/Claude Code
• Code Connect (Figma ↔ GitHub mapping)
```

---

## 14. Анти-паттерны

1. **Сразу hi-fi.** Структура не проверена, теряешь дни.
2. **«Я плохо рисую»** → не делает sketches. Карандашные wireframes — норма.
3. **Lorem ipsum в hi-fi.** Stakeholder обсуждает «что за текст» вместо дизайна.
4. **Wireframe без edge states.** В production это превратится в баги.
5. **Hi-fi без a11y проверки.** Контраст 2:1 не пройдёт WCAG, переделывать.
6. **Прототип без edge cases для usability test.** Пользователь дойдёт до empty state и зависнет.
7. **Single-screen wireframes.** Без flow между экранами тестировать нечего.
8. **Игнорирование mobile.** Mobile flow ≠ desktop flow в большинстве cases.
9. **Premature interactivity.** Сложный prototype до подтверждения структуры.
10. **Wireframe с 50 components на экране.** Невозможно протестировать, перегружает.
11. **Прототип без responsive.** Stakeholder открывает на ноуте, ничего не помещается.
12. **Hi-fi без dev-handoff prep.** Дизайнер делает красиво, инженер не понимает spec.
13. **«Покажу клиенту только полированное».** Клиент не вовлечён в процесс, в конце всё ломается.
14. **Один монолитный Figma file для всего.** Невозможно работать командой, file тормозит.
15. **Wireframe без grids/spacing.** Hi-fi потом не сядет на 8px grid, всё переверстывается.

---

## 15. Бюджет времени и сил

Грубая прикидка для middle-дизайнера на новую feature (5–10 экранов):

| Этап | Время | Заметка |
|------|-------|---------|
| Research / IA / flow | 4–8 ч | См. `01`, `02` файлы |
| Sketches | 2–3 ч | Crazy-8 + iterations |
| Lo-fi wireframes | 4–6 ч | 5–10 экранов |
| Lo-fi prototype + test | 4–8 ч | Setup + 5 user tests |
| Iterate after test | 4–8 ч | Часто полная переделка ~30% |
| Mid-fi | 8–16 ч | Включая DS components |
| Hi-fi | 16–32 ч | Edge states, responsive, themes |
| Hi-fi prototype | 4–8 ч | Для review и handoff |
| Aннотации, handoff prep | 4–6 ч | |
| **Итого** | **~50–95 ч** | 1.5–2.5 недели full-time |

Junior удваивай. Senior в DS-zрелой команде уменьшай на 30–40%.

---

## 16. Tooling сводно

| Задача | Tool | Цена |
|--------|------|------|
| Sketch (digital) | Procreate, Concepts, FigJam, Excalidraw | $0–10/once |
| Lo-fi wireframe | Figma + kit, Whimsical, Balsamiq | Figma free / $10–10/мес |
| Mid/Hi-fi mockup | Figma | $0–16/мес |
| Click-through proto | Figma Prototype | included |
| Interactive proto | Figma Variables, Framer | included / $5+/мес |
| Motion-rich proto | ProtoPie, Origami | $13+/мес / free |
| Code prototype | Framer, Figma Make, v0, Cursor | $5–30/мес |
| Aннотации | Figma Comments, Annotations Kit | free |
| Handoff | Figma Dev Mode | $25/seat |

См. [`../07_design_tools/prototyping_tools.md`](../07_design_tools/prototyping_tools.md) для глубокого разбора.

---

## 17. Further reading

- **Книга:** Todd Zaki Warfel — «Prototyping: A Practitioner's Guide» (Rosenfeld Media)
- **NN/g:** «UX Prototypes: Low Fidelity vs. High Fidelity» — [https://www.nngroup.com/articles/ux-prototype-hi-lo-fidelity/](https://www.nngroup.com/articles/ux-prototype-hi-lo-fidelity/)
- **NN/g:** «Paper Prototyping: The 10 Most Common Limitations» — [https://www.nngroup.com/articles/paper-prototyping/](https://www.nngroup.com/articles/paper-prototyping/)
- **Smashing:** «How To Use Wireframing And Prototyping To Improve Workflow» — [https://www.smashingmagazine.com/2018/03/wireframing-prototyping/](https://www.smashingmagazine.com/2018/03/wireframing-prototyping/)
- **Figma docs:** Variables и Conditional Logic — [https://help.figma.com/hc/en-us/articles/15339657135383](https://help.figma.com/hc/en-us/articles/15339657135383)
- **Framer docs / Academy** — [https://www.framer.com/academy/](https://www.framer.com/academy/)
- **ProtoPie School** — [https://www.protopie.io/learn](https://www.protopie.io/learn)
- **Stanford d.school:** «Crazy 8s» method — [https://dschool.stanford.edu/resources](https://dschool.stanford.edu/resources)
- **Figma Config talks (YouTube)** — Variables/Prototype/Make demos
- **Книга:** Bill Buxton — «Sketching User Experiences» (классика про роль скетчей)

---

## 18. Cross-references

- [`01_information_architecture.md`](01_information_architecture.md) — IA до wireframes
- [`02_user_flows.md`](02_user_flows.md) — flow → wireflow → wireframes
- [`04_interaction_patterns.md`](04_interaction_patterns.md) — паттерны воплощаются в prototype
- [`05_forms_inputs.md`](05_forms_inputs.md) — формы как частая часть prototype
- [`06_empty_error_loading_states.md`](06_empty_error_loading_states.md) — обязательны в hi-fi
- [`../02_ux_research/usability_testing.md`](../02_ux_research/usability_testing.md) — prototype как test material
- [`../07_design_tools/figma_mastery.md`](../07_design_tools/figma_mastery.md) — глубже про Figma
- [`../07_design_tools/prototyping_tools.md`](../07_design_tools/prototyping_tools.md) — Framer, ProtoPie, Origami
- [`../09_ai_design_tools/ai_augmented_workflow.md`](../09_ai_design_tools/ai_augmented_workflow.md) — AI для prototyping
- [`../11_practice_workflow/dev_handoff_qa.md`](../11_practice_workflow/dev_handoff_qa.md) — handoff после hi-fi

---

## Changelog

- **2026-04-20** — создан как часть roadmap. Структура: fidelity matrix, sketch (Crazy-8), lo-fi/mid-fi/hi-fi wireframes, типы прототипов (click-through/interactive/motion/code), Figma Variables и conditional logic, Framer/ProtoPie/Origami, paper prototyping, wireframe kits, бюджет времени, tooling, антипаттерны.
