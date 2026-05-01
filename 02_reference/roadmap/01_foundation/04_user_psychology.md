# 04 — Психология пользователя: cognitive load, mental models, biases, эвристики Нильсена

## TL;DR

Дизайнер проектирует **не для логического агента, а для человека с ограниченным cognitive budget, sets of mental models, систематическими biases**. Базовая модель: Sweller's cognitive load theory (intrinsic / extraneous / germane), Kahneman System 1/2, Nielsen 10 heuristics, дюжина biases (anchoring, loss aversion, confirmation, default, framing). Знать обязательно — это база для любой UX-аргументации. Dark patterns используют те же знания манипулятивно — почему этого делать нельзя: legal (EU AI Act, FTC, GDPR), репутационные, и просто этические причины.

---

## 1. Базовая модель пользователя

```
┌─────────────────────────────────────────────────────────────┐
│                       USER BRAIN                             │
│                                                              │
│   ┌────────────────────┐         ┌────────────────────┐     │
│   │  SYSTEM 1          │         │  SYSTEM 2          │     │
│   │  fast, automatic   │ ←retain → │ slow, deliberate │     │
│   │  pattern matching  │         │  effortful         │     │
│   │  emotional         │         │  logical           │     │
│   │  always-on         │         │  expensive         │     │
│   └────────────────────┘         └────────────────────┘     │
│            │                              │                   │
│            ▼                              ▼                   │
│   ┌─────────────────────────────────────────────────┐       │
│   │         WORKING MEMORY (4±1 chunks)             │       │
│   │  bottleneck для всего что сложнее automatic     │       │
│   └─────────────────────────────────────────────────┘       │
│            │                                                  │
│            ▼                                                  │
│   ┌─────────────────────────────────────────────────┐       │
│   │  LONG-TERM MEMORY (mental models, schemas)      │       │
│   │  откуда юзер «знает» как должен работать UI     │       │
│   └─────────────────────────────────────────────────┘       │
│                                                              │
│   COGNITIVE LOAD = всё что требует System 2 + WM             │
│   твоя задача — минимизировать extraneous load               │
└─────────────────────────────────────────────────────────────┘
```

Дизайн = переписывание задачи так чтобы максимум обработался System 1, минимум — System 2. Каждая лишняя decision = расход limited resource.

---

## 2. Cognitive Load Theory (Sweller, 1988)

3 типа когнитивной нагрузки на working memory:

| Тип | Что | Можно убрать? |
|-----|-----|---------------|
| **Intrinsic** | Внутренняя сложность задачи (заполнить tax form) | Нет, можно разбить на чанки |
| **Extraneous** | Сложность от **дизайна**, не задачи (плохая навигация, lazy labels) | **Да — твоя главная цель** |
| **Germane** | Effort на построение mental model / learning | Минимально нужна — иначе нет обучения |

### 2.1 Снижение extraneous load — практический чек-лист

- **Visual hierarchy** — глаз сразу видит primary action
- **Известные паттерны (Jakob)** — не учиться заново
- **Грамотная типографика** — читать без напряжения (line-height, contrast)
- **Прогрессивное disclosure** — advanced скрыто
- **Smart defaults** — 80% юзеров не выбирают
- **Inline help** не модальные tooltip-туры
- **Группировка** связанных действий (Gestalt proximity)
- **Persistent state** — юзер не помнит что выбрал на прошлой странице
- **Чёткие labels** — «Сохранить» vs «OK»
- **Удалить лишнее** — half of UX is removing things

### 2.2 Снижение intrinsic load (когда задача сама сложна)

- **Чанкование** — tax form 60 полей → 6 шагов по 10
- **Chunking visual** — табличные данные группами по 5 строк
- **Autocomplete / suggest** — system берёт recall на себя
- **Templates / examples** — копируем не пишем с нуля
- **Pre-fill** — данные из контекста подставлены

### 2.3 Germane load — сколько нужно для обучения

Целиком убирать не нужно — иначе юзер не строит mental model. Onboarding = invest germane load now → save extraneous later.

---

## 3. Mental Models (Norman, Johnson-Laird)

Mental model — внутренняя модель того, как **юзер думает** что система работает.

3 модели в любом продукте:

```
DESIGN MODEL          ←→          USER MODEL
(как дизайнер думает)             (как юзер думает)
                  ↘↗
              SYSTEM IMAGE
              (то что видит юзер: UI, docs, behavior)
              — единственный мост
```

**Цель дизайнера:** через system image сделать так, чтобы user model совпала с design model.

### 3.1 Когда mental model нарушается

- Юзер кликает «Save» — ожидает sync save, получает «Saved as draft» → frustration
- Юзер думает Trash = временно → реальный delete after 30 days = катастрофа
- Юзер думает «Esc = отмена» → у тебя Esc закрывает всё окно с потерей данных

### 3.2 Где брать mental models

- **User interviews** — задай «как вы думаете это работает?»
- **First-click test** — где user ожидает функцию
- **Card sorting** — как user группирует concepts
- **Site analytics + session replay** — где попадают «не туда»
- **Support tickets** — recurring confusions = mental model gap

### 3.3 Антипаттерн

- Дизайнер строит «логически правильную» иерархию → пользователь не понимает (потому что его mental model другая)
- Пример: backend-style settings (по техническим категориям) vs user-style (по задачам)

---

## 4. Nielsen's 10 Usability Heuristics (1994, актуально 2026)

Каноничный список. Nielsen Norman обновил в 2024, остался тот же 10. **Знать наизусть** — это словарь критики.

### 4.1 Visibility of system status
Система всегда сообщает о текущем состоянии в адекватный срок.

Примеры: progress bar, «typing…» индикатор, breadcrumbs, focus state, кнопка disabled с tooltip почему.

Backend-аналогия: HTTP status codes, structured logging.

### 4.2 Match between system and real world
Используй язык юзера, не системный жаргон. Реальные метафоры (folder, trash).

Примеры: «Cart» vs «Order Container», «Move to Trash» vs «Set deletion flag», даты «Yesterday at 3 PM» vs «2026-04-19T15:00Z».

### 4.3 User control and freedom
Юзер должен иметь «emergency exit». Undo, cancel, back, leave-without-saving.

Примеры: Cmd+Z everywhere, modal Esc, Gmail «Undo Send», cancellation flow без манипуляций.

### 4.4 Consistency and standards
Похожее выглядит и работает похоже. Внутри (consistency) и относительно стандартов (Jakob's Law).

Примеры: один CTA-стиль во всём продукте, hamburger ≡ для menu, ≡ значит то же что в Gmail/Apple/Stripe.

### 4.5 Error prevention
Лучше предотвратить ошибку чем хорошо обработать.

Примеры: confirm перед delete (но не для всех! раздражает), validation inline до submit, автоматический trim spaces в email, smart defaults.

### 4.6 Recognition rather than recall
Показывай options, не заставляй юзера помнить.

Примеры: dropdown вместо free-text, recent files / suggestions, autocomplete, tooltips на иконках без подписи.

Backend-аналогия: enum vs string.

### 4.7 Flexibility and efficiency of use
Новички = guided. Эксперты = shortcuts.

Примеры: keyboard shortcuts (Cmd+K command palette в Linear/Notion), bulk operations, customizable dashboards, API alongside UI.

### 4.8 Aesthetic and minimalist design
Каждый extra element снижает relative visibility важных. Не «декорация», а **только relevant info**.

Примеры: Stripe pricing pages, Apple product pages, Linear changelog. NOT minimalism эстетика — функциональный минимализм.

### 4.9 Help users recognize, diagnose, and recover from errors
Error message = (1) что произошло (2) почему (3) как починить.

**Bad:** «Error 403».
**Good:** «You don't have access to this folder. Ask owner [Name] to share it with you. [Request access]»

См. `../03_ux_design/06_empty_error_loading_states.md`.

### 4.10 Help and documentation
Желательно не нужна. Если нужна — easy to search, task-focused, с конкретными шагами.

Примеры: Linear docs, Stripe docs, Algolia docs — gold standard. NOT FAQ из 200 вопросов.

---

## 5. System 1 / System 2 (Kahneman)

**System 1**: быстрая, автоматическая, всегда работает, эмоциональная, паттерн-based.
**System 2**: медленная, deliberate, требует effort, логическая, ленивая.

### 5.1 Дизайн-следствия

- 95% решений юзер делает System 1 — на эмоциях, паттернах, eвристиках
- System 2 включается только когда System 1 не справляется (новизна, сложность)
- **Цель**: spec design так чтобы критические actions обрабатывались System 1, не System 2
- **Когда нужен System 2**: важные / необратимые actions (delete, payment, sign contract) — намеренно создаёшь friction чтобы юзер думал

### 5.2 System 1 примеры в UI

- Цветовая семантика (красный = warning) — не задумываешься
- Иконки (≡ = menu, 🗑 = delete) — паттерн
- Visual hierarchy → глаз идёт сам
- Fitts-compliant CTA → клик автоматический

### 5.3 System 2 примеры (намеренно)

- Stripe «Are you sure? Type project name to delete» — заставляет System 2
- 2FA на крупный transfer
- Read-and-confirm длинного terms (плохо в UX, но нужно legally)

### 5.4 Dual-process в research

- Юзер на интервью **рационализирует** System 1 решения как если бы они были System 2 — «Я выбрал X потому что Y», но реально System 1 быстро по другому критерию
- Поэтому **поведение** > **мнение**: smile-test (наблюдай), не survey (спрашивай)
- Eye-tracking, click-tracking — данные о System 1
- Think-aloud в usability test — пытается перевести System 1 в System 2 (искажение)

---

## 6. Когнитивные biases (топ-12 для UX)

### 6.1 Anchoring
Первое значение становится anchor для остальных.

UX-применение: pricing — самый дорогой план первым (anchor) → middle выглядит affordable. Stripe Atlas, Apple iPhone.

Анти-паттерн (dark): inflated «original price» рядом с «discount».

### 6.2 Loss Aversion
Loss feels ~2x stronger than equivalent gain.

UX-применение:
- «You'll lose unsaved changes» — strong reaction
- Free trial с auto-charge — «you'll lose features»
- Streaks (Duolingo) — «don't break the streak»

Dark pattern: «leave and lose your discount forever» (manufactured loss).

### 6.3 Confirmation Bias
Юзер ищет инфо, подтверждающую existing belief.

UX-применение:
- Recommendations должны explain reasoning (transparency)
- Search facets — позволяют explore, не только confirm
- A/B test → юзер не explore лучше, защищает свой выбор

В research: дизайнер сам подвержен — leading questions, ignore disconfirming feedback.

### 6.4 Default Bias / Status Quo Bias
Юзер не меняет default.

UX-применение:
- **Самое мощное оружие дизайнера** — default = реальный выбор большинства
- Privacy: default = privacy-protected (GDPR требует)
- Onboarding: smart defaults вместо «выбери всё с нуля»
- Recommended plan, recommended settings

Dark pattern: default = «yes to marketing emails», default = «share with partners».

### 6.5 Framing Effect
Та же информация в разной формулировке = разные решения.

UX-применение:
- «90% successful» vs «10% failure rate» — то же, но первое привлекательнее
- «Save $20» vs «Pay $80 instead of $100»
- «Free for 30 days» vs «$5/мес after trial»

Этично: **выбирай framing честный к юзеру**, не максимально converting.

### 6.6 Availability Heuristic
Легко вспоминаемое = считается частым.

UX-применение:
- Recent items first (recently used file)
- Search history surfaced
- Notifications — recent events salient

В research: дизайнер over-индексирует на свежий feedback (last user test).

### 6.7 Bandwagon Effect / Social Proof
«Все делают X = X правильно».

UX-применение:
- Reviews, ratings, testimonials
- «10,000 users using this» badge
- LinkedIn «5 of your connections at this company»
- Cohort numbers («142 people viewing right now»)

Dark: fake social proof (fake reviews, fake counters).

### 6.8 Endowment Effect / IKEA Effect
Юзер ценит выше то, чем уже владеет / во что вложил усилие.

UX-применение:
- Free trial с заполнением setup → harder to abandon
- Configurator (Tesla, Nike By You)
- Custom dashboards
- Personal data added — barrier to leave

Dark: gamification artificial sunk cost.

### 6.9 Hyperbolic Discounting
Люди предпочитают small reward сейчас vs large reward потом.

UX-применение:
- Instant gratification в UX (immediate feedback)
- Delayed gratification onboarding (плохо: 7-step setup до первого value)
- Time-to-value < 60s — критично для conversion

### 6.10 Sunk Cost Fallacy
Чем больше вложено — тем труднее уйти.

UX-применение (этичное):
- Onboarding с invested setup (но не fake invested)
- Profile completeness
- History data accumulated

Dark: artificially inflate sunk cost для retention.

### 6.11 Decoy Effect
Третий «плохой» вариант делает один из двух выглядеть лучшим.

UX-применение:
- Pricing с 3 plans: cheap, mid (recommended), expensive — middle anchor
- Subscription tiers с явно «бесполезным» средним вариантом

Этичное использование требует, чтобы decoy был **реальным** (хоть кто-то покупал), не fake.

### 6.12 Negativity Bias
Negative experiences запоминаются сильнее positive.

UX-применение:
- One bad onboarding = lost user (даже если product крут)
- Error states требуют extra polish
- Bad first impression = hard to overcome

Связано с Peak-End rule.

---

## 7. Dark Patterns (и почему не делать)

Dark pattern = UI намеренно манипулирует юзером против его интереса.

### 7.1 Каталог (по Brignull)

| Паттерн | Описание | Пример |
|---------|----------|--------|
| Confirmshaming | «No thanks, I hate saving money» | Newsletter popups |
| Roach Motel | Easy to enter, hard to leave | Подписки которые невозможно отменить |
| Forced Continuity | Auto-renew без warning | Trial → charge |
| Bait and Switch | Действие даёт результат отличный от ожидания | iTunes «X» = upgrade |
| Disguised Ads | Реклама как контент | Sponsored search results без ярлыка |
| Hidden Costs | Цена раскрывается на checkout | Hotel resort fees |
| Misdirection | Внимание уведено от важного | Privacy settings скрыты |
| Privacy Zuckering | Юзер делится больше чем хотел | Default-on data sharing |
| Trick Questions | Confusing формулировки | «Don't uncheck this» |
| Sneak into Basket | Доп товары добавлены автоматически | Travel sites |
| Friend Spam | Юзер «подтверждает» рассылку друзьям | LinkedIn invites исторически |
| FOMO patterns | Manufactured urgency | «Only 1 left!» fake |

### 7.2 Почему не делать

**Legal (растёт ежегодно):**
- **EU AI Act 2026** — прямой запрет на manipulative AI design
- **EU Digital Services Act (DSA, 2024)** — запрет dark patterns на крупных платформах
- **FTC (US, 2023+)** — active enforcement, штрафы Amazon, Epic Games (Fortnite — $245M за dark patterns)
- **GDPR** — default = privacy required, dark consent illegal
- **California Privacy Rights Act (CPRA)** — explicit запрет dark patterns
- **UK CMA (2023+)** — guidelines против dark patterns

**Бизнес-причины:**
- Short-term conversion ↑, long-term LTV ↓
- Brand damage (HBR, Reddit, Hacker News тонут на dark pattern stories)
- Employee morale: дизайнеры уходят из компаний с dark pattern практиками
- Hiring: senior дизайнеры не пойдут к компании с известными dark patterns

**Этические:**
- Манипуляция = abuse trust
- Power asymmetry: ты знаешь psychology, юзер нет
- Cumulative damage: юзеры устают от Web где всё манипулирует

### 7.3 Заменители

| Dark | Ethical equivalent |
|------|---------------------|
| Confirmshaming | Plain «No thanks» button |
| Hidden cancel | One-click cancellation (пример: Apple) |
| Roach Motel | Self-service cancellation |
| Hidden costs | Transparent pricing с total upfront |
| Misdirection | Clear primary + secondary actions |
| Privacy Zuckering | Default privacy-protected, opt-in to share |
| Forced Continuity | Email reminder before charge |

### 7.4 Что делать если PM просит

1. Назови словом «dark pattern» в открытую
2. Покажи legal risk (FTC enforcement examples)
3. Покажи long-term metric trade-off (LTV, churn, NPS)
4. Предложи ethical alternative с similar conversion
5. Если давит — escalate к design lead / legal
6. Если всё ещё давят — ищи другую работу

---

## 8. Практическая интеграция (как использовать в день дизайнера)

### 8.1 На этапе research
- Не leading questions (confirmation bias твой и юзера)
- Наблюдай поведение, не верь только словам (System 1 vs 2)
- Ищи mental models через «как вы думаете это работает?»
- 5+ юзеров минимум (один = anecdote, не data)

### 8.2 На этапе wireframing
- Чек-лист Nielsen 10 на каждый экран
- Считай decisions per screen (Hick's)
- Group по mental models юзера, не по системной логике
- Защищай user freedom (cancel/back/undo)

### 8.3 На этапе hi-fi
- Visual hierarchy = снижение extraneous load
- Smart defaults для default bias в твою (правильную) пользу
- System status visibility (loading, success, error)

### 8.4 На этапе critique
- Цитируй Nielsen heuristic при каждой usability issue
- Биас-чек: «не подвержены ли мы confirmation bias на этом feedback?»
- Защищай ethical positioning

### 8.5 На этапе post-launch
- A/B test реально (не только то что хотим подтвердить)
- Анализируй drop-offs через cognitive load lens
- Поддерживай research repository чтобы избегать availability bias

---

## 9. Red flags / частые ошибки

1. **Дизайнить для себя** — твоя mental model ≠ user mental model
2. **«Юзеры ленивы»** — нет, юзеры **с лимитированным cognitive budget** (это твоё дело экономить)
3. **Игнорировать System 1** — рационально дизайнить «правильное», игнорируя что user не задумается
4. **Smart defaults в свою пользу, не пользователя** — это уже dark pattern
5. **«Мы не делаем dark patterns, у нас просто good growth tactics»** — переименование не меняет суть
6. **Приравнивать accessibility и cognitive load** — связаны, но не одно (a11y про perception, cog load про processing)
7. **Применять biases без context** — anchor работает в pricing, не в settings
8. **Игнорировать Nielsen heuristics после первого года** — они актуальны на senior+ тоже
9. **Нет vocabulary в крите** — «как-то странно» вместо «здесь нарушено recognition over recall»
10. **Учить психологию вместо measure** — теория без A/B = теория

---

## 10. Further reading

### Книги (must-read)
- **Daniel Kahneman — *Thinking, Fast and Slow*** (2011, ISBN 978-0374533557) — System 1/2 база.
- **Donald Norman — *The Design of Everyday Things*** (revised 2013, ISBN 978-0465050659) — mental models, affordances.
- **Steve Krug — *Don't Make Me Think, Revisited*** (2014, ISBN 978-0321965516) — usability heuristics в действии.
- **Susan Weinschenk — *100 Things Every Designer Needs to Know About People*** (2nd ed, 2020, ISBN 978-0136746911) — практический справочник.
- **Richard Thaler, Cass Sunstein — *Nudge*** (2021 final ed, ISBN 978-0143137009) — behavioral econ для дизайна.
- **Harry Brignull — *Deceptive Patterns*** (2023, ISBN 978-1916503205) — bible против dark patterns.

### Статьи
- [Nielsen Norman — *10 Usability Heuristics*](https://www.nngroup.com/articles/ten-usability-heuristics/) — оригинал.
- [Nielsen Norman — *Mental Models*](https://www.nngroup.com/articles/mental-models/) — Jakob Nielsen объясняет.
- [Smashing Magazine — *The Psychology Of Design*](https://www.smashingmagazine.com/2010/01/the-psychology-of-design/) — overview.
- [A List Apart — *Designing for Cognitive Differences*](https://alistapart.com/article/designing-for-cognitive-differences/) — neurodiversity angle.
- [deceptive.design (Brignull)](https://www.deceptive.design/) — каталог dark patterns с примерами.
- [FTC — *Bringing Dark Patterns to Light* (2022)](https://www.ftc.gov/reports/bringing-dark-patterns-light) — legal angle.
- [EU AI Act overview (2026)](https://artificialintelligenceact.eu/) — regulation context.

### Курсы
- [Coursera — *Introduction to Psychology* (Yale, Paul Bloom)](https://www.coursera.org/learn/introduction-psychology) — fundamentals.
- [Interaction Design Foundation — *Cognitive Psychology*](https://www.interaction-design.org/literature/topics/cognitive-psychology) — UX-направленный.
- [NN/g — *Interaction Design Specialty*](https://www.nngroup.com/courses/) — paid но industry-standard.

---

## Cross-references

- [`03_laws_of_ux.md`](03_laws_of_ux.md) — конкретные законы (Hick, Miller, Doherty), которые применяют эти принципы
- [`05_visual_perception_gestalt.md`](05_visual_perception_gestalt.md) — perceptual layer перед cognitive
- [`02_design_thinking_frameworks.md`](02_design_thinking_frameworks.md) — где в процессе использовать research для mental models
- [`../02_ux_research/02_user_interviews.md`](../02_ux_research/02_user_interviews.md) — как извлекать mental models через интервью
- [`../03_ux_design/06_empty_error_loading_states.md`](../03_ux_design/06_empty_error_loading_states.md) — error recovery (heuristic 9)
- [`../03_ux_design/07_onboarding_user_success.md`](../03_ux_design/07_onboarding_user_success.md) — Peak-End + germane load для onboarding
- [`../09_workflow/03_design_critique.md`](../09_workflow/03_design_critique.md) — vocabulary для крита

---

## Changelog

- **2026-04-20** — initial. Cognitive load model, Nielsen 10, System 1/2, 12 biases, dark patterns с legal context (EU AI Act, DSA, FTC).
