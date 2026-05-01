# METHODOLOGY — как учиться backend-dev'у эффективно

> Не «прочитал → забыл». Активные техники + daily routine + AI-mentor + recovery + backend bridge. Цель — knowledge retention 70%+ через 6 мес vs 5-10% при пассивном чтении (forgetting curve Ebbinghaus).

## TL;DR

1. **Active recall + spaced repetition** — главные две техники. Пассивное чтение бесполезно. После каждого roadmap-файла — 3 вопроса в журнал, повтор через 1/3/7/21 день.
2. **Deliverable-driven** — каждая неделя должна закончиться ship-able артефактом, иначе нет fixation. Не «прочитал главу», а «нарисовал 3 экрана».
3. **AI mentor через Claude Opus 4.7** — еженедельные critique sessions заменяют недостающего senior-ментора. Конкретные prompts ниже.
4. **Backend bridge** — 90% дизайн-концепций имеют programming-аналог. Используй existing mental models, не учи с нуля.
5. **Daily routine 90/60/15** — 90 мин deep work (чтение+конспект) → 60 мин practice (Figma) → 15 мин review (журнал). 6 дней/нед.
6. **Recovery protocols** — пропустил 3 дня? Не нагоняй, переходи в режим maintenance. Пропустил неделю? Honest assessment, продлевай roadmap.

---

## 1. Принципы обучения для professional career-switcher

### 1.1 Active Recall — главная техника

**Проблема:** прочитанный roadmap-файл (400-700 строк) забывается на 80% за 7 дней (Ebbinghaus forgetting curve).

**Решение:** после каждого файла — генерируешь **3 вопроса в журнал**, отвечаешь на них **без подглядывания** через:
- День 1 (вечер дня чтения)
- День 3
- День 7
- День 21

Это **5 повторений = 70%+ retention через полгода**.

**Шаблон вопросов:**
- **Concept:** «что такое X и зачем нужен?» (e.g. «что такое design tokens и зачем нужны primitive vs semantic?»)
- **Application:** «как применить X в travel/housing app?» (e.g. «как использовать contrast для price disclosure?»)
- **Connection:** «как X связан с Y?» (e.g. «как Fitts's Law связан с touch targets на mobile?»)

**Журнал:** один markdown файл `03_practice/journal/active_recall.md` или Notion table. Один файл = одна запись = 3 Q + 4 dates. Заполняешь по мере повторов.

### 1.2 Spaced Repetition — техника интервалов

**Базовая schedule (Leitner system, упрощённый):**

```
День 1:    прочитал → 3 вопроса → ответил вечером
День 3:    утром повтор (без подглядывания)
День 7:    повтор
День 21:   повтор → если 3/3 правильно, archive
           если 2/3 — повтор через 14 дней
           если ≤1/3 — перечитываешь файл
```

**Tools:**
- **Anki** (free, OSS) — flashcards с auto-scheduling. Каталог карточек растёт.
- **Notion table** с date columns — простой DIY вариант.
- **Custom markdown journal** — для текстовых ответов (лучше для conceptual вопросов чем для memorize).

**Что НЕ нужно делать:**
- Re-read целый файл при повторе. Только 3 вопроса.
- Учить fact-by-fact. Это конспектирование, не active recall.

### 1.3 Deliverable-driven обучение

**Проблема:** 100 страниц теории без applied artifact = всё забыто.

**Правило:** **каждая неделя = 1 ship-able deliverable.**

| Неделя | Deliverable из LEARNING_PATH |
|--------|------------------------------|
| 1-2 | Figma file: 3 экрана before/after редизайна |
| 3-4 | Figma file: 3 landing page варианта (одна идея, разная типографика+цвет) |
| 5-6 | Mini-DS в Figma + landing+3 dashboard screens на ней |
| 7-8 | Полноценный flow 5-7 экранов + a11y checklist + Figma Make версия |
| 9-10 | Capstone: Figma + code prototype + 1500-word case study |

**Ключ:** показываешь deliverable **внешнему ментору** (ADPList) каждые 2 недели. Без feedback loop — самообман.

### 1.4 Feynman Technique — для сложных концепций

Когда не понимаешь концепцию (e.g. design tokens primitive vs semantic):

1. **Объясни на бумаге** так, как объяснил бы 12-летнему
2. Где запинаешься — там пробел в понимании
3. Перечитай только тот фрагмент, на котором запнулся
4. Повтори объяснение

**Backend-dev applied:** объясни через programming аналогию (см. раздел 6). Если programming аналогия чувствуется криво — концепция не освоена.

### 1.5 Cornell notes для конспектов

Структура конспекта при чтении roadmap-файла:

```
┌────────────────────────────────────────────────┐
│ Файл: roadmap/05_design_systems/02_tokens.md   │
│ Дата: 2026-05-08                               │
├──────────────────┬─────────────────────────────┤
│ Cue (вопросы)    │ Notes (ключевые идеи)       │
│                  │                             │
│ • Что такое      │ Primitive — raw values:     │
│   primitive vs   │   color.blue.500 = #2563EB  │
│   semantic       │ Semantic — purpose:         │
│   token?         │   color.action.primary →    │
│                  │   color.blue.500            │
│                  │                             │
│ • Зачем 2 слоя?  │ Decoupling: brand-refresh   │
│                  │ меняет только primitive,    │
│                  │ semantic остаются те же     │
│                  │                             │
│ • Backend        │ Аналог: env vars (primitive)│
│   аналог?        │ + config layer (semantic)   │
├──────────────────┴─────────────────────────────┤
│ Summary (1-2 строки):                          │
│ Tokens — 2-layer system: primitive=values,     │
│ semantic=purpose. Decoupling для themability.  │
└────────────────────────────────────────────────┘
```

Время на конспект: **~10 мин** на файл, не больше.

---

## 2. Daily Routine — структура учебного дня

### 2.1 Базовый паттерн 90/60/15

**Total: ~2.5 часа/день × 6 дней = 15 ч/нед** (внутри 10-12 ч бюджета LEARNING_PATH с buffer на overrun)

```
┌──────────────────────────────────────────────────────────────┐
│ MORNING WARM-UP (15 мин) — 30 мин до основной работы         │
│  • Mobbin: 1 категория, 10 паттернов, заметки               │
│  • Active recall: 3 вопроса предыдущего дня                  │
│  • Открыть START_HERE.md → проверить план дня                │
├──────────────────────────────────────────────────────────────┤
│ DEEP WORK BLOCK (90 мин) — основной learning                 │
│  • Чтение текущего roadmap-файла (Cornell notes)             │
│  • НЕ многозадачность. Phone в DND. Сlosed tabs.            │
│  • Pomodoro: 25-5-25-5-25 = 85 мин                          │
│  • После: записать 3 active recall вопроса                  │
├──────────────────────────────────────────────────────────────┤
│ PRACTICE BLOCK (60 мин) — applied work                       │
│  • Figma drill (см. PRACTICE_DRILLS.md)                      │
│  • Или работа над weekly deliverable                         │
│  • Mistake-tolerance высокая — это playground               │
├──────────────────────────────────────────────────────────────┤
│ EVENING REVIEW (15 мин) — fixation                           │
│  • Журнал: что узнал сегодня (1-2 строки)                    │
│  • Active recall: ответить на 3 вопроса утра                 │
│  • Spaced repetition queue: что повторить завтра             │
│  • PROGRESS_TRACKER.md: отметить прогресс                    │
└──────────────────────────────────────────────────────────────┘
```

### 2.2 Альтернативные паттерны

**Если ≤2 ч/день available:**
```
60 мин deep work + 30 мин practice + 10 мин review = 100 мин
```
Skip morning warm-up в выходные. Mobbin перенести на weekend.

**Если 4+ ч/день available (intensive mode):**
```
90 reading + 60 practice + 30 critique + 60 second drill + 15 review = 4ч
```
Risk burnout через 3 недели. Не рекомендуется длительно.

**Recovery (после пропусков):**
```
30 мин review old material + 30 мин current roadmap + 30 мин drill = 90 мин
```
Догнать deliverable, не догнать reading.

### 2.3 Weekly rhythm

```
Понедельник: WEEK_KICKOFF — read LEARNING_PATH § текущая неделя,
             plan deliverable, schedule ADPList session если есть
Вторник:     deep reading day (2-3 roadmap файлы)
Среда:       practice-heavy (Figma drilling)
Четверг:     mid-week check, applied work на deliverable
Пятница:     deliverable polishing, self-critique
Суббота:     ADPList session OR Mobbin deep dive (2 ч)
Воскресенье: reflection day, journal update, plan week N+1
             ИЛИ rest day (1 раз в 2 недели)
```

---

## 3. AI Mentor — Claude Opus 4.7 как critique partner

**Why:** не у всех есть доступ к senior-дизайнеру. AI заменяет ~70% mentor function — heuristic eval, design review, conceptual explanations. Не заменяет: human empathy, industry-specific gossip, network introductions.

### 3.1 Weekly Critique Session (recommended Sat morning)

**Setup:** Claude Pro $20/мес → Claude Opus 4.7 → загрузка screenshots Figma → critique prompt.

**Prompt template для design critique:**

```
Ты senior product designer с 10+ годами опыта в travel/marketplace
(Airbnb-tier). Я делаю travel/housing app.

Context: [1-2 строки про текущую задачу/неделю LEARNING_PATH]

Я загружаю 3 скриншота своего Figma file. Дай critique по:
1. Visual hierarchy (что в фокусе vs шум)
2. Typography (size scale, line-height, contrast)
3. Spacing/alignment (8px grid compliance)
4. Color use (palette coherence, semantic correctness)
5. Affordances (clickability сигналы, focus states)
6. Accessibility (WCAG 4.5:1 contrast, focus order)
7. Travel/housing-specific (trust signals, price disclosure,
   booking flow conventions vs Airbnb/Booking)

Формат:
- Severity 1-4 на каждый issue (Nielsen scale: 0=cosmetic..4=blocker)
- Конкретные fix suggestions, не общие слова
- Не «good job, but…» — ищи real problems
- Если что-то хорошо — назови причину, чтобы я повторял
```

**Время:** 30-40 мин на session. Делать каждую неделю в субботу.

### 3.2 Concept explanation prompt

Когда concept не понятен после чтения roadmap:

```
Я backend-dev 10 лет, сейчас учусь UX/UI. Прочитал
[02_reference/roadmap/05_design_systems/02_design_tokens.md],
не понял разницу между primitive token vs semantic token.

Объясни:
1. Через программистскую аналогию (думай env vars / config /
   constants / types)
2. Конкретный пример из travel/housing app (например,
   button цвета)
3. Что сломается если я откажусь от 2-уровневой структуры

Не давай корпоративный жаргон — простыми словами.
```

### 3.3 Weekly retrospective prompt

В воскресенье вечером:

```
Я закончил [неделя N LEARNING_PATH: тема X].
Цель недели была: [...из LEARNING_PATH]
Я сделал: [список deliverables / прочитанных файлов]
Я застрял на: [что было сложно]

Дай ассессмент:
1. Прохожу ли self-check за эту неделю? (см. LEARNING_PATH § Week N)
2. Что я делаю хуже среднего middle-дизайнера на этой стадии?
3. Что специфично для backend-dev'а — где мой опыт даёт edge?
4. Plan на week N+1: что приоритезировать с учётом моих gaps
```

### 3.4 Что AI mentor НЕ делает

- Не проверяет работу на реальных пользователях (нужен Maze + 5 users)
- Не даёт contemporary industry context (twitter drama, hiring trends — out-of-date)
- Не проводит career networking
- Не даёт honest portfolio review для применения на реальную работу — нужен ADPList human

---

## 4. Recovery protocols — что делать если отстал

### 4.1 Пропустил 1 день

**Действие:** игнорируй. Один день не критичен. Продолжай по расписанию.

### 4.2 Пропустил 2-3 дня

**Действие:** **maintenance mode на 3 дня**:
- Skip new reading
- 30 мин/день на active recall старого материала
- 30 мин/день на practice (drill)
- Вернись к расписанию когда чувствуешь стабильность

### 4.3 Пропустил неделю

**Honest assessment.** Не пытайся «нагнать» — это обман. Варианты:

**A.** Продлить timeline на 1 неделю (10 → 11 недель). Лучший вариант если есть только 1 неделя задержки.

**B.** Сократить scope: вырезать 1 deliverable из той недели, оставить main thing (например, в week 5-6 — DS обязательно, landing проект опционально).

**C.** Если 2+ недели задержки — серьёзно пересматривай целесообразность. Спроси:
- Это burnout? → отдых 1 неделя
- Это motivation? → пересмотр целей (может, дизайн не твоё на full-time)
- Это life event? → продлить на 2-3 недели

### 4.4 Burnout signals (если 2+ присутствуют — STOP)

- Открываешь Figma и закрываешь без работы
- Mobbin листаешь без enjoyment
- Журнал не заполняешь >5 дней подряд
- Sleep hours <6 hrs устойчиво
- Раздражение на дизайн в целом («зачем я это начал»)
- Деpression-like симптомы

**Action:** 1 неделя 100% отдых. Полный disconnect от проекта. Через неделю — short check, что чувствуешь.

### 4.5 Plateau (нет прогресса)

Признак: 2-3 недели не чувствуешь, что улучшаешься. Deliverables выглядят одинаково.

**Действие:**
- Сделай retrospective с AI mentor (см. 3.3)
- Запросить ADPList session с честным запросом «оцени plateau»
- Может быть нужна изменение routine: больше practice, меньше reading. Или наоборот.
- Иногда plateau — норма перед breakthrough. Но не дольше 3 недель.

---

## 5. Backend → Design mental bridge

90% дизайн-концепций имеют programming-аналог. Используй existing models.

### 5.1 Главная таблица аналогий

| Design concept | Backend analog | Где в roadmap |
|----------------|----------------|---------------|
| **Design tokens (primitive)** | Environment variables / constants | 05/02 |
| **Design tokens (semantic)** | Config layer / theme variables | 05/02 |
| **Atomic design (atoms→organisms)** | Composable functions / module hierarchy | 05/01 |
| **Components + variants** | React components + props | 05/03 |
| **Auto Layout** | Flexbox / CSS Grid | 04/03, 07/02 |
| **Figma Variables** | CSS variables / theme tokens | 07/02 |
| **Smart Animate** | CSS transitions с auto-detected diff | 03/03, 07/02 |
| **Variants (Figma)** | Discriminated union types | 05/03 |
| **Slots (Figma)** | React children / composition | 05/03 |
| **Component composition** | Higher-order functions / composition over inheritance | 05/03 |
| **Code Connect** | Type-safe API contract между Figma и code | 07/05 |
| **MCP server** | LSP (Language Server Protocol) для AI | 07/05, 08/03 |
| **Storybook** | Unit tests visualization для UI components | 07/05 |
| **Chromatic** | Visual regression testing (≈ snapshot tests) | 07/05 |
| **Design system governance** | API versioning + SemVer | 05/04, 05/05 |
| **Accessibility (ARIA)** | Semantic HTML + screen-reader API | 06/03 |
| **Focus order** | Tab index management в DOM | 06/03 |
| **WCAG contrast** | Algorithmic threshold (формула luminance ratio) | 06/02 |
| **User flow** | State machine / sequence diagram | 03/02 |
| **Information Architecture** | Database schema design (1NF, 2NF аналог) | 03/01 |
| **Personas** | User-type abstraction (≈ User class в OOP) | 02/03 |
| **JTBD (Job stories)** | Use case / user story | 02/03 |
| **Card sorting** | Clustering algorithm на user-data | 03/01 |
| **Tree testing** | A/B test структуры navigation | 03/01 |
| **Wireframes (lo-fi)** | Pseudocode перед production | 03/03 |
| **Hi-fi designs** | Production code | 03/03 |
| **Edge states** | Error handling + null checks | 03/06 |
| **Empty states** | 404 / no-content responses | 03/06 |
| **Loading states** | Promise pending / skeleton | 03/06 |
| **Onboarding** | Setup wizard / first-run flow | 03/07 |
| **A/B testing** | Feature flags + analytics | 09/02 |
| **Design critique** | Code review для UI | 09/03 |
| **Design handoff** | API contract / OpenAPI spec | 09/05 |
| **Prototyping (Figma → Framer → ProtoPie)** | Spectrum: pseudo → MVP → production | 07/03 |
| **Lottie animation** | JSON config для motion (≈ webgl shader spec) | 07/06 |
| **Rive state machine** | FSM (finite state machine) для UI | 07/06 |
| **Color palette** | Discrete value set (≈ enum) | 04/02 |
| **Typography scale** | Modular ratio (≈ exponential function) | 04/01 |
| **8px grid** | Discrete unit system (≈ pixel-perfect) | 04/03 |
| **Spacing tokens** | Scale variables (≈ Tailwind spacing) | 04/03, 05/02 |

### 5.2 Где backend опыт даёт ОБРАТНЫЙ effect

Не всё переносится. Где надо отучиться:

- **«Если работает — не трогай»** — в дизайне это **anti-pattern**. Дизайн всегда iterative.
- **«DRY (Don't Repeat Yourself)»** — в UI часто **repetition нужна** (consistency). Buttons выглядят одинаково намеренно.
- **«Тестировать на edge cases first»** — в дизайне начинаешь с happy path. Edge cases — week 7-8 (см. 03/06).
- **«Code = single source of truth»** — в design+code partnership Figma и code должны быть **в синхронизации через Code Connect**, не один источник.
- **«Performance >> aesthetics»** — в дизайне **aesthetic = perceived performance**. Хорошо подобранный skeleton screen ощущается быстрее, чем технически быстрый spinner.

### 5.3 Где backend-опыт даёт edge

Используй это как leverage:
- **Logic + state** — sophisticated prototype в Figma Variables проще для тебя
- **Edge cases mindset** — middle-дизайнеры часто забывают empty/error/loading. У тебя это автомат
- **System thinking** — DS architecture, governance, tokens pipeline — твой природный territory
- **Code Connect, MCP, Skills** — design engineering — natural transition
- **Performance budget thinking** — bundle size, rendering perf — у дизайнеров слабая area
- **Documentation discipline** — case study writing у тебя easier чем у visual-only designer

---

## 6. Tools и infrastructure

### 6.1 Минимальный setup (week 1)

- **Figma Free** — пока хватит
- **Notion** или **Obsidian** — для журнала и conspectов
- **Anki** — для spaced repetition (опционально)
- **Claude Pro $20** — AI mentor
- **Cal.com / Calendly** — для ADPList sessions
- **Loom** (free) — для self-walkthrough после каждого deliverable

### 6.2 Расширенный (week 5+)

- **Figma Pro $16/мес** — Variables, Make, Dev Mode
- **Mobbin Pro $14/мес annual** — daily habit
- **Page Flows $9/мес** — для booking flow research
- **iA Writer** или похожее — для case study writing
- **CleanShot X** — screenshots с annotations

### 6.3 Что точно НЕ нужно сейчас

- Любой bootcamp/course
- Tokens Studio Plus (€39/мес — для team, не solo learner)
- Storybook setup до week 5
- ProtoPie / Rive — только если specific need в week 8+

---

## 7. Self-discipline tools

### 7.1 Time tracking

**Простой:** Apple Screen Time → Figma + browser dev hours / week (целевые 10-12).

**Detailed:** Toggl Track free tier — категории Reading / Practice / Critique / Mobbin / Other.

### 7.2 Anti-distraction

- **Phone DND во время Deep Work block** — обязательно
- **Browser extensions:** uBlock Origin, Cold Turkey (для Twitter/Reddit)
- **Single monitor mode** во время чтения — multi-window рассеивает внимание

### 7.3 Accountability

- **Public commitment:** твой профиль на ADPList с заявленной целью к week 10
- **Weekly Sunday check-in пост в Twitter/LinkedIn** — небольшая аудитория следит, не сломаешься
- **Design buddy** — еще один self-learner, weekly 30-мин check-in calls (через ADPList можно найти)

---

## 8. Self-check: пользуешься ли ты системой правильно

После 2 недель проверь:

- [ ] Журнал заполнен 12+ дней из 14
- [ ] Минимум 5 active recall записей с ответами через 1/3/7 дней
- [ ] Минимум 1 ADPList session проведён
- [ ] Минимум 1 weekly critique с Claude
- [ ] Deliverable недели 1-2 готов и показан ментору
- [ ] PROGRESS_TRACKER.md обновлён до текущей даты
- [ ] Drill-практика как минимум 4 дня

Если меньше 5 пунктов — ты пользуешься системой как пассивным reader. Re-read этот файл, выбери 2 техники для focus следующие 2 недели.

---

## 9. Эволюция методологии

Эта методология — стартовая. Через 4 недели сделай свою версию:

- Что работало → удвой
- Что не работало → убери
- Что не пробовал → попробуй

**Не догма.** Adapt to fit. Главное — keep deliverables shipping и keep retention check'и.

---

## Cross-references

- [`README.md`](README.md) — карта study system
- [`START_HERE.md`](START_HERE.md) — daily entry point
- [`CONCEPTS_MAP.md`](CONCEPTS_MAP.md) — DAG ключевых концепций
- [`READING_ORDER.md`](READING_ORDER.md) — порядок чтения 56 файлов roadmap
- [`PROGRESS_TRACKER.md`](PROGRESS_TRACKER.md) — weekly checkboxes
- [`PRACTICE_DRILLS.md`](PRACTICE_DRILLS.md) — упражнения
- [`../LEARNING_PATH.md`](../LEARNING_PATH.md) — master 10-week plan
- [`../../.claude/rules/04-user-profile.md`](../../.claude/rules/04-user-profile.md) — backend-dev profile (содержит таблицу аналогий)

## Changelog

- **2026-05-01** — создан как часть study system. Active recall + spaced repetition + deliverable-driven + AI mentor + daily 90/60/15 routine + recovery protocols + backend↔design bridge с 40+ аналогий.
