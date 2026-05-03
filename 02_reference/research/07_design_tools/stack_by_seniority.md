# 01 — Стек по уровням: Junior / Middle / Senior / Lead

## TL;DR

Figma — центр стека на всех уровнях. «Только Figma» живёт до middle в продуктовой команде и неограниченно на фрилансе. С ростом уровня добавляются слои: prototyping → design system → handoff → docs → research → motion → governance. На апрель 2026 **AI-инструменты** (Claude Design, Figma Make, Stitch) встраиваются как отдельный слой со своими нишами.

---

## 1. 7 слоёв инструментов дизайнера

```
L7  Analytics + Feedback        (PostHog, Mixpanel, Hotjar)        ← Lead
L6  Research Repository         (Dovetail, Notably)                 ← Senior
L5  QA + Visual Regression      (Chromatic, Percy, Storybook)       ← Senior
L4  Handoff + Dev Collab        (Dev Mode, Code Connect, MCP)       ← Senior
L3  DS Documentation            (zeroheight, Supernova, Knapsack)   ← Senior/Lead
L2  Tokens + Theming            (Tokens Studio, Style Dictionary)   ← Senior
L1  Prototyping                 (Framer, ProtoPie, Figma Make)      ← Middle
L0  Design canvas               (Figma, FigJam)                     ← все
L-1 Reference + inspiration     (Mobbin, Dribbble, Collect UI)      ← все
```

Правило: с каждым seniority-level поднимается один-два слоя. **Не стек делает сениором** — сениор тянет за собой стек по необходимости.

---

## 2. Матрица «инструмент × уровень»

Легенда: ✓ обязательно, ~ желательно, — избыточно для уровня

| Инструмент | Junior | Middle | Senior | Lead |
|-----------|--------|--------|--------|------|
| **Canvas** |
| Figma Free/Pro | ✓ | ✓ | ✓ | ✓ |
| FigJam | ~ | ✓ | ✓ | ✓ |
| Miro (альтернатива FigJam) | — | ~ | ~ | ~ |
| Whimsical (sketching) | ~ | ~ | — | — |
| **AI design tools** |
| ChatGPT / Claude (подписка) | ✓ | ✓ | ✓ | ✓ |
| Figma Make | — | ✓ | ✓ | ✓ |
| Google Stitch (free) | ~ | ✓ | ✓ | ✓ |
| Claude Design (research preview) | — | ~ | ✓ | ✓ |
| v0 by Vercel | — | ~ | ~ | ~ |
| **Prototyping** |
| Figma Prototype (встроенный) | ✓ | ✓ | ✓ | ✓ |
| Framer | — | ~ (marketing) | ✓ | ✓ |
| ProtoPie | — | — | ~ (сложная interaction) | ~ |
| Origami Studio | — | — | — | ~ |
| **Design System** |
| Figma Variables | ~ | ✓ | ✓ | ✓ |
| Figma Components + variants | ✓ | ✓ | ✓ | ✓ |
| Tokens Studio | — | — | ✓ | ✓ |
| Style Dictionary (CI) | — | — | ~ | ✓ |
| Supernova / Knapsack | — | — | ~ | ✓ |
| zeroheight | — | — | ✓ | ✓ |
| **Handoff + Dev** |
| Figma Dev Mode | — | ~ | ✓ | ✓ |
| Code Connect | — | — | ✓ | ✓ |
| Figma MCP server | — | — | ✓ | ✓ |
| Storybook | — | ~ | ✓ | ✓ |
| Chromatic (visual regression) | — | — | ~ | ✓ |
| **Research** |
| Google Forms / Tally (DIY) | ~ | ✓ | ✓ | ✓ |
| Maze (unmoderated usability) | — | ✓ | ✓ | ✓ |
| UserTesting / Lookback (moderated) | — | — | ~ | ✓ |
| Dovetail / Notably (repo) | — | — | ✓ | ✓ |
| Respondent.io / User Interviews (panel) | — | — | ✓ | ✓ |
| **Analytics + Session replay** |
| GA4 / Mixpanel / Amplitude | — | ~ | ✓ | ✓ |
| Hotjar / LogRocket / FullStory | — | ~ | ✓ | ✓ |
| PostHog (self-host) | — | — | ~ | ✓ |
| **Motion** |
| Figma Smart Animate | ✓ | ✓ | ✓ | ✓ |
| Lottie / LottieFiles | — | ~ | ~ | ✓ |
| Rive | — | — | ~ (interactive) | ✓ |
| Jitter (marketing motion) | — | ~ | ~ | ~ |
| **Reference** |
| Mobbin ($25/мес) | ~ | ✓ | ✓ | ✓ |
| Dribbble / Collect UI / Page Flows | ✓ | ✓ | ✓ | ✓ |
| **Accessibility** |
| Stark (Figma plugin) | ~ | ✓ | ✓ | ✓ |
| axe DevTools | — | ~ | ✓ | ✓ |
| Polypane (browser) | — | — | ~ | ~ |
| **Documentation + knowledge** |
| Notion / Confluence | ~ | ✓ | ✓ | ✓ |
| Loom (async video) | ~ | ✓ | ✓ | ✓ |
| **Brand / assets** |
| Adobe Illustrator | — | ~ | ~ | ~ |
| Affinity Designer (budget) | — | ~ | ~ | ~ |
| Midjourney / Recraft (image gen) | — | ~ | ~ | ~ |
| **Version control / file mgmt** |
| Figma Branching | — | ~ | ✓ | ✓ |
| GitHub (для tokens / DS repo) | — | — | ✓ | ✓ |

---

## 3. Junior стек (0–1.5 года)

**Фокус:** один проект, one-screen-at-a-time, сильное ревью от senior.

```
Figma Free / Pro           ← canvas
+ топ-15 плагинов          (Content Reel, Unsplash, Iconify, Stark, Rename It, Autoflow)
+ Mobbin / Dribbble         ← reference
+ ChatGPT Free / Claude Free ← текст, idea help
+ Notion / Figma Comments   ← communication
```

**Бюджет:** $0–45/мес
- Figma Pro $16 или Starter Free
- Claude Pro $20 (опционально)
- Mobbin $25 (опционально, хватит Dribbble)

**Что НЕ нужно junior'у:**
- Tokens Studio — ты не строишь DS, ты используешь
- Dev Mode — тебе сдают handoff, не ты
- Storybook — это дев-тулза
- Dovetail — ты не ведёшь research repo

**Red flag:** junior закупает Framer / ProtoPie / Tokens Studio «чтобы выглядеть профессионально» — выглядит наоборот, раскидано внимание.

---

## 4. Middle стек (1.5–4 года)

**Фокус:** владеет целой feature end-to-end, общается со stakeholders, умеет использовать existing DS.

```
Junior-стек +
FigJam                      ← user flows, CJM, workshops
Figma Make ($16 Pro)         ← prompt-to-prototype для ideation
Framer (опционально)         ← marketing pages, sites (freelance)
Maze Starter                ← unmoderated usability tests
Loom                        ← async design walkthroughs
Stark (Figma plugin)         ← a11y-checks
Claude Pro $20              ← Skills (frontend-design, UI/UX Pro Max)
```

**Бюджет:** $50–150/мес
- Figma Professional Full seat $16
- Claude Pro $20
- Mobbin $25
- Maze Starter (free tier or $99/мес Team)
- Framer Mini $5 (если нужен)
- LottieFiles Free / Lifetime one-time

**Что добавляется по необходимости:**
- Tokens Studio — если в команде затеяли token-миграцию
- Dev Mode — если компания купила

**Red flag middle'а:** «я делаю только pixel-perfect mockups» без понимания DS, handoff, edge states — значит остался на junior-уровне.

---

## 5. Senior стек (4–7+ лет)

**Фокус:** владеет продуктовой областью, строит / значительно расширяет DS, влияет на продуктовые решения, менторит middle.

```
Middle-стек +
Tokens Studio ($49/мес/user) ← design tokens pipeline
Style Dictionary (free)      ← multi-platform token export
zeroheight ($15–30/editor)   ← DS документация
Storybook (free, self-host)  ← component development + docs
Chromatic ($149+/мес)        ← visual regression testing
Dovetail ($49–89/user/мес)   ← research repository, insights library
Figma Dev Mode ($25/seat)    ← code-native handoff
Code Connect                ← Figma ↔ GitHub компонент маппинг
Figma MCP server (beta)     ← IDE integration (Cursor, Claude Code)
Rive ($14–49/мес) или Lottie ← interactive / runtime animation
Polypane ($12–16/мес)        ← a11y + responsive browser
PostHog / Mixpanel (free tier) ← usage analytics awareness
```

**Бюджет:** $200–500/мес (обычно покрывает работодатель)

**Что senior делает с этим стеком — процесс, не экраны:**
- Собирает и поддерживает DS (Figma library + Tokens Studio + GitHub sync)
- Ведёт governance (RFC-process, token board, monthly release)
- Проводит research (Dovetail repo) и синтезирует insights
- Делает dev-handoff через Dev Mode + Code Connect + Storybook
- Setup QA pipeline: Chromatic visual regression per PR
- Менторит middle через pair-design и critique

**Red flag senior'а:** всё ещё целыми днями рисует экраны — значит не делегирует middle'ам, или не вышел из делового слоя.

---

## 6. Design Lead / Manager стек

**Фокус:** функция, не проект. Люди, процесс, стратегия, найм. Редко делает экраны сам.

```
Senior-стек +
Supernova / Knapsack         ← DS-as-a-platform (enterprise)
Figma Organization/Enterprise ← admin, SSO, billing
GitHub Enterprise (DS repo)  ← CI/CD для design tokens
Notion / Confluence Enterprise ← design ops docs
Lattice / 15Five / Leapsome  ← performance management
Airtable / Linear (design ops) ← team capacity, project tracking
Figma Analytics (Enterprise) ← library adoption metrics
DocSend / Readwise / Miro    ← exec communication
Loom Enterprise              ← stakeholder demos scaled
Calendly + Zapier            ← process automation
```

**Бюджет:** покрывает команда / компания. Личный — ~$0.

**Работа:**
- Найм (intake review, portfolio review, whiteboard, reference checks)
- Performance management (1:1, feedback cycles, promo packets)
- Strategy (design roadmap, north star)
- Cross-functional influence (PM, Eng VP, Exec team)
- Resource allocation (capacity, hiring plan, tool budget)
- Culture (crit, rituals, wellbeing)

**Red flag design lead'а:** всё ещё сам делает экраны вместо того чтобы поднимать senior'ов; или наоборот, потерял craft и не может дать критику.

---

## 7. AI layer — как встраивается по уровням

AI-инструменты — это не замена слоёв, а **параллельный слой ускорения** по всем уровням.

| Задача | Junior | Middle | Senior | Lead |
|--------|--------|--------|--------|------|
| Ideation (первые концепты) | ChatGPT текст | Stitch + Figma Make | Claude Design + Skills | делегирует |
| Placeholder content | ChatGPT | ChatGPT Projects | Claude w/ brand context | делегирует |
| Component variant enumeration | Figma AI rename | Claude + UI/UX Pro Max Skill | кастомный skill | определяет framework |
| Accessibility audit | Stark плагин | axe + Stark | Claude Design plugin + axe CI | процесс + tooling |
| Research synthesis | — | Claude Projects | Dovetail AI + Claude | Dovetail AI + repo |
| Design critique | — | Claude review промпты | Claude + peer crit | фасилитирует |
| Handoff в код | — | Figma Make → React | Claude Code + Figma MCP + Code Connect | процесс pipeline |

Подробнее по AI-инструментам: [`../09_ai_design_tools/ai_augmented_workflow.md`](../09_ai_design_tools/ai_augmented_workflow.md), [`../09_ai_design_tools/claude_ecosystem.md`](../09_ai_design_tools/claude_ecosystem.md), [`../09_ai_design_tools/figma_ai_suite.md`](../09_ai_design_tools/figma_ai_suite.md).

---

## 8. Решения по ролям / контекстам

### Solo-фрилансер (любой уровень)

Меньше всего нужно. Часто хватает:
```
Figma Pro $16 + Claude Pro $20 + Mobbin $25 + Framer $5
```
**~$65/мес.** Не нужны zeroheight, Storybook, Chromatic, Tokens Studio — клиенту сдаёшь Figma-файл + Framer site / HTML-prototype. DS строится внутри Figma library без CI.

### Агентство (middle-senior дизайнеры)

Проблема — множество клиентов, множество DS:
```
Figma Organization + Framer Teams + Loom Business + Notion Team + Dovetail + Miro
```
Типично ~$50–120/дизайнер/мес. zeroheight и Storybook — только для долгосрочных клиентов.

### Продуктовая команда (B2C / startup 5–20 человек)

Здесь появляется middle+ стек:
```
Figma Organization $55/seat +
Dev Mode +
Maze Team +
Dovetail Team +
Notion Team +
LottieFiles Team +
GitHub (для tokens)
```
~$150–300/дизайнер/мес. Обычно без Storybook/Chromatic пока не перейдёт 20+ дизайнеров / 3+ фронтенд-команды.

### Enterprise (B2B / 50+ дизайнеров)

Полный стек:
```
Figma Enterprise $90 +
Supernova/Knapsack +
Chromatic + Storybook +
Style Dictionary CI +
Tokens Studio +
Dovetail Enterprise +
UserTesting +
zeroheight Enterprise +
SSO + security audits
```
~$500–1500/дизайнер/мес (всё что платит компания). Design ops как отдельная роль.

---

## 9. Миграция стека при росте (практический алгоритм)

Каждые 6 месяцев делай **stack audit** — 30-минутное упражнение:

1. **Список текущих инструментов** + месячная стоимость
2. **Задачи, которые занимают >2ч/нед** — которые можно автоматизировать
3. **Инструменты, которые открывал <1 раза в месяц** — кандидаты на отказ
4. **Gap** — что не закрывает текущий стек (например, visual regression на дизайн-релизах)
5. **Один эксперимент на 30 дней** — новый инструмент, потом решить keep/drop

Правило: **не добавляй инструмент пока старый способ не станет bottleneck'ом.** Premature tooling — классическая ловушка сениора.

---

## 10. Red flags по стеку

1. **«Figma хватит для всего»** — в продуктовой команде с dev-handoff и research — нет
2. **«Купили zeroheight, не используем»** — без процесса обновления docs умирают в первом квартале
3. **«Подписаны на 15 SaaS, используем 3»** — audit раз в полгода, отключать
4. **«Нет единой точки правды для токенов»** — Figma Variables разъехались с кодом
5. **«Visual regression только eyeballing в PR review»** — критичный gap для senior команд
6. **«Дизайнер не имеет доступа к analytics»** — слеп к реальному использованию
7. **«AI-tools как black box»** — если не понимаешь, что модель может/не может — генерируешь slop
8. **«Vendor lock-in на proprietary формат»** — Framer site, Webflow CMS — стратегический риск

---

## 11. Бюджеты сводной таблицей

| Уровень | Солo | Product Team | Enterprise |
|---------|------|--------------|------------|
| Junior | $16–65 | покрывает company | покрывает |
| Middle | $50–150 | покрывает | покрывает |
| Senior | $100–300 | $200–500 (от company) | $400–1500 |
| Lead | $50 личное | $300–800 (team budget) | $1000–3000 |

---

## 12. Further reading

- [UX Tools Survey annual](https://uxtools.co/survey/2024) — какие инструменты реально используют дизайнеры (ежегодный обзор)
- [Tools of the Trade (Dribbble)](https://dribbble.com/stories) — часто публикуются обзоры настроек известных дизайнеров
- [Uxtools.co](https://uxtools.co) — обзоры, сравнения, guides
- [research/figma_ai_suite.md](../09_ai_design_tools/figma_ai_suite.md) — глубокий разбор Figma AI
- [research/claude_ecosystem.md](../09_ai_design_tools/claude_ecosystem.md) — Claude Design + Skills + MCP
- [research/google_stitch.md](../09_ai_design_tools/google_stitch.md) — Google Stitch 2026
- [Designer Tool Stack newsletter](https://bestfolios.com/tools) — подборки стеков по ролям
- [Figma Config talks (YouTube)](https://www.youtube.com/@Figma) — анонсы и workflow-демо
- [Linear Design System blog](https://linear.app/blog) — как выглядит senior-уровень в деле
- [Brad Frost: Design Systems book](https://atomicdesign.bradfrost.com/) — foundation для senior+

---

## Cross-references

- [02_figma_mastery.md](02_figma_mastery.md) — deep dive в Figma (Variables, Auto Layout, Dev Mode, MCP)
- [03_prototyping_tools.md](03_prototyping_tools.md) — Framer/ProtoPie/Origami сравнение
- [04_research_tools.md](04_research_tools.md) — Dovetail, Maze, user interviews stack
- [05_handoff_devmode_storybook.md](05_handoff_devmode_storybook.md) — code handoff pipeline
- [06_motion_rive_lottie.md](06_motion_rive_lottie.md) — motion layer
- [../01_foundation/ux_ui_tools_landscape_2026.md](../01_foundation/ux_ui_tools_landscape_2026.md) — 11-слойная универсальная карта tools (2026-05) + travel/housing stack + senior workflow + Design Engineer track
- [../05_design_systems/](../05_design_systems/) — что строится с senior-стеком
- [../09_ai_design_tools/](../09_ai_design_tools/) — AI-инструменты подробно
- [../13_career/seniority_career_path.md](../13_career/seniority_career_path.md) — связь инструментов с карьерным путём

---

## Changelog

- **2026-04-20** — создан как часть roadmap. Структура: 7 слоёв × 4 seniority-уровня, матрица 50+ инструментов, бюджеты, migration-алгоритм.
- **2026-05-01** — добавлен cross-ref на новый research-snapshot `ux_ui_tools_landscape_2026.md` (11-слойная универсальная карта + travel/housing stack + Design Engineer track + статусы устаревших tools 2025-2026).
