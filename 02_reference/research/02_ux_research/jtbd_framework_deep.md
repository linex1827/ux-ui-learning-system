# JTBD Framework Deep Dive — schools, switch interview, forces of progress (2026-05-03)

> Snapshot май 2026. Дополняет [`personas_jtbd.md`](personas_jtbd.md) (общий обзор персон vs JTBD) и [`user_interviews.md`](user_interviews.md) (общая методология интервью). Здесь — глубокая разводка двух школ JTBD (Christensen vs Klement vs Ulwick), полный протокол **Switch Interview** Боба Моэсты с временным таймлайном, **Forces of Progress** диаграмма с разбором на push/pull/anxiety/habit, JTBD Playbook Джима Калбаха применительно к travel/housing capstone.

## TL;DR

1. **JTBD — не один framework, а три школы.** Christensen / Moesta — "switch" qualitative для понимания «почему люди нанимают продукт». Klement — упростил до **Job Story format** (`When __, I want to __, so I can __`) для backlog грумминга. Ulwick (ODI / Strategyn) — quantitative outcome-driven, statistical job mapping для prioritization. Большинство product-команд используют **гибрид Moesta + Klement**, не Ulwick.
2. **Switch Interview** — единственный JTBD-метод, который реально учит интервьюировать. Структура: **timeline reverse** через 4 стадии (First Thought → Passive Looking → Active Looking → Decision → Consumption), 60–90 минут, focus на **moment of struggle**. Это НЕ usability test, НЕ persona research — это forensic-интервью о прошлом, не о фантазиях о будущем.
3. **Forces of Progress** — диаграмма мотивации к смене. **Push** (что не так с текущим решением) + **Pull** (что зовёт в новое) > **Anxiety** (страхи нового) + **Habit** (инерция текущего). Switch происходит только когда сумма правой части > левой. Travel/housing app — главный момент struggle: «Booking.com выдал 800 результатов, я не могу выбрать» (push) → «друг рассказал про новый сервис с AI-фильтром» (pull) → **anxiety**: «вдруг отзывов мало», **habit**: «но я уже знаю как Booking работает».
4. **Personas vs JTBD** — не противопоставление. JTBD объясняет «почему», personas — «кому». Senior-команды используют **JTBD как primary lens** + lightweight proto-personas для design empathy. Demographic-only personas («женщина 35 лет, 2 ребёнка, доход 60K») мертвы, JTBD-обогащённые («Sarah, у которой Job To Plan Family Trip Without Anxiety») живы.
5. **Travel/housing capstone application:** ~5 Switch Interviews с реальными travelers (друзья, ADPList, Reddit r/travel) → mapping 3 core jobs (book accommodation / plan multi-city / surprise partner) → forces diagram per job → **Job Story List** как input для IA + flows. Время: ~10 hours за неделю 5 LEARNING_PATH.

---

## 1. История и три школы JTBD

### 1.1 Истоки (1989–2003)

JTBD как термин не существовал до 1990-х. **Theodore Levitt** в Harvard Business Review (1969): *«People don't want to buy a quarter-inch drill, they want a quarter-inch hole.»* — это семя идеи.

**Tony Ulwick** (1991) — основал [Strategyn](https://strategyn.com/), создал **Outcome-Driven Innovation (ODI)** — первый формализованный JTBD-подход. Quantitative + statistical, фокус на job statements типа «minimize the time it takes to verify that the cake is cooked through».

**Clayton Christensen** (Harvard, 2003) — популяризовал JTBD через книги *The Innovator's Dilemma* и *Competing Against Luck*. Привнёс **«milkshake moment»**: McDonald's спросили клиентов утром *«зачем покупаете milkshake?»* — оказалось, **commute job** (one-handed, удобно держать в руке, занимает 20 минут до офиса). Это превратило milkshake research.

**Bob Moesta** — соавтор Christensen, разработал **Switch Interview methodology** (2007–2010 с Chris Spiek). Сфокусировался на _«what made people switch»_ — буквальные интервью покупателей matrices/диванов/ipo с расшифровкой timeline.

**Alan Klement** (2013) — упростил JTBD для product-команд через **Job Story format**, написал [«When Coffee and Kale Compete»](https://jtbd.info/) — отказался от персон совсем, сделал JTBD operational.

### 1.2 Три школы — сравнение

| Школа | Основатель | Метод | Output | Когда выбирать |
|-------|-----------|-------|--------|----------------|
| **Outcome-Driven Innovation (ODI)** | Tony Ulwick | Job mapping + quantitative survey 100+ outcomes | Statistical priority matrix outcomes | Mature product, B2B, enterprise. Нужен математический ответ «что важно». |
| **Switch / Forces (Christensen + Moesta)** | Bob Moesta | 60–90 min qualitative interview, timeline reversal | Forces diagram + insights narrative | New product, market entry, понимание causal chain. Самый полезный для дизайнеров. |
| **Job Story format** | Alan Klement | Workshops + lightweight interviews | Job story list для backlog | Established team, нужен common language design ↔ PM ↔ eng. |

**Senior-team паттерн (2026):** Moesta для discovery (когда только идёт на feature/product), Klement для день-в-день backlog грумминга, Ulwick если бюджет на quantitative validation.

### 1.3 Что JTBD НЕ

- **НЕ замена user research**. JTBD дополняет usability testing, ethnography, surveys.
- **НЕ методика тестирования** (как usability). Это discovery framework.
- **НЕ marketing tool**. Хотя marketing JTBD-ит сегодня (Strategyn консультирует CMO).
- **НЕ убийца personas**. Гибрид: JTBD-jobs + lightweight proto-personas.
- **НЕ silver bullet**. Не работает для commodity (зубная паста vs зубная паста — job одинаковый).

---

## 2. Switch Interview: полный протокол Moesta

### 2.1 Цель и философия

**Цель:** понять **причинно-следственную цепочку**, почему конкретный человек сменил Solution A на Solution B. Не «нравится ли вам наш продукт», не «что вы будете делать в будущем», а **forensic reconstruction** прошлого решения.

**Главный принцип:** *«Память хранит не то, что было, а то, что важно».* Если человек помнит детали, эти детали — proxy для значимых моментов struggle.

**Что NOT задаётся:**
- ❌ «Что бы вы изменили в продукте?» (нельзя, leading)
- ❌ «Каким должен быть идеальный сервис бронирования?» (фантазия, не данные)
- ❌ «Как часто вы путешествуете?» (статистика, не motivation)
- ❌ «Хотели бы вы фичу X?» (Henry Ford / faster horses problem)

### 2.2 Структура timeline (5 фаз)

```
                                                    BUY
First Thought → Passive Looking → Active Looking → Decision → Consumption
   (months/yrs ago)              (weeks/days ago)
   ▲                             ▲
   "Где-то здесь                  "Здесь — где живёт
    живут insights"                tactical fitness"
```

| Фаза | Что происходит | Триггеры спросить о |
|------|----------------|---------------------|
| **1. First Thought** | Первая мысль «нынешнее решение не работает». Часто триггер — событие (поломка, унижение, провал). | Recall events, emotions, contexts. «Когда впервые подумали о замене? Что произошло?» |
| **2. Passive Looking** | Без активного поиска, но открыт к информации. Замечает рекламу, слушает разговоры. Может длиться месяцы. | Sources of awareness, mental shortlists, conversations. «Кому рассказали? Что заметили?» |
| **3. Active Looking** | Целенаправленный поиск. Сравнения, отзывы, demos, free trials. | Selection criteria, sources, competitors evaluated, deal-breakers. |
| **4. Decision** | Final commitment moment. Часто обусловлен micro-event («жена сказала: давай уже»). | Trigger of decision, alternatives discarded last minute, anxieties at peak. |
| **5. Consumption** | Использование после покупки. Где expectations met / unmet. | Surprises (good and bad), shortcuts found, regrets. |

### 2.3 Скрипт Switch Interview (60–90 min)

**Подготовка (5 мин до начала):**
- Recording (audio + screen if remote)
- 1 интервьюер + 1 note-taker (не один человек)
- НЕ показывать дизайны / прототипы / brand
- Bring physical props если возможно (карта, телефон) — повышают recall

**Phase 0 — Warm-up (5 мин):**
- «Расскажите о покупке/использовании [продукта]. Когда это было?»
- Установить timeline-anchor: «Это было перед поездкой в Италию или после?»

**Phase 1 — First Thought (15 мин):**
- «Помните момент, когда впервые подумали, что нужно что-то новое?»
- «Что произошло в тот день?»
- «Где вы были? С кем говорили?»
- **Critical:** не давать переходить в active looking — держите их в `first thought`. Если уходят: «Стоп, давайте вернёмся, что было ДО того как вы начали искать?»

**Phase 2 — Passive Looking (15 мин):**
- «Между этим моментом и активным поиском — что-то заметили?»
- «Друзья что-то рассказывали? Реклама зацепила?»
- «Какие альтернативы были на радаре?»

**Phase 3 — Active Looking (20 мин):**
- «Когда начался активный поиск?»
- «Какие критерии у вас были?»
- «Что отбросили? Почему?»
- «Какие моменты сомнений были?»

**Phase 4 — Decision (10 мин):**
- «Что было последней каплей?»
- «В момент покупки — что чувствовали? Anxious? Relieved?»
- «Кто-то ещё участвовал в решении?»

**Phase 5 — Consumption (10 мин):**
- «После покупки — что удивило (good/bad)?»
- «Использовали так, как ожидали?»
- «Если бы пришлось снова — что бы изменили в процессе выбора?»

**Closing (5 мин):**
- «Что-то ещё важное забыли спросить?»
- Note: люди часто bring up gold в last 30 секунд.

### 2.4 Техники интервьюера

- **5 Whys reversed.** Когда участник делает claim («искал на Booking»), спрашивай *«а ДО этого что было?»*. Reversed timeline reveals causes.
- **Concrete > Abstract.** Не «обычно я ищу так», а «расскажите про **последнюю** поездку конкретно».
- **Silence is gold.** После ответа — пауза 5 секунд. Часто follow-up insight приходит сюда.
- **«Помогите понять».** Когда не уверены *«помогите понять, я не очень разбираюсь в путешествиях»* — снимает barrier для elaboration.
- **Не sell, не educate.** Не объясняй продукт, не уговаривай попробовать. Forensic mode только.

### 2.5 Sample size и synthesis

- **5–10 интервью** на job. Бывает 15–20 если scope большой.
- После 5 — pattern repetition (consistent с usability testing N=5 правилом).
- Synthesis: **affinity mapping** insights → cluster по jobs → extract forces diagram.
- Output document: 1 narrative summary per interview + 1 forces diagram per job + Job Story list.

---

## 3. Forces of Progress — диаграмма мотивации

### 3.1 Что такое Forces

Switch from old solution to new — **физическая аналогия**. Customer = объект. **Forces** = векторы. Switch = когда net force > inertia threshold.

```
        SWITCH FORCES DIAGRAM
        
        OLD SOLUTION                    NEW SOLUTION
            │                                │
   ┌────────┴────────┐              ┌────────┴────────┐
   │  HABIT          │              │  PULL           │
   │  (inertia)      │ ←────  ────→ │  (magnetism)    │
   │  «уже знаю      │              │  «обещает       │
   │   как Booking»  │              │   решение»      │
   └─────────────────┘              └─────────────────┘
            │                                │
   ┌────────┴────────┐              ┌────────┴────────┐
   │  ANXIETY        │              │  PUSH           │
   │  (fears)        │ ←────  ────→ │  (problem)      │
   │  «вдруг scam»   │              │  «800 опций,    │
   │  «нет отзывов»  │              │   не могу       │
   │                 │              │   выбрать»      │
   └─────────────────┘              └─────────────────┘
   
   STATUS QUO ←──────  ──────→  PROGRESS
   
   Switch happens when (PUSH + PULL) > (ANXIETY + HABIT)
```

### 3.2 Четыре силы — детально

| Сила | Что | Где живёт в timeline | Дизайн-вывод |
|------|-----|----------------------|--------------|
| **PUSH** | Что не так с current. Pain, frustration, embarrassment, missed deadline. | First Thought, Passive Looking | Marketing copy: «Tired of 800 booking options?». Onboarding hook на pain. |
| **PULL** | Что в новом обещает better. Vision of progress, social proof, demo. | Passive Looking, Active Looking | Hero copy, social proof, instant demo, comparison page. |
| **ANXIETY** | Страхи нового. Switching cost, learning curve, fraud, performance. | Active Looking, Decision | Trust signals (badges, reviews, money-back), free trials, no credit card, transparent pricing. |
| **HABIT** | Инерция current. Familiarity, sunk cost, social network на старом. | Decision | Migration tools, import data, integrations, "easier than you think" copy. |

### 3.3 Forces example: travel/housing app

**Persona-job:** Backend-dev из Алматы (≈ user profile), хочет забронировать accommodation для 7-day trip в Грузию для семьи из 4х (он, жена, 2 детей).

**Currently uses:** Booking.com + Airbnb + Google Maps + WhatsApp с друзьями для рекомендаций.

```
         OLD: Booking + Airbnb + WhatsApp        NEW: hypothetical AI-travel app
         ────────────────────────────────         ──────────────────────────────
HABIT    │ — Сохранены passwords                  PULL    │ — Друг показал AI-search
         │ — Знаю как фильтровать                          │ — Reddit thread «save 5 hours»
         │ — Reviews узнаваемы (genius status)             │ — Free demo не требует payment
         │                                                │
ANXIETY  │ — «А вдруг новый сервис обманет?»     PUSH    │ — 800 options в Booking, decision fatigue
         │ — «Reviews меньше — менее надёжно»             │ — Жена 3 часа фильтровала впустую
         │ — «Apple Pay не поддерживает?»                 │ — Дети заболели в прошлом отеле, нет clear filter «family-friendly verified»
         │                                                │ — Booking AI ассистент даёт generic ответы
```

**Switch happens?** Только если приложение reduces ANXIETY (показывает много verified reviews + money-back guarantee + Apple Pay/Google Pay/Visa) **и** усиливает PUSH (хорошо передаёт «800 options → AI выбирает 5 идеальных за 30 секунд»).

**Дизайн-выводы из Forces:**
- Hero copy: *«Hours of filtering → 5 perfect matches in 30 seconds»* (PUSH amplification)
- Trust badges: ASTA member, money-back, BBB rating (ANXIETY reduction)
- Social proof: «Used by 100K travelers», testimonials from Reddit/r/travel (PULL boost)
- Apple Pay / Google Pay top of payment options (HABIT неутралізация — same friction как Booking)

### 3.4 Anti-forces (что мешает)

Force диаграмма не статична. С временем:
- **HABIT growth** — чем дольше user на старом, тем сильнее inertia
- **ANXIETY decay** — после первого successful use, anxiety падает (важно для retention)
- **PUSH erosion** — competitors могут фиксить пейн (Booking сейчас даёт AI-summary, реально снижает PUSH)
- **PULL fading** — после demo, novelty уходит. Нужен continuous pull (regular new features).

---

## 4. Job Story format (Klement) — operational JTBD

### 4.1 Структура

**Klement Job Story:**

```
When ___ (situation/trigger),
I want to ___ (motivation/desire),
So I can ___ (expected outcome).
```

vs **Persona User Story (Cohn)**:

```
As a ___ (persona),
I want to ___ (feature),
So I can ___ (benefit).
```

**Разница:** User story зафиксирован на персоне (кто). Job Story зафиксирован на context (когда / почему). Persona выпадает — заменяется ситуацией.

### 4.2 Примеры — travel/housing

| ❌ User Story (persona-locked) | ✓ Job Story (situation-driven) |
|--------------------------------|--------------------------------|
| «Как Sarah-mom, я хочу filtered listings, чтобы экономить время.» | «Когда я планирую отпуск с малышами впервые, я хочу видеть только family-verified отели с pool и cribs, чтобы избежать decisional anxiety.» |
| «Как business-traveler, я хочу saved cards.» | «Когда я бронирую в командировке за 2 часа до вылета, я хочу 3-tap booking с saved card, чтобы не потерять время на регистрацию.» |
| «Как honeymoon-couple, я хочу романтичные отели.» | «Когда я планирую первый совместный отпуск с парнером и хочу wow-эффект, я хочу подобрать unique stays с private experiences, чтобы surprise партнёра.» |

### 4.3 Hierarchy: Big Job → Small Jobs → Micro Jobs

Klement рекомендует декомпозицию:

```
BIG JOB (master)
└─ Plan family vacation without anxiety
   ├─ SMALL JOB
   ├─ Choose destination matching kids' age
   ├─ Find family-verified accommodation
   ├─ Book activities that work for all ages
   └─ Manage budget with surprise costs
       ├─ MICRO JOB
       ├─ Compare 3 hotels side-by-side
       ├─ Read child-policy fast (cribs / extra bed / pool)
       └─ Confirm cancellation flexibility
```

**В дизайне:**
- Big Jobs → product strategy / North Star
- Small Jobs → epics / user flows
- Micro Jobs → screen-level interactions / components

### 4.4 Когда использовать Job Stories vs User Stories

| Контекст | Лучше |
|----------|-------|
| Discovery, новый продукт | Job Story |
| Backlog refinement, established product | Job Story |
| Спринт grooming с PM | Job Story |
| Персонализация / segmentation marketing | User Story (с персоной) |
| Accessibility / inclusive design | Both: persona spectrum + jobs |

---

## 5. JTBD Playbook (Kalbach) — applied workflow

### 5.1 Книга и структура

**Jim Kalbach** — Chief Evangelist в Mural, автор *The Jobs To Be Done Playbook* (2020). Книга — practical operationalization JTBD для product teams. Не теория, а workshop templates.

**[The Jobs To Be Done Playbook](https://www.amazon.com/Jobs-Be-Done-Playbook-Organization/dp/1933820683)** ($24, ~200 стр).

**3-фазный процесс (Frame → Discover → SPIN):**

```
FRAME            DISCOVER          SPIN
─────            ────────          ────
Define scope     Interview         Synthesize:
Identify         Map jobs          - S = Strategy 
  candidates                       - P = Prioritize
                                   - I = Innovate
                                   - N = Narrate
```

### 5.2 6 шагов из Playbook (детально)

**Step 1 — Frame the Job.**
- Define «job-doer» (не persona, а role: «person planning family vacation»).
- Articulate **main job** в job story format.
- Map related jobs (before, during, after main job).

**Step 2 — Map the Job.**
- **Job Map** = 8 universal stages:
  ```
  Define → Locate → Prepare → Confirm → Execute → Monitor → Modify → Conclude
  ```
- На каждой стадии — что user делает.
- Example для travel job:
  - Define: Decide vacation type (beach / city / family)
  - Locate: Find destination + accommodation options
  - Prepare: Compare options, read reviews
  - Confirm: Book, pay, get confirmation
  - Execute: Travel, check-in
  - Monitor: Track flights, manage itinerary
  - Modify: Cancel/change as needed
  - Conclude: Check-out, review

**Step 3 — Identify Underserved Outcomes.**
- На каждой стадии — список desired outcomes (от user perspective).
- Quantify importance vs satisfaction (1–10).
- Underserved = high importance × low satisfaction.
- Travel example: «Filter by family-verified» high importance, low satisfaction (Booking даёт generic «family-friendly» tag без verification).

**Step 4 — Find Opportunities.**
- Underserved outcomes = product opportunities.
- Map с current solutions (competitive analysis).
- Identify gaps.

**Step 5 — Create Solutions.**
- Ideate features против gaps.
- Prototype, test.
- Multiple solutions per outcome — pick best.

**Step 6 — Test the Outcome.**
- Quantitative survey: did the new solution improve satisfaction on the underserved outcome?
- Iterate.

### 5.3 Job Map применительно к travel/housing capstone

```
JOB: Plan and execute first multi-city European vacation as a family of 4

DEFINE       LOCATE        PREPARE       CONFIRM       EXECUTE       MONITOR       MODIFY        CONCLUDE
─────────    ──────────    ──────────    ──────────    ──────────    ──────────    ──────────    ──────────
Vacation     Destinations  Compare       Book          Travel        Flights,      Adjust if     Check-out,
type, scope  + lodging     options,      hotels,       to first      hotels,       weather,      review
+ budget     options       reviews,      flights,      city          local         sickness,
                           pricing       payment                     transit       missed
                                                                                   train
```

**Underserved outcomes (research-driven hypotheses for capstone):**
- DEFINE: «Quickly assess if budget realistic for given destinations» (current: nothing — manual estimate via Reddit)
- LOCATE: «Filter accommodation by genuine family-friendliness» (current: generic «family» tag, no verification)
- PREPARE: «Compare total trip cost (lodging + flights + transit) across destinations» (current: separate tabs, manual sum)
- CONFIRM: «Single payment for multi-vendor (4 hotels in 4 cities + train tickets)» (current: 4 separate transactions)
- EXECUTE: «Single timeline view with all bookings + transit» (current: TripIt or manual Google Calendar)
- MODIFY: «Cancel/move bookings without re-doing everything» (current: per-vendor cancellation policies, no aggregator)

**Capstone hypothesis:** product opportunities cluster в DEFINE + PREPARE + EXECUTE.

### 5.4 Tools для JTBD workshops

- **[Mural](https://mural.co/)** — Kalbach's company, native templates. Free tier.
- **[Miro](https://miro.com/)** — equivalent. Several JTBD templates community-built.
- **[FigJam](https://www.figma.com/figjam/)** — если ты уже в Figma. Templates от community.
- **[Athenno](https://athenno.com/)** — research ops platform с JTBD templates ($30+/mo).

---

## 6. JTBD vs Personas — definitive verdict

### 6.1 Когда JTBD выигрывает

- **New product / market entry** — ты не знаешь users yet, JTBD-jobs более stable than guessed personas.
- **Feature prioritization** — outcomes-based ranking лучше «Sarah would like this».
- **Cross-functional alignment** — Job Stories — universal language design / PM / eng.
- **Behavioural data anchored** — JTBD требует interview evidence; personas можно выдумать.
- **Multi-segment products** — один job может быть у persona A и persona B (родитель + business traveler оба «plan trip without anxiety»).

### 6.2 Когда Personas выигрывают

- **Marketing / segmentation** — нужно decision на channels, copy, paid acquisition.
- **Stakeholder buy-in** — VPs/CEOs «понимают» персону быстрее abstract job.
- **Empathy-building** — junior designers легче дизайнить «для Sarah» чем «for an underserved outcome».
- **Inclusive design** — Microsoft Persona Spectrum — abilities-based persona, мощный tool для a11y.

### 6.3 Гибрид (senior practice 2026)

```
┌─────────────────────────────────────────┐
│  PRIMARY LENS: JTBD                     │
│  - Master jobs map                      │
│  - Forces diagram per main job          │
│  - Underserved outcomes ranked          │
│                                         │
│  SECONDARY: Lightweight Proto-Personas  │
│  - 2-3 short personas (1 page each)     │
│  - Behavioural traits (not demographic) │
│  - Mapped to jobs (Persona A → Jobs 1,3)│
└─────────────────────────────────────────┘
```

**Что НЕ делать:**
- ❌ Полные «Cooper-style personas» в 2 страницы с фото, цитатой, hobbies. Время-затраты не окупаются.
- ❌ Demographic-only personas («женщина 35, 2 ребёнка, доход $60K»). Бесполезны без behaviour.
- ❌ Persona без research backing. «Мы думаем, что Sarah…» — неверифицировано.
- ❌ JTBD без интервью. «Мы догадываемся, что job это…» — то же самое, что выдуманная персона.

---

## 7. Application для travel/housing capstone (week 5–10)

### 7.1 Week 5: Discovery (Switch Interviews)

**Recruit 5 participants:**
- 2 friends/family с recent (<3 months) travel booking
- 2 ADPList sessions (mention research project, free 30 min)
- 1 Reddit r/travel poster (offer $20 gift card via Prolific)

**Schedule 60-min slots, run Switch Interview script (Section 2.3 above).**

**Output:**
- 5 transcripts
- 5 narrative summaries (1-page each)

### 7.2 Week 6: Synthesis (Forces + Jobs)

**Affinity mapping:**
- Print interview quotes на cards
- Cluster по common jobs
- Identify 3 main jobs:
  - Job 1: «Plan first multi-city Euro trip with family without anxiety»
  - Job 2: «Book last-minute weekend break for couple»
  - Job 3: «Find unique honeymoon stay that wows partner»

**Per job:**
- Forces diagram (push/pull/anxiety/habit)
- Job Map (8 stages, underserved outcomes)
- 5–7 Job Stories ready для backlog

**Document в Mural / FigJam, link с design files в Figma.**

### 7.3 Week 7–8: Design (Jobs → Flows → Screens)

**Mapping:**
- Job Map stages → User Flow stages
- Underserved outcomes → Feature briefs
- Forces (anxiety reduction) → Trust signals в UI
- Forces (habit неутрализация) → Onboarding affordances

**Example:**
- Underserved outcome: «Compare total trip cost (lodging + flights + transit) across destinations»
- Feature brief: «Multi-destination comparison view, side-by-side, total cost per option»
- Wireframe: 3-column comparison + sticky total at bottom
- Trust signal (anxiety reduction): «Prices include taxes & fees, no surprises»

### 7.4 Week 9–10: Validation (Outcome Test)

**Quantitative survey** на core JTBD outcome satisfaction:
- Recruit 30+ travelers (Prolific, $5/each, 5 min survey)
- Question: «How satisfied are you with current ability to [outcome]?» (1–10)
- Compare с pre-design baseline (если had time для preliminary survey week 5)

**Output для capstone presentation:**
- Pre-design: avg satisfaction 4.2/10
- Post-design (test prototype with same survey): 7.8/10
- **Δ = +3.6 = product-market fit hypothesis validated**

---

## Further reading

### Books (essentials)

- **[Competing Against Luck — Christensen, Hall, Dillon, Duncan (2016)](https://www.amazon.com/Competing-Against-Luck-Innovation-Customer/dp/0062435612)** — _the_ Christensen JTBD bible. Milkshake story + theory.
- **[The Jobs To Be Done Playbook — Jim Kalbach (2020)](https://www.amazon.com/Jobs-Be-Done-Playbook-Organization/dp/1933820683)** — operational, workshop-ready.
- **[When Coffee and Kale Compete — Alan Klement (2016)](https://jtbd.info/)** — free PDF + book. Job Story format introduced.
- **[Demand-Side Sales 101 — Bob Moesta (2020)](https://www.amazon.com/Demand-Side-Sales-101-Customers-Progress/dp/154453007X)** — Switch interview methodology applied.
- **[Jobs to Be Done: Theory to Practice — Tony Ulwick (2016)](https://strategyn.com/jobs-to-be-done/)** — ODI deep dive.

### Articles & resources

- **[Christensen Institute JTBD Theory](https://www.christenseninstitute.org/theory/jobs-to-be-done/)** — official Christensen explainer.
- **[JTBD.info — Alan Klement community](https://jobstobedone.org/)** — live community, free resources, Forces diagram explainer.
- **[Strategyn — Tony Ulwick / ODI](https://strategyn.com/jobs-to-be-done/)** — quantitative ODI methodology.
- **[NN/g: Personas vs JTBD](https://www.nngroup.com/articles/personas-jobs-be-done/)** — neutral comparison.
- **[How to do JTBD interviews — Athenno guide](https://athenno.com/insights/how-to-do-jtbd-interviews-and-define-personal-metrics)** — interview ops detail.
- **[How to run JTBD interview — June.so](https://www.june.so/blog/how-to-run-a-jtbd-interview-like-the-co-creator-of-the-framework)** — Moesta-quoted protocol.
- **[Cantina: Switching and JTBD](https://cantina.co/switching-and-jobs-to-be-done-discovering-why-people-really-hire-products/)** — practical switch case studies.
- **[GoPractice: Christensen, Moesta & Ulwick comparison](https://gopractice.io/product/jobs-to-be-done-the-theory-and-the-frameworks/)** — школы summarized.

### Videos & podcasts

- **[Bob Moesta on Intercom Podcast](https://www.intercom.com/blog/podcasts/podcast-bob-moesta-on-jobs-to-be-done/)** — 1 hour, JTBD applied.
- **[Jim Kalbach Deep Dive — Growth Manifesto](https://www.growthmanifesto.com/podcast/jim-kalbach)** — 60 min interview.
- **[Christensen Institute — What is JTBD Theory](https://www.christenseninstitute.org/video/what-is-jobs-to-be-done-theory/)** — 6 min Christensen himself.

### Tools

- **[Mural JTBD Templates](https://www.mural.co/templates/jobs-to-be-done)** — Kalbach's company, native templates.
- **[Miro JTBD Templates](https://miro.com/templates/jobs-to-be-done/)** — community-built.
- **[Athenno](https://athenno.com/)** — research ops platform с native JTBD support.

---

## Cross-references

- [`personas_jtbd.md`](personas_jtbd.md) — общий обзор персон vs JTBD, типы персон
- [`user_interviews.md`](user_interviews.md) — общая методология интервью (recruitment, IRB, NDA)
- [`baymard_institute_2026.md`](baymard_institute_2026.md) — research methodology benchmark (Think-Aloud vs JTBD)
- [`../11_practice_workflow/production_workflow_deep_dive_2026.md`](../11_practice_workflow/production_workflow_deep_dive_2026.md) — где JTBD стоит в Linear / Stripe production process

---

## Changelog

- 2026-05-03 — создан. WebSearch + WebFetch на Christensen Institute, JTBD.info, Athenno, June.so, GoPractice, Cantina, Strategyn. Снапшот май 2026.
