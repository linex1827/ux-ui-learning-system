# 04 — Research tools: repository, usability, surveys, analytics

## TL;DR

Research-стек состоит из **5 слоёв**: (1) recruitment (User Interviews, Respondent, Prolific), (2) data collection (interview, survey, usability test), (3) repository (Dovetail, Notably, Condens), (4) analytics & session-replay (Hotjar, MS Clarity, FullStory), (5) ops & docs (Notion, Loom). **Dovetail** — лидер repository в 2026 (AI-первое поколение). **Maze** — must для middle (unmoderated usability + tree testing + card sorting). **Microsoft Clarity** — free heatmap+session-replay, делает Hotjar вопросом «зачем платить». **Reduct** — video transcript для interviews. **Tally / Typeform** для опросов. Вне enterprise настройки минимальный senior-стек: Dovetail + Maze + Clarity + Tally + Loom = $80–200/мес. Без research-tools всё ещё можно, но при scale теряешь insights и время.

---

## 1. Карта research-стека

```
RECRUITMENT          DATA COLLECTION              REPOSITORY              ANALYTICS                OPS
                  ┌────────────────────┐
                  │ Moderated         │
User Interviews   │  Lookback         │      Dovetail              GA4 / Mixpanel        Notion
Respondent        │  UserTesting      │      Notably               Amplitude            Confluence
Prolific          │  Zoom recording   │      Condens               PostHog              Loom
                  ├────────────────────┤      EnjoyHQ
                  │ Unmoderated       │
Internal panel    │  Maze             │
Customer.io       │  UserTesting      │      Hotjar                Microsoft Clarity
                  │  Useberry         │      LogRocket             FullStory
                  ├────────────────────┤      Heap
                  │ Surveys / Card    │
                  │  Tally            │
                  │  Typeform         │      OptimalSort           Mixpanel funnels
                  │  Google Forms     │      Treejack
                  │  OptimalSort      │      Chalkmark
                  └────────────────────┘
```

В этом файле — главные инструменты по каждому слою с практикой использования.

---

## 2. Recruitment

### 2.1 User Interviews

[userinterviews.com](https://www.userinterviews.com/). US-centric panel ~5M участников. Targeting: profession, industry, software used.

- $150 за участника (платишь incentive + UI fee).
- Self-recruit (бесплатно за platform fee) или Recruit (полный сервис).
- Качество среднее-выше; типичные participants — «professional research participants».

### 2.2 Respondent.io

[respondent.io](https://www.respondent.io/). Похож на UI, ориентирован на B2B. Высокий incentive $150-300/час. Качество выше для нишевых ролей (CTO, CFO, security).

### 2.3 Prolific

[prolific.co](https://www.prolific.co/). Academic-origin, international panel. Дешевле ($10-20/час incentive). Хорош для surveys на широкую аудиторию, для academic-grade research.

### 2.4 Internal channels

- Customer email lists с opt-in («help us improve»).
- Intercom message в-app.
- Slack community (если есть).
- LinkedIn / Twitter outreach.

Incentive: gift card $50-100, кредит в продукте, charity donation.

**Practical:** для existing customers — internal recruiting (cheap, quality high). Для new market / non-customers — external panel.

---

## 3. Moderated usability testing

### 3.1 Lookback

[lookback.com](https://www.lookback.com/). Live moderated session с recording. Browser plugin или mobile SDK. Цена: $25-99/мес.

Strengths:
- Mobile recording (touch heatmap).
- Live observer mode (PM/eng watching без вмешательства).
- Good clips management.

Weaknesses:
- UI dated.
- Maze догнал по unmoderated.

### 3.2 UserTesting

[usertesting.com](https://www.usertesting.com/). Enterprise giant. Цена: enterprise-only, ~$20-50K/year.

Strengths:
- Огромный panel built-in.
- Полный UX-research suite.
- Insight Hub (repository).

Weaknesses:
- Цена.
- Lock-in.
- Slow innovation в последние годы.

### 3.3 Zoom + Granola/Otter

Бюджетный вариант: Zoom для звонка + транскрипт через Otter.ai / Granola / [reduct.video](https://reduct.video/).

- Zoom Pro $15/мес.
- Reduct $30/мес (транскрипция + edit video by transcript).
- Granola free до 25 calls/мес.

Workflow: моdered call → recording → reduct → highlights → Dovetail.

---

## 4. Unmoderated usability — Maze (must для middle)

### 4.1 Что это

[maze.co](https://maze.co/). Браузер-based unmoderated usability platform. Прислал URL, человек проходит test, ты получаешь recording + heatmap + analytics. Без живого moderator'а.

### 4.2 Тесты

- **Prototype testing** (импорт Figma URL): time-to-task, success rate, click heatmap, drop-off.
- **Live website test**.
- **Card sorting** (open / closed / hybrid).
- **Tree testing** (IA validation).
- **First click test**.
- **Five-second test** (memorability).
- **Surveys** с logic.

### 4.3 Recruitment

Maze panel (own, paid) или собственная аудитория (бесплатно через share link).

### 4.4 Цена

Free до 1 study + 5 responses/мес. Starter $99/мес. Team $399/мес. Enterprise custom.

### 4.5 Практика для middle

- Каждые 2-3 недели — usability test нового feature через Maze.
- Recruiting через email-list клиентов (free).
- Test takes 5-10 min, results через 2-3 дня.
- В insight: Dovetail clip OR прямо в Notion summary.

---

## 5. Specialized tools

### 5.1 OptimalSort + Treejack (Optimal Workshop)

[optimalworkshop.com](https://www.optimalworkshop.com/). Эталон card sorting + tree testing с 2010-х.

- **OptimalSort**: open/closed/hybrid card sort. Cluster analysis automatic.
- **Treejack**: tree testing — пользователь ищет item в IA, ты видишь, где он сворачивает.
- **Chalkmark**: first-click тестирование.
- **Reframer**: notetaking для interview synthesis.

Цена: $191/мес для individual, есть free tier (limited).

Maze также делает card sorting + tree testing — конкурент. OW — старый, точный, академический; Maze — modern UX, единая экосистема. Выбирай по предпочтению.

### 5.2 Useberry

[useberry.com](https://www.useberry.com/). Дешёвая альтернатива Maze. От $99/мес. Меньше features, но достаточно для small team.

### 5.3 Lyssna (бывший UsabilityHub)

[lyssna.com](https://www.lyssna.com/). Five-second test, click test, design surveys. От $89/мес.

---

## 6. Repository — Dovetail (лидер 2026)

### 6.1 Что это

[dovetail.com](https://dovetail.com/). Research repository: храни interview recordings + transcripts + tags + insights в одном месте, ищи по themes, делись с командой.

С 2024 — **AI-first**: автоматическая транскрипция, theme detection, insight generation, search across recordings.

### 6.2 Workflow

1. **Upload recording** (mp4, mp3, video URL).
2. **Auto-transcript** (Whisper-grade).
3. **Tag / highlight** интересные моменты вручную или AI suggest.
4. **Group highlights into themes** (insights).
5. **Insight cards** with quotes, video clips, summary.
6. **Search**: «всё, что говорилось про checkout» — across 50 interviews.
7. **Share**: insight cards в Notion / Slack / Linear.

### 6.3 AI capabilities (2026)

- Auto-summary каждого interview.
- Theme suggestions across recordings.
- Quote suggestions для insight.
- Q&A против всего repository: «Why do users abandon onboarding?» → собирает evidence.
- Sentiment analysis.

### 6.4 Цена

- Starter $39/user/мес.
- Professional $89/user/мес.
- Enterprise custom.

### 6.5 Альтернативы

- **Notably** ([notably.ai](https://www.notably.ai/)) — AI-first competitor, более молодой, агрессивная AI integration. От $25/мес.
- **Condens** ([condens.io](https://condens.io/)) — Berlin-based, focus на academic-style synthesis. От $35/мес.
- **EnjoyHQ** — был популярен, поглощён UserTesting (2021), теперь часть Insight Hub.
- **Reduct** ([reduct.video](https://reduct.video/)) — лучший video transcript editor. $30/мес. Часто комбинируется с Dovetail.

### 6.6 Когда нужен repository

- 5+ исследований в год.
- 2+ дизайнеров/researchers в команде.
- Cross-team sharing insights (PM, eng, leadership reads).
- Longitudinal research (вспоминать что говорили 6 месяцев назад).

Без этого — research insights живут в десятке Figma-файлов / Notion-страниц / личной памяти. Через год не найдёшь.

---

## 7. Analytics + session replay

### 7.1 Microsoft Clarity (free, обязательно)

[clarity.microsoft.com](https://clarity.microsoft.com/). **Бесплатный** session-replay + heatmap + insights. Не Microsoft-locked, работает на любом сайте.

**Что есть:**
- Session recordings (unlimited).
- Click/scroll heatmaps.
- «Rage clicks», «dead clicks», «JS errors» — auto-flagged.
- Funnels.
- Device + geo segmentation.
- Integration с GA4.

**Что нет:**
- Глубокая privacy controls (GDPR-ok, но enterprise — нужен paid alternative).
- Custom events (есть, но ограничено).

**Practical:** ставишь tag во второй день после launch. Free → нет причины не ставить.

### 7.2 Hotjar

[hotjar.com](https://www.hotjar.com/). Был эталон heatmap'ов. После прихода Clarity вопрос: «зачем платить $32-171/мес если есть free аналог?». Ответ: только если уже есть legacy install и команда привыкла.

### 7.3 FullStory

[fullstory.com](https://www.fullstory.com/). Enterprise session-replay. Цена скрыта (~$8K-25K/year). Сильнее Clarity в:
- Точное retention событий.
- Глубокий tagging.
- DX-search через session.
- Conversion funnels.

Используется в product teams 100+ людей.

### 7.4 LogRocket

[logrocket.com](https://logrocket.com/). Session replay + frontend monitoring (errors, performance). Хорош для product+eng команды. От $99/мес.

### 7.5 PostHog

[posthog.com](https://posthog.com/). Open-source product analytics + session replay + feature flags + experiments. Free self-hosted; cloud free tier 1M events. От $0.

Сильно для startup'ов, у которых уже есть eng-resource хостить.

### 7.6 Mixpanel / Amplitude / GA4

Product analytics (не для дизайнера напрямую, но дизайнер обязан smотреть):
- **GA4** (free, но complicated).
- **Mixpanel** ($28-833/мес).
- **Amplitude** (free до 10M events; enterprise pricing).

Дизайнер из этого получает: какой фукнцией пользуются, на каком шаге drop-off, какой A/B-вариант лучше конверсит.

---

## 8. Surveys

### 8.1 Tally

[tally.so](https://tally.so/). Free Notion-style form builder. От $0 (free), Pro $29/мес. Хороший UX, минимальные ограничения.

### 8.2 Typeform

[typeform.com](https://www.typeform.com/). Самый красивый form builder. Conversational flow. От $25/мес.

Минус: дорого, дизайн «typeform-look» приедается, в B2B иногда «не serious».

### 8.3 Google Forms

Free. Уродливо, но работает. Использовать для quick internal surveys, NPS.

### 8.4 SurveyMonkey

Заведомо легасный. Не рекомендуется.

---

## 9. Documentation / ops

### 9.1 Notion

[notion.so](https://www.notion.so/). Research workspace для большинства команд. Создаёшь database «Studies», в каждой записи — link на Dovetail, key insights, dates, status.

### 9.2 Loom

[loom.com](https://www.loom.com/). Async video — research synthesis recap, share с stakeholders. Free Starter, Business $15/user/мес.

Pattern: 5-min Loom после каждого study с 3 key insights → ссылка в #design Slack channel.

### 9.3 Confluence

Enterprise alternative для Notion. Используется в больших компаниях.

---

## 10. AI в research workflow

### 10.1 Что AI реально делает в 2026

- **Транскрипция** — Whisper / Deepgram / встроенный в Dovetail. Качество 95%+.
- **Theme generation** — Claude / Notably AI / Dovetail AI. Полезно как первый pass, требует human review.
- **Quote extraction** — найти лучшие цитаты под тему.
- **Summary** — 1-hour interview → 5-paragraph summary за минуту.
- **Cross-interview Q&A** — Dovetail Magic, Notably AI: «Что users сказали про billing?» → ответ с цитатами.
- **Sentiment analysis** — настроение по interviewзу.
- **Survey open-text analysis** — кластеризация ответов.

### 10.2 Что AI НЕ делает хорошо

- Не понимает sarcasm, emotional nuance.
- Confabulates insights, которых не было.
- Не знает product context — нужно prompt'ить.
- Не делает hard work синтеза (что эти insights означают для продукта).

### 10.3 Пайплайн с Claude

1. Recording → Reduct (транскрипт, edit by text).
2. Транскрипт + product context → Claude Project.
3. Промпт: «Analyze these 10 interviews. Identify top 5 themes related to onboarding friction. Cite quotes.»
4. Output → Notion summary с ссылками на Reduct timestamps.
5. Insights → Dovetail (для long-term repository).

Time: 2 hours synthesis вместо 2-3 дней ручной работы.

---

## 11. Бюджеты

### 11.1 Solo / freelance

```
Tally free / Lyssna $89        ← surveys / quick test
Microsoft Clarity free         ← session replay
Otter.ai $20                   ← transcription
Notion free                    ← docs
Loom free                      ← async video
```

**$0-110/мес.** Без repository. Insights хранишь в Notion-таблице.

### 11.2 Middle (in-house)

```
Maze Starter $99               ← unmoderated usability
Microsoft Clarity free         ← analytics
Reduct $30                     ← interview transcripts
Tally Pro $29                  ← surveys
Loom $15                       ← async sharing
Notion Plus $10                ← docs
```

**$180/мес.** Repository через Notion (manual). Без enterprise tooling.

### 11.3 Senior (product team)

```
Dovetail Pro $89/seat          ← repository
Maze Team $399                 ← usability + card sort + tree
Lookback $99                   ← moderated sessions
User Interviews ($1K-3K/мес)   ← recruitment
Microsoft Clarity free         ← analytics
Mixpanel Growth $28            ← product analytics access
Tally Pro $29
Loom Business $20
Notion Team $10
```

**~$700-2700/мес** (зависит от recruitment volume).

### 11.4 Enterprise

UserTesting + Dovetail Enterprise + dedicated panel ops + Mixpanel Enterprise = **$50K-250K/year**.

---

## 12. Workflow stack по задачам

### Quick usability test (1 day)
Figma prototype → Maze test → 10 participants email-list → Maze report → Notion summary.

### Customer interview cycle (2 weeks)
1. Recruit через User Interviews (3 days).
2. 5 calls в Zoom + Reduct (5 days).
3. Transcripts + tags в Dovetail (2 days).
4. Insights in Notion + Loom recap (1 day).
5. Share insights with PM/eng/leadership.

### Continuous discovery (ongoing)
Microsoft Clarity всегда on → еженедельный обзор session replay → раз в спринт synthesis в Dovetail.

### Survey-based (1 week)
Tally form → distribute через Intercom → 100 responses → AI cluster (Claude/Notably) → Notion report.

### Card sorting (3 days)
OptimalSort or Maze → 30 participants → cluster analysis → IA recommendation.

См. [`../02_ux_research/`](../02_ux_research/) — методология подробно.

---

## 13. Red flags

1. **Нет research repository вообще** — после года работы ничего не найдёшь.
2. **Все insights в голове PM или дизайнера** — bus factor 1.
3. **Платить за UserTesting Enterprise при 5 sessions/year** — overkill.
4. **Hotjar при наличии Clarity** — overpay для legacy.
5. **Recruit из «professional participants pool»** для всех вопросов — bias toward people, кто привычен говорить researcher'у красивые ответы.
6. **Не записывать sessions** — ты помнишь топ-3 цитаты, теряешь nuance.
7. **AI без human verification** — hallucinated insights попадают в roadmap.
8. **Surveys как единственный метод** — отвечают 5% и они bias-self-selected.
9. **Не share insights cross-team** — research isolation, PM делает решения вслепую.
10. **No incentive для participants** — низкое качество, etical concern.
11. **Clarity / FullStory без анонимизации PII** — GDPR violation.
12. **Maze test без правильного recruiting** — random users ≠ target users.
13. **Session replay без funnel context** — смотришь сессии, не знаешь, где в funnel дёргается.

---

## 14. Cheat-sheet

```
RECRUITMENT
- Internal customers   → cheap, fast, biased toward existing
- User Interviews     → US, broad
- Respondent          → B2B niche
- Prolific            → academic, international, cheap

USABILITY
- Moderated 5 users   → 80% issues (Nielsen)
- Unmoderated Maze    → scale, faster turnaround
- 5-second test       → first impressions
- Tree test           → IA validation
- Card sort           → IA discovery

REPOSITORY
- Dovetail — лидер 2026
- Notably — AI-first challenger
- Notion как budget alternative

ANALYTICS
- Microsoft Clarity — free heatmap+SR
- GA4 — traffic, free
- Mixpanel/Amplitude — events
- PostHog — open-source

SURVEYS
- Tally / Typeform / Google Forms

OPS
- Notion / Loom / Confluence
```

---

## 15. Further reading

- [Nielsen Norman Group — Research methods](https://www.nngroup.com/articles/which-ux-research-methods/) — какой метод когда.
- [Erika Hall — «Just Enough Research»](https://abookapart.com/products/just-enough-research) — Mulenweg-grade essential book.
- [Steve Portigal — «Interviewing Users»](https://rosenfeldmedia.com/books/interviewing-users-second-edition/).
- [Dovetail blog](https://dovetail.com/blog/) — отличные guides.
- [Maze guides](https://maze.co/guides/) — practical usability test.
- [Microsoft Clarity blog](https://clarity.microsoft.com/blog) — session-replay тактики.
- [Behavioral Insights Team — Survey design](https://www.bi.team/) — ICAP framework.
- [WebAIM — Including disabled users in research](https://webaim.org/articles/research/) — inclusive recruiting.
- [ResearchOps Community](https://researchops.community/) — operations practices.
- [UX Research Field Guide (User Interviews)](https://www.userinterviews.com/ux-research-field-guide-chapters) — fundamental.

---

## Cross-references

- [`01_stack_by_seniority.md`](01_stack_by_seniority.md) — research-tools по уровням
- [`02_figma_mastery.md`](02_figma_mastery.md) — prototype для Maze test
- [`03_prototyping_tools.md`](03_prototyping_tools.md) — что отдавать в Maze
- [`05_handoff_devmode_storybook.md`](05_handoff_devmode_storybook.md) — analytics setup
- [`../02_ux_research/`](../02_ux_research/) — методология research
- [`../06_accessibility/inclusive_design.md`](../06_accessibility/inclusive_design.md) — inclusive recruiting
- [`../11_practice_workflow/daily_process.md`](../11_practice_workflow/daily_process.md) — research в обычном workflow

---

## Changelog

- **2026-04-20** — создан. 5 слоёв research-стека, Dovetail/Maze/Clarity глубоко, AI в research, бюджеты, workflow по задачам, чек-лист.
