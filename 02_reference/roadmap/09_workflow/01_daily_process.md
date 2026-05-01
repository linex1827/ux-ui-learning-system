# 01 — Типичный день middle/senior дизайнера: как реально проходит время

## TL;DR

Middle/senior дизайнер ≠ «целый день в Figma». Реальное распределение в продуктовой команде 2026: **40–50% deep work** (design, code, research), **20–25% communication** (Slack, sync, 1:1), **10–15% review/critique**, **10% documentation/admin**, **5–10% learning**. Главный навык не Figma, а **calendar discipline** — без 2–3 часов continuous deep work каждый день не сделаешь craft. Async-first culture (Notion/Linear/Slack threads), weekly PM sync, weekly или biweekly crit, monthly 1:1 с manager. Backend-dev mental model: меньше «sprint-based» pressure, больше «long-running compile» — задача может висеть в твоей голове неделю, прежде чем выкристаллизуется. Tools: Raycast/Alfred для productivity, Roam/Obsidian/Notion для knowledge, Slack hygiene (notification batching, no DM-by-default), Cal.com / Calendly для booking.

---

## 1. Что меняется vs работа backend-dev'а

### 1.1. Что похожее
- Standup / sync / 1:1 — те же ритуалы.
- Slack / async docs.
- Code review = design crit (структурно похоже).
- Career laddering (junior/middle/senior) — tt же шаблоны.

### 1.2. Что отличается

- **Output less measurable.** Backend: «закрыл 5 issues, deploy gone clean». Designer: «улучшил onboarding» — измеряется через retention неделями позже. Это меняет ощущение «я что-то сделал сегодня».
- **Долгие циклы validation.** Идея → mockup → review → user-test → ship → measure: 2–6 недель. Мгновенной обратной связи как от unit-test нет.
- **Subjective output.** Код или работает, или нет. Дизайн «работает», но коллеги могут сказать «слишком minimal» / «слишком dense» — субъективно.
- **Higher Slack/comms load.** Designer = **interface** между PM, eng, leadership, иногда client. PM-овский баланс «think vs talk» ближе к 50/50, чем у backend.
- **Cross-context switching.** За день можно работать над 3 разными features (research, polish, handoff QA) — context-switching higher.
- **Less «closure»** в день. PR can merge in evening. Design — в большинстве дней «in-progress».

См. [`../01_foundation/01_what_is_uxui_designer.md`](../01_foundation/01_what_is_uxui_designer.md) для общего сравнения ролей.

---

## 2. Anatomy дня (типичный middle product designer, 2026)

Это **один из паттернов**, не единственный. Варьируется по стартапам/корпам/freelance.

```
07:00–08:30  Утро: домашка, спорт, без работы
08:30–09:00  Inbox triage (Slack, email — не отвечать пока)
09:00–09:15  Standup (async written или 15-min video)
09:15–11:30  DEEP WORK 1 (calendar-blocked, no Slack)
              ↳ design / code / research synthesis
11:30–12:00  Slack cleanup, quick replies
12:00–13:00  Lunch
13:00–13:30  Slack reply (batched), quick PM ping
13:30–15:00  DEEP WORK 2
15:00–16:00  Meeting block
              ↳ PM sync / critique / interview / 1:1
16:00–17:30  Review work (PR review, dev QA, async crit)
17:30–18:00  Documentation, EOD push, Slack EOD update
18:00        Hard stop
```

40-hour week, ~16h deep work (40%), ~10h comms (25%), ~6h review (15%), ~4h doc/admin (10%), ~4h learning/buffer (10%).

### 2.1. Variance

- **Senior+** часто меньше deep work (8–12h) и больше comms / review / mentoring.
- **DE / IC senior** наоборот — больше deep work (20+ h) если manager защищает время.
- **Freelance** — проектные пики (12h/day на запуске), пустые недели между.
- **Agency** — больше «client-facing» time, меньше предсказуемости.

См. [`../11_career/04_seniority_career_path.md`](../11_career/04_seniority_career_path.md) для distribution по уровням.

---

## 3. Calendar blocking — главный навык

Без защищённого времени дизайн distracted. **2–3 hours continuous deep work** каждый день — минимум для craft.

### 3.1. Принципы

1. **Block deep work как meeting** — calendar event «Deep work» с reminder.
2. **Batch meetings** — все сегодня после 14:00, или Tuesday/Thursday only.
3. **No-meeting days** — Wednesday или Friday, договори с командой.
4. **Slack «do not disturb»** во время deep work (можно показать status).
5. **Lunch — реальный break**, не «ем за компом, отвечаю в Slack».

### 3.2. Шаблон недели (typical IC middle/senior)

```
Mon: deep work morning, PM sync afternoon, async PRs evening
Tue: design crit (1h), 1:1 (30m), deep work блоки
Wed: NO MEETINGS (deep work day)
Thu: User interviews (1–2), QA session с dev, deep work
Fri: Doc Friday — write specs, update Notion, polish portfolio
```

### 3.3. Tools

- **Cal.com / Calendly** — booking link, чтобы PM/eng не спрашивали «у тебя свободно?»
- **Reclaim / Motion** — auto-blocking deep work на основе priorities
- **Google Calendar working hours** — нельзя booking outside
- **Slack status** — «Deep work — back at 11:30»

---

## 4. Async documentation culture

Senior+ команды (Linear, Vercel, Stripe, GitLab, Basecamp) — async-first. Это значит: writing > talking.

### 4.1. Что documented async

- **Decision docs** — почему выбрали X over Y (с trade-offs).
- **Design specs** — handoff к eng (см. [`05_dev_handoff_qa.md`](05_dev_handoff_qa.md)).
- **Research notes** — interviews, usability sessions, surveys.
- **PR descriptions** — что меняется, почему, screenshots.
- **EOD updates** — что сделал, что blocking, что завтра.
- **Project briefs** — context для onboarding нового team-member.

### 4.2. Tools

- **Notion** — heavy hitter в SaaS-командах.
- **Linear docs** — встроены в issues, простые.
- **Confluence** — enterprise (тяжёлый, formal).
- **Loom** — async video walkthrough (5-min screen recording часто заменяет 30-min meeting).
- **Slack canvas / huddle** — для quick notes.

### 4.3. Правило «1 hour writing saves 10 hours meetings»

Хорошо documented decision избавляет команду от пере-обсуждения. Junior часто скипает doc — экономит 30 минут, теряет неделю на повторные дискуссии.

### 4.4. Doc Friday

Многие senior'ы выделяют пятницу полностью на documentation. Накопилось за неделю — перенести в постоянное знание.

---

## 5. Working with PM (Product Manager)

PM — **главный stakeholder** для большинства middle/senior. Качество отношений = качество работы.

### 5.1. Ритуалы

- **Weekly sync** (30–60 min) — review текущих, planning next.
- **Daily Slack thread** для quick questions.
- **Кварttalp planning** — общая roadmap, дизайнер contributes ideas.
- **Pre-launch sync** — кoordinate ship.

### 5.2. Принципы

- **Designer + PM = partnership**, не «PM пишет ticket, designer выполняет». Если PM пишет «нужен dropdown», ты спрашиваешь «зачем, какая user need» — это твоя работа.
- **Push back на «дизайн-by-spec»** — если PM прислал Figma sketch, обсуди user need, не pixel-fix.
- **Provide options** — 2–3 alternatives с trade-offs, не 1 решение.
- **Communicate уверенно** — «my recommendation is X because Y» , не «может быть, X?».

См. [`04_stakeholder_communication.md`](04_stakeholder_communication.md).

---

## 6. Working with eng (engineers)

### 6.1. Раннее involvement (early engagement)

Eng должен быть в design process **до handoff**, не после:
- **Kickoff meeting** — вместе обсуждаем feasibility, alternative approaches.
- **Mid-design check-in** — показать draft, попросить feedback по technical constraints.
- **Pre-handoff review** — нет surprise при handoff.

### 6.2. Handoff

См. подробно в [`05_dev_handoff_qa.md`](05_dev_handoff_qa.md). Базово:
- Figma Dev Mode + annotations.
- Doc с tokens, edge cases, animations.
- Pair-design session (опционально).

### 6.3. QA / design review

- **Dev приносит build** к designer.
- **Designer ревьюит** живую implementation на staging.
- **Comments в PR** или Linear issue — список design fixes до merge.
- **Design QA session** раз в sprint — full pass.

### 6.4. Pairing

Best for:
- Сложные motion / interactions (designer объясняет, dev имплементит pair'ом).
- New components (designer + dev shape API together).
- Bug fixes на UI side.

### 6.5. Anti-pattern: «я нарисовал, теперь твоё»

Throw-over-the-fence handoff. Eng не знает context, делает best guess, дизайн ломается. Designer raise complain. Tension.

Решение: continuous involvement. См. [`05_dev_handoff_qa.md`](05_dev_handoff_qa.md).

---

## 7. Working with leadership

Senior+ начинает работать с director / VP / CEO. Другой язык.

### 7.1. Что они хотят слышать

- **Outcome metrics** — retention, conversion, NPS, churn. Не процесс.
- **Business impact** — «это снизит support tickets на 20%».
- **Trade-offs** — «мы можем сделать A или B; B быстрее, A долгосрочнее».
- **Risk** — что может пойти не так.

### 7.2. Чего НЕ хотят слышать

- Pixel-level details.
- «Мы попробуем».
- Defense-mode без data.
- Process для process'а («Double Diamond...»).

### 7.3. Communication channels

- Skip-level 1:1 раз в quarter (с manager-of-manager).
- Quarterly business review — show outcomes.
- Slack DM избегай (формат не подходит).

### 7.4. Format — short

Leadership reads first 100 words. TL;DR, then details.

См. [`04_stakeholder_communication.md`](04_stakeholder_communication.md).

---

## 8. Design critique (weekly или biweekly)

Это отдельная institution. Подробно в [`03_design_critique.md`](03_design_critique.md).

### 8.1. Daily process

Weekly crit — typically 60 min, 3–5 designers presenting work-in-progress.

Format:
1. Presenter — 5 min context (problem, goal, questions for crit)
2. Crit — 10–15 min observe → interpret → suggest
3. Presenter — 2 min closing notes
4. Next presenter

### 8.2. Async crit

Slack thread / Figma comments часто заменяет live crit для мелких задач. Live для major / контроверсиальных.

---

## 9. Personal OKRs (objectives and key results)

Senior+ часто имеют personal OKRs alongside team OKR.

### 9.1. Шаблон

```
Q2 2026 OKR (personal)

Objective 1: Become design owner для checkout funnel
  KR1: Lead end-to-end redesign, ship by week 8
  KR2: Improve checkout completion rate by 8% (baseline 71%)
  KR3: Document checkout DS as part of broader DS

Objective 2: Mentor 1 junior designer
  KR1: Weekly 1:1 with junior J
  KR2: Co-author 1 case study by Q-end
  KR3: Junior promo packet draft prepared

Objective 3: Personal craft growth
  KR1: Ship 2 personal projects (live URL + writeup)
  KR2: Read «Refactoring UI» + apply 5 lessons in work
  KR3: Speak at 1 internal lunch-and-learn
```

### 9.2. Как vs не работать

- Used: **обзор раз в месяц** с manager. Direction confirmed / adjusted.
- Not used: written раз в quarter, забыты. Это **manager problem**, но также твой — push for review.

См. [`../11_career/04_seniority_career_path.md`](../11_career/04_seniority_career_path.md).

---

## 10. Knowledge work hygiene

### 10.1. Note-taking

- **Roam Research / Obsidian** — bidirectional links, knowledge graph.
- **Notion** — структурировано, командно (но slower).
- **Apple Notes / Bear** — quick capture.
- **Tana** — outliner с structure (для knowledge workers).

Какой workflow:
1. **Quick capture** во время дня (Apple Notes / Slack to self / Raycast snippets).
2. **Process на выходных или Friday afternoon** — promote в Roam/Notion.
3. **Review** — ежемесячно highlight progress, idea pool, gap.

### 10.2. Reading queue

- **Readwise** — capture highlights from Kindle, web, podcasts.
- **Pocket / Instapaper** — read-later.
- **Matter** — newsletter aggregation.

Hygiene: **read 30 min/day**, не дольше. Larger sessions — overwhelm.

### 10.3. Inspiration capture

- **Mobbin** — UI patterns ([mobbin.com](https://mobbin.com)).
- **Page Flows** — onboarding flows.
- **Save-to-Figma** — collect screenshots.
- **Notion gallery** — categorized inspiration.

Discipline: **capture 5 things/week, review monthly**. Без ритма — захламляется bookmark-папками.

---

## 11. Productivity tools

### 11.1. Raycast (Mac) / PowerToys (Win) / Albert (Linux)

Launcher + AI + clipboard + window management. **Самый высокий ROI** инструмент после браузера/Figma.

Use cases:
- Quick math, conversions
- Snippet expansion (frequently typed text)
- Window snapping
- AI commands (right в spotlight)
- Calendar quick view
- Clipboard history

### 11.2. Email + Slack hygiene

- **Inbox zero** — раз в день обработать всё (delete / reply / defer).
- **Slack notifications**: только @mentions + DM, не all channel.
- **DND** во время deep work.
- **Batch reply** — 2–3 windows в день, не constant.
- **No DM by default** — public channel for context, DM только для confidential.

### 11.3. Time tracking (опционально)

- **Toggl / RescueTime / Timing** — для self-reflection, какие задачи реально занимают.
- Не для micromanagement.
- Run for 1–2 weeks every quarter — surface patterns.

---

## 12. Anti-patterns

### 12.1. «Я в Figma 8 часов в день»

Невозможно sustain craft. Если ты 8 hours рисуешь — ты mostly executing решения, принятые до того. Senior — meet и sync чаще, не реже.

### 12.2. Reactive (Slack-driven) day

Открыл Slack → весь день отвечаешь → ничего не сделал deep. Это junior-pattern. Senior закрывает Slack on demand.

### 12.3. Skip standup / 1:1

«У меня нет времени». 30 минут стендапа экономят 3 hours misalignment'а. 1:1 с manager — твой главный rapport.

### 12.4. No EOD update

Команда не знает, где ты. EOD short message в team channel: «Today: X, Y. Tomorrow: Z. Blocking: nothing». 30 секунд — сильно увеличивает trust.

### 12.5. Notion-only / Slack-only / Figma-only

Один инструмент для всего → frustration. Use right tool for right need.

### 12.6. Non-stop interruption mode

Не set «do not disturb», не block calendar → 0 deep work. Burn-out за 3 месяца.

### 12.7. Skip critique

«Мне нечего показать». Show в crit work-in-progress, fugaz Figma. Crit без deliverable — нормально.

### 12.8. Working through lunch

Mac & cheese в 14:00 → cognitive crash в 16:00. Real lunch — productivity.

### 12.9. No personal time-off

Senior+ берут как минимум 4 weeks/year. Без — burn-out.

### 12.10. Email as todo list

Email — не todo. Use Things / Todoist / Linear для actual tasks.

---

## 13. Tools cheat-sheet

| Категория | Recommended (2026) |
|---|---|
| Calendar | Google / Cal.com / Reclaim |
| Tasks | Things 3 / Todoist / Linear |
| Notes | Obsidian / Notion / Tana |
| Reading | Readwise / Matter |
| Launcher | Raycast (Mac) / PowerToys (Win) |
| Async video | Loom / Cleanshot X |
| Slack hygiene | Slack DND + Threads-only notifications |
| Knowledge graph | Obsidian / Roam |
| Inspiration | Mobbin / Page Flows / Save-to-Figma |
| Time tracking (optional) | Toggl / Timing / RescueTime |

---

## 14. Real distribution of time (по опросам — uxtools.co 2024–2025)

Из [UX Tools Survey](https://uxtools.co/survey/2024) (адаптировано):

| Activity | % of week (median) |
|---|---|
| Design (visual, interaction) | 28% |
| Communication (Slack, meetings) | 22% |
| Research (interviews, synthesis) | 11% |
| Critique / review | 9% |
| Documentation | 8% |
| Prototyping / testing | 7% |
| Stakeholder management | 6% |
| Learning / skill development | 4% |
| Admin (PM tasks, recruiting) | 5% |

**Insight:** Figma в чистом виде — ~28%, не 80%. Понимание этого защищает от impostor syndrome («почему я мало рисую?»).

---

## 15. Further reading

- [Linear's Operating manual](https://linear.app/method) — async-first writeup
- [Basecamp Shape Up](https://basecamp.com/shapeup) — alternative process (см. [`02_agile_scrum_for_designers.md`](02_agile_scrum_for_designers.md))
- [Cal Newport «Deep Work»](https://www.calnewport.com/books/deep-work/) — фундаментальная книга про calendar discipline
- [Designing Your Work Life — Bill Burnett, Dave Evans](https://www.designingyour.life/) — work-life design
- [Marty Cagan, SVPG blog](https://www.svpg.com/articles/) — про PM/designer collaboration
- [GitLab handbook](https://handbook.gitlab.com/) — async-first reference
- [UX Tools Survey](https://uxtools.co/survey/) — annual tool/process survey

---

## Cross-references

- [`02_agile_scrum_for_designers.md`](02_agile_scrum_for_designers.md) — sprint-process контекст
- [`03_design_critique.md`](03_design_critique.md) — critique deep dive
- [`04_stakeholder_communication.md`](04_stakeholder_communication.md) — PM/eng/leadership communication
- [`05_dev_handoff_qa.md`](05_dev_handoff_qa.md) — handoff process
- [`../01_foundation/01_what_is_uxui_designer.md`](../01_foundation/01_what_is_uxui_designer.md) — общая роль
- [`../08_ai_era/01_ai_augmented_workflow.md`](../08_ai_era/01_ai_augmented_workflow.md) — как AI меняет распределение времени
- [`../11_career/04_seniority_career_path.md`](../11_career/04_seniority_career_path.md) — distribution по seniority

---

## Changelog

- **2026-04-20** — создан. Структура: anatomy дня, calendar blocking, async-first, working with PM/eng/leadership, personal OKRs, knowledge hygiene, productivity tools, real distribution из uxtools survey, anti-patterns.
