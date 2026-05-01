# 02 — User Interviews: подготовка, структура, анализ

## TL;DR

User interview — основной qual-метод для понимания мотивов, mental models, контекста. Структура: warm-up (5 мин) → core (30–45 мин) → wrap (5 мин). Вопросы — open-ended, прошедшее поведение > гипотетическое будущее, laddering для глубины, 5 Whys для root cause. Анти-паттерны: leading, double-barrel, hypothetical, advocacy. Запись > заметки. Анализ через affinity mapping или coding (open → axial → selective). 5 интервью находят 80% themes, 8 — для уверенности. 1:1 > group в 95% случаев. Для бэкенд-дева главное upskill: научиться **слушать без суджудинга и решений**.

---

## 1. Зачем интервью

Что отвечает:
- **Почему** юзер делает X, а не Y
- **Контекст** использования (где, когда, с кем, на каком device)
- **Mental models** (как юзер думает что система работает)
- **Mотивации** и goals (что он реально пытается достичь)
- **Барьеры** и frustrations
- **Workarounds** (часто скрывают product opportunities)
- **Vocabulary** юзера (язык, который надо использовать в UI)

Что **не** отвечает:
- Сколько юзеров делают X (нужен survey/analytics)
- Будет ли юзер использовать новый feature (нужен concept test или prototype)
- Какой A vs B лучше работает (нужен usability test или A/B)
- Что юзер сделает в гипотетическом будущем (юзеры предсказывают плохо)

---

## 2. Recruitment (часто 50% работы)

### 2.1 Define screener criteria

До recruitment напиши:
- **Must-have:** обязательные критерии (использует продукт N раз/мес, role = X)
- **Nice-to-have:** mix segments (junior+senior, diff company size)
- **Disqualifiers:** работает в design/UX (биас), employee competitors, повторно за <6 мес

Пример screener:
```
1. Какая ваша роль? [Backend Engineer / Frontend / Designer / PM / Other]
   QUALIFY: Backend Engineer
2. Сколько лет опыта? [<2 / 2–5 / 5–10 / 10+]
   QUALIFY: 5+
3. Используете ли AI coding tools (Cursor, Copilot, Claude Code)? [Yes / No]
   QUALIFY: Yes
4. Как часто? [Daily / Weekly / Monthly / Less]
   QUALIFY: Daily / Weekly
5. (Open) Опишите типичный use case ваш с AI tool
   REVIEW: ясный ответ, не generic
6. Available для 45-min Zoom call в [date range]? [Yes / No]
```

### 2.2 Recruitment channels

| Channel | Cost | Speed | Quality |
|---------|------|-------|---------|
| User Interviews / Respondent.io panel | $50–150/recruit | Fast (1–3 days) | High, screened |
| Internal customer DB email | $0 | Slow (1–2 weeks) | Mixed (only happy customers) |
| Social media (Twitter, LinkedIn, Reddit) | $0–25 incentive | Slow | Variable |
| Discord / Slack communities | $0 | Slow | High if relevant community |
| Customer support escalations | $0 | Medium | Negative bias |
| Sales team referrals | $0 | Slow | Positive bias (likely customers) |
| Cold outreach (LinkedIn) | $0–50 incentive | Slow | Specific roles только |
| Friends-of-friends | $0–25 | Fast | Acceptable bias risk if outside team |

**Anti-pattern:** интервьюировать друзей из своей компании / команды → fatal bias.

### 2.3 Incentives

Рыночные ставки (2026):
- Consumer (B2C): $25–75 за 30–45 мин
- Specialized professional (доктор, юрист): $150–500
- Tech professional (developer, designer): $75–150
- Executive / C-level: $200–500
- Internal employees: $0 (запрещено компанией) или time-off

Платить **всем**, включая internal customers. Без incentive = bias к тем, у кого «есть время».

### 2.4 Сколько интервью

| Цель | Sample |
|------|--------|
| Discovery, exploratory | 5–8 на segment |
| Validation hypothesis | 5–8 |
| Multiple personas | 5–8 на persona |
| Card sort qualitative review | 5–10 |
| Continuous discovery | 1+/неделю ongoing |

Saturation point обычно на 5–7 интервью (новые themes перестают появляться). 8 — buffer.

---

## 3. Подготовка

### 3.1 Define research question

Одно главное research question + 3–5 sub-questions.

Пример:
- Main: «Как backend developers выбирают AI coding tool?»
- Sub: «Какие критерии важны?», «Какие barriers к adoption?», «Когда они отказываются от tool?»

Без этого — интервью растекается.

### 3.2 Discussion guide (не скрипт)

**Discussion guide ≠ скрипт.** Это semi-structured: ключевые темы + примерные вопросы + estimated time.

Пример guide (45 мин):
```
WARM-UP (5 min)
- Расскажите о вашей роли, годы опыта.
- Опишите типичный рабочий день.

CORE: AI tool selection (15 min)
- Какие AI coding tools вы пробовали за последний год?
- Расскажите про последнюю смену tool — что произошло?
  [LADDER if generic: «А что именно было frustrating?»]
- Что важно в выборе tool? [не leading: НЕ «важна ли скорость?»]

CORE: Barriers (15 min)
- Расскажите про последний раз, когда вы хотели использовать AI, но не смогли.
- Что было workaround?
- Что сделало бы это проще?

WRAP (5 min)
- Что мы не обсудили, что важно?
- Кого вы знаете, кому стоит задать те же вопросы?
- Можно вернуться к вам через 2 недели если будут follow-up?

BUFFER (5 min)
```

Правило: больше тем чем времени — приоритизируй на ходу.

### 3.3 Pilot interview

Первое интервью = pilot. После него **обновить guide**:
- Какие вопросы не работают?
- Каких тем не хватало?
- Где juзer уходил в неинтересную сторону?

Не стесняйся обновить guide — research live, не waterfall.

---

## 4. Структура интервью (45 мин)

### 4.1 Warm-up (5 мин)

Цель: **rapport** + контекст.

Что делать:
- Представиться (имя, роль, цель research) — 1 мин
- Объяснить процесс: «нет правильных ответов, нас интересует ваш опыт, у нас 45 мин, можно записать?»
- Получить consent на запись (всегда)
- 1–2 easy-warm questions: «расскажите про вашу роль», «как давно работаете?»

Что **не** делать:
- Презентовать продукт (нет pitch)
- Сразу к hard questions
- Излишне long warm-up (>7 мин = расход времени)

### 4.2 Core (30–35 мин)

Цель: ответить на research questions.

Структура:
1. **Open broad question** — «Расскажите про последний раз когда X»
2. **Probing follow-ups** — «Что произошло потом?», «А что вы чувствовали?»
3. **Specific examples** — «Дайте конкретный пример»
4. **Laddering до root** — «Почему это было важно?» × 3–5
5. **Transition в next topic** — «Меняем тему, расскажите про Y»

3–5 топиков по 7–10 мин.

### 4.3 Wrap (5 мин)

- «Что мы не обсудили, что важно?» — часто gold
- «Кого ещё стоит спросить?» — snowball recruitment
- «Можно вернуться к вам через N недель?»
- Thanks + send incentive

---

## 5. Типы вопросов и техники

### 5.1 Open-ended questions

```
GOOD: «Расскажите про последний раз когда вы выбирали coding AI tool»
BAD:  «Вам нравится Cursor?»

GOOD: «Что произошло потом?»
BAD:  «Это было плохо?»

GOOD: «Опишите день из последней недели»
BAD:  «Используете ли вы tool каждый день?»
```

### 5.2 Past behavior > hypothetical future

```
GOOD: «Расскажите про последний раз когда вы устанавливали новый tool»
BAD:  «Установили бы вы наш tool, если он стоит $20/мес?»
```

Юзеры **плохо предсказывают** будущее поведение. Прошлое поведение — best predictor.

### 5.3 Laddering

Технику от market research: углубляться через «почему» / «расскажите больше».

```
Q: Что важно в AI tool?
A: Скорость.
Q: Что вы имеете в виду под скоростью?
A: Чтобы ответ был быстрый.
Q: Почему это важно для вас?
A: Я в flow, не хочу прерываться.
Q: Расскажите про последний раз когда tool сломал ваш flow.
A: [конкретная история — gold]
```

### 5.4 5 Whys

Toyota technique для root cause.

```
Q1: Почему вы отказались от Cursor?
A1: Слишком дорого.
Q2: Что значит «слишком дорого»? По сравнению с чем?
A2: $20/мес vs Copilot $10.
Q3: Почему важна разница в $10?
A3: Я плачу сам, не компания.
Q4: Почему компания не оплачивает?
A4: Не одобрили tool.
Q5: Что нужно для одобрения?
A5: SOC2 compliance docs.
```

Real opportunity не в «дорого» — в **enterprise sales/compliance**.

### 5.5 Critical Incident Technique

Просишь юзера вспомнить **specific critical moment** (success / failure).

«Расскажите про последний раз, когда вы захотели бросить tool. Что произошло шаг за шагом?»

Конкретные истории > generalizations.

### 5.6 Projective techniques (advanced)

- **«Если бы tool был человеком, кем бы был?»** — раскрывает emotional perception
- **«Закончите фразу: best AI tool это _____»** — surfaces values
- **Card sort собственных features** — что важнее, в порядке

Применять осторожно — не работают со всеми.

---

## 6. Анти-паттерны вопросов

### 6.1 Leading questions

```
BAD: «Вам нравится новый AI feature?»
        ↑ implicit positive
GOOD: «Что вы думаете про новый feature?»
        ↑ neutral

BAD: «Cursor же лучше Copilot?»
GOOD: «Сравните Cursor и Copilot из вашего опыта»
```

### 6.2 Hypothetical questions

```
BAD: «Использовали бы вы tool, если бы был X?»
GOOD: «Расскажите про последний раз, когда вам нужен был X»
```

### 6.3 Double-barrel

```
BAD: «Нравится ли вам speed и accuracy tool?»
       ↑ два вопроса одним = непонятно что отвечает
GOOD: «Что вы думаете про speed?»  «А что про accuracy?»
```

### 6.4 Loaded questions

```
BAD: «Раздражает ли вас лагающий interface?»
       ↑ предполагает что лаги есть
GOOD: «Опишите performance interface»
```

### 6.5 Advocacy / pitch

```
BAD: «Мы добавили X feature — он реально удобный, попробуйте»
GOOD: «Расскажите как вы делаете X сейчас»
```

Если хочется advocate — это уже не research, а sales.

### 6.6 Closed questions (yes/no)

```
BAD: «Используете ли вы dark mode?»
GOOD: «Расскажите про вашу настройку IDE»
```

Yes/no останавливают conversation. Open keeps flow.

### 6.7 Multiple choice questions

В interview не должно быть «выбери из A/B/C» — это survey. Open.

---

## 7. Active listening: техники

### 7.1 Silence

Самая мощная техника. После ответа подожди 3–5 секунд — юзер часто продолжит и скажет важное.

**Backend-rebuild:** инженерская привычка «заполнить silence» = killer для interviews. Молчать — навык.

### 7.2 Mirror / paraphrase

```
A: Я никогда не использую AI для design tasks.
Q: Никогда?  [mirror — приглашает elaboration]

или

Q: Если я правильно понял — design tasks вы не делегируете AI?
   [paraphrase — checks understanding]
```

### 7.3 Note-taking без отвлечения

Если делаешь заметки — не пиши предложениями. Keywords + timestamps.

```
12:34 - cursor → claude code (cost)
12:36 - team uses copilot (mandate)
12:38 - bias confirm: prefers UI over CLI?
```

Лучше: **второй человек делает заметки**, ты ведёшь.

### 7.4 Don't solve

Backend-instinct: услышал проблему → predлагаешь fix. **Подавить.**

В интервью — **только слушать и углублять**. Решения после, в анализе.

```
A: Я не могу настроить custom prompts.
WRONG: «А вы пробовали через config файл?»
RIGHT: «Расскажите про последний раз когда вы пытались»
```

---

## 8. Заметки vs запись

### 8.1 Запись (recommended всегда)

- Видео + аудио + screen share (если product-related)
- Платформы: Zoom (built-in), Lookback, UserTesting, Google Meet
- Получи explicit consent в начале
- Транскрипт автоматически (Otter, Fireflies, Zoom AI Companion 2026, Claude transcripts)

### 8.2 Заметки

Плюс к записи (никогда вместо):
- Real-time observation (не вспомнишь потом)
- Timestamps interesting moments (легче review)
- Hypotheses на лету
- Quotes для обработки

Format:
```
[12:34] Q: Расскажите про tool selection
[12:35] A: Cursor сначала, потом Copilot, сейчас Claude Code
[12:35] Note: cost-driven? [hypothesis]
[12:38] Quote: "Я не могу платить $40/мес из своего"
[12:39] Note: pricing pain — likely common
```

### 8.3 Tools

- **Notes during:** Notion, Apple Notes, Loom (record + note)
- **Transcript:** Otter.ai ($16.99/мес), Descript, Zoom AI Companion (built-in)
- **Tagging during:** Dovetail recording mode, Reduct

---

## 9. Анализ: от транскриптов к insights

### 9.1 Process

```
Transcripts (5–8 интервью)
    ↓
Open coding — каждое интересное observation = code (sticky note / Dovetail tag)
    ↓
Axial coding — группировка codes в categories
    ↓
Themes — recurring patterns across users
    ↓
Insights — actionable findings + quotes
    ↓
Recommendations — что дизайн делает с этим
```

### 9.2 Affinity mapping (workshop format)

Workshop в FigJam / Miro / Dovetail:
1. Каждое наблюдение → sticky (одна мысль на sticky)
2. 100–300 stickies на 8 интервью обычно
3. Группировка stickies по similarity (silent grouping = команда сначала, без discussion)
4. Naming groups (themes)
5. Меta-grouping (clusters of themes)
6. Insights writing

Время: 2–4 часа на синтез 8 интервью.

### 9.3 Coding (academic format)

Если нужна детальность (PhD-level research, regulatory):
- **Open coding** — каждый relevant сегмент → code (e.g. «cost concern», «team mandate»)
- **Axial coding** — связи между codes
- **Selective coding** — central theme + relations

Tools: Dovetail, Notably, NVivo (academic), Atlas.ti.

### 9.4 AI-assisted synthesis (2026)

Современные tools:
- Dovetail AI — автокодинг + theme suggestions
- Notably — AI patterns
- Claude Projects с uploaded transcripts — chat с research data
- Reduct AI — quote extraction

**Не доверяй AI слепо** — он выявит surface themes, deeper insights требуют человека. AI ускоряет, не заменяет.

---

## 10. Insights → recommendations

Insight ≠ observation.

```
OBSERVATION (что произошло):
«5 из 8 юзеров упомянули, что не могут оплатить Cursor сами»

INSIGHT (что это значит):
«Adoption barrier — отсутствие enterprise/team billing.
Юзеры технически готовы, ждут company approval.»

RECOMMENDATION (что делать):
«1. Добавить team plan с centralized billing.
 2. SOC2 + GDPR docs на public landing.
 3. Procurement-friendly invoicing (NET-30, PO).
 4. Tracking metric: % users requesting team plan.»
```

Без insight + recommendation observations = data dump.

---

## 11. 1:1 vs Group interviews

### 11.1 1:1 (default)

Pro:
- Нет groupthink / dominant voice
- Easier scheduling
- Глубина и personal context
- Quiet voices не теряются

Использовать в: 95% случаев.

### 11.2 Group / focus groups

Pro:
- Дешевле per-person
- Видно interaction между юзерами
- Эффективно для concept reactions

Con:
- **Groupthink** — dominant voice форимрует mnenie
- **Loss of nuance** — survey-like
- Logistics сложнее (4–8 people в одно время)

Использовать в: brand reactions, social product context, voting on concepts. **НЕ** для usability, deep mental models.

### 11.3 Pairs (dyads)

2 юзера вместе — для **partner-decisions** (Mom + Dad, Buyer + User, Manager + Employee).

---

## 12. Internal interviews (stakeholder, expert)

### 12.1 Stakeholder interviews

В начале проекта — interviews с PM, eng, sales, support, legal:
- Что они знают про юзера
- Что они хотят узнать (research question)
- Constraints (technical, legal, brand)
- Success criteria

Format: 30–45 мин, semi-structured. Output → research plan.

### 12.2 Expert interviews

Domain experts (не end-users) — для context.

Examples:
- Doctor для healthcare app
- Lawyer для legal tech
- Senior backend для devtools

Дороже (incentives $200+), очень информативно для domain literacy.

### 12.3 Sales/Support interviews

Часто overlooked, gold mine:
- Sales знает objections
- Support знает recurring frustrations
- Customer success знает retention drivers

15–30 мин ребе вытаскивает много без incentive (internal).

---

## 13. Red flags / частые ошибки

1. **Лидер вместо researcher** — рассказываешь больше чем юзер
2. **Sales pitch вместо questions** — продвигаешь продукт
3. **Solving в moment** — предлагаешь fix вместо exploration
4. **Skip recording** — потерял 80% data
5. **Friends/team как participants** — bias уничтожает данные
6. **Hypothetical questions** — юзеры плохо предсказывают
7. **Survey-style closed questions** — yes/no останавливают
8. **No transcripts** — не сможешь quote в reports
9. **Один interview = data** — нужно 5+ для themes
10. **Skip pilot** — guide не отлажен на реальных юзерах
11. **Confirmation bias в синтезе** — слышишь то, что хотел услышать
12. **No follow-up loop** — sample saturation не достигнута, не дополняешь
13. **Insights без recommendations** — research dump
14. **Не тестируешь ассимптомы** — все говорят «да, удобно», но никто не использует
15. **Игнорируешь silence** — заполняешь pause своим voice

---

## 14. Practical: первое интервью бэкенд-дева

Если ты только начинаешь, делаешь первое user interview за карьеру:

### 14.1 Tactics

1. **Pair с senior** первые 2–3 интервью — он ведёт, ты note-take
2. **Обратные интервью** на тебе как respondent от опытного researcher — почувствуй опыт
3. **Записывай первое self-review** — слушай себя через сутки, отмечай leading/solving
4. **Practice scripts** на себе — прочитай questions вслух, отметь awkward
5. **Time-box первое** на 30 мин (не 60) — meньше pressure

### 14.2 Хорошие первые проекты

- Internal interview teammates про их workflow
- Research existing customers через support team
- Personal project — interview друзей про specific topic (не про твой product)
- Remote unmoderated через Maze/UserTesting (без мoderation skill)

---

## 15. Further reading

### Книги
- **Steve Portigal — *Interviewing Users: How to Uncover Compelling Insights*** (2nd ed, 2023, Rosenfeld, ISBN 978-1959029786) — bible.
- **Erika Hall — *Just Enough Research*** (2nd ed, 2019, A Book Apart, ISBN 978-1937557102) — практическая, краткая.
- **Indi Young — *Practical Empathy*** (2015, Rosenfeld, ISBN 978-1933820484) — listening skill.
- **Teresa Torres — *Continuous Discovery Habits*** (2021, ISBN 978-1736633304) — continuous interview model.
- **Rob Fitzpatrick — *The Mom Test*** (2013, ISBN 978-1492180746) — short, anti-pattern detection.

### Статьи
- [NN/g — *User Interviews: How, When, and Why*](https://www.nngroup.com/articles/user-interviews/) — overview.
- [NN/g — *Open-Ended vs. Closed Questions in User Research*](https://www.nngroup.com/articles/open-ended-questions/).
- [NN/g — *The 5 Whys Technique*](https://www.nngroup.com/articles/5-whys/) — root-cause technique.
- [Smashing Magazine — *Designing Better User Interviews*](https://www.smashingmagazine.com/2020/02/improve-user-interviews/).
- [A List Apart — *The Art of the User Interview*](https://alistapart.com/article/user-interviews/).
- [Maze — *Conducting User Interviews: A Step-by-Step Guide*](https://maze.co/guides/user-interviews/).
- [Steve Portigal blog](https://portigal.com/blog/) — практические разборы.

### Курсы
- [Rosenfeld — Interviewing Users course](https://rosenfeldmedia.com/) — Steve Portigal authored.
- [NN/g — User Interviewing seminar](https://www.nngroup.com/courses/user-interviews/) — paid.
- [User Interviews — Research Hub](https://www.userinterviews.com/ux-research-field-guide) — free guide.

---

## Cross-references

- [`01_methods_overview.md`](01_methods_overview.md) — где interviews в общем landscape
- [`03_personas_jtbd.md`](03_personas_jtbd.md) — что строится из interviews
- [`04_journey_mapping.md`](04_journey_mapping.md) — visual synthesis interviews
- [`05_usability_testing.md`](05_usability_testing.md) — другой format с tasks
- [`../01_foundation/04_user_psychology.md`](../01_foundation/04_user_psychology.md) — biases researcher и юзера
- [`../01_foundation/02_design_thinking_frameworks.md`](../01_foundation/02_design_thinking_frameworks.md) — Empathize фаза
- [`../09_workflow/01_daily_process.md`](../09_workflow/01_daily_process.md) — continuous discovery в daily
- [`../07_tools_stack/04_research_tools.md`](../07_tools_stack/04_research_tools.md) — recording, transcript, repo tools

---

## Changelog

- **2026-04-20** — initial. Recruitment, structure, question types, anti-patterns, listening tactics, analysis (open/axial/selective + affinity), AI-assisted synthesis 2026, бэкенд-dev specifics.
