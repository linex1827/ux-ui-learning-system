# 01 — AI-augmented workflow: где AI реально помогает в 2026 и где НЕ помогает

## TL;DR

AI в дизайне в 2026 — это не «дизайнер заменён», а **70/30**: AI делает 70% скучного и предсказуемого (черновики, варианты, копи, аудиты, handoff-код), дизайнер вкладывает 30% craft, taste и стратегического мышления. Для backend-dev это идеально: AI берёт визуальный «boilerplate», ты остаёшься с задачами, требующими решений. Где AI силён в 2026: ideation→wireframe, копирайтинг и микрокопи, accessibility-aудит, таблицы данных, синтез research, mockup-to-code, первый pass дизайн-системы из codebase. Где НЕТ: бренд-нюанс, сложные interactions/motion, финальный polish, продуктовая стратегия. Anti-pattern года: финальный дизайн в production без human review (Claude Design / Figma Make делают «plausible but generic»).

---

## 1. Что изменилось к 2026 (контекст для backend-dev)

Backend-dev из 2024-го помнит ChatGPT, который писал код. Дизайн-AI 2026 — это другой уровень.

**Опорные точки:**

- **Figma Make GA** (24 июля 2025) — prompt-to-code превратился из demo в инструмент с биллингом ([blog](https://www.figma.com/blog/figma-make-general-availability/)). На апрель 2026 — выбор моделей Claude 4.6 / Gemini 3.
- **Google Stitch 2.0** (18–19 марта 2026) — AI-native infinite canvas, Voice Canvas, multi-screen генерация бесплатно ([Google Blog](https://blog.google/innovation-and-ai/models-and-research/google-labs/stitch-ai-ui-design/)). Акции Figma упали на 8.8% за день.
- **Claude Design** (17 апреля 2026) — research preview, Claude Opus 4.7. Промпт → прототип → код в Claude Code за один разговор ([Anthropic](https://www.anthropic.com/news/claude-design-anthropic-labs)). Акции Figma упали на 7.28% в день релиза.
- **Figma MCP server** (open beta март 2026) — Variables, Components, Code Connect доступны из IDE/Claude Code ([Figma blog](https://www.figma.com/blog/introducing-figma-mcp-server/)).
- **Skills/Plugins** для Claude — frontend-design (564 908 установок), UI/UX Pro Max, Taste Skill — кастомизация генерации под бренд.

Это не «гипотетическое будущее». Это **рабочий стек**, который senior-дизайнеры применяют ежедневно.

**Что это меняет для backend-dev'а:**

1. Низкий floor — мокап / лендинг / простой dashboard ты соберёшь за час, не за день.
2. Высокий ceiling — без taste и senior-ревью получится «AI slop»: 95% похоже на правду, 5% выдают любителя.
3. Время уходит на review/iteration, а не на set-up. Pixel-pushing исчезает как 50% работы junior'а.

См. также [`../07_tools_stack/01_stack_by_seniority.md`](../07_tools_stack/01_stack_by_seniority.md) для распределения AI-инструментов по уровням.

---

## 2. Где AI реально помогает (с примерами из 2026)

Принцип отбора: задача **повторяема**, имеет понятный input/output, и качество финала не критично с первого выстрела.

### 2.1. Первичная идея → wireframe

- Brief в свободной форме → 5–10 wireframe-вариантов за 10 минут.
- Инструменты 2026: Stitch (бесплатно, multi-screen), Figma Make (премиум, лучшая интеграция с Variables), Claude Design (Opus 4.7, лучший «design taste» из коробки).
- Реальная цитата (senior product designer Anthropic): «Most complex pages took 20 prompts in competing tools, 2 in Claude Design» ([Medium](https://medium.com/design-bootcamp/claude-design-complete-guide-figma-to-frontend-d94dcc06320c)).
- Что реально получаешь: layout, навигация, плотность, основные blocks. Что НЕ получаешь: бренд, тон, визуальные акценты — это докручиваешь руками.

### 2.2. UI-boilerplate (карточки, формы, таблицы, dashboards)

- 80% продуктового UI — это известные паттерны (см. [`../03_ux_design/04_interaction_patterns.md`](../03_ux_design/04_interaction_patterns.md)).
- AI генерирует data-table с filters/sort/pagination/empty-state за минуты. Раньше — день junior'а.
- Особенно силен на B2B-admin, settings, permissions, формах (см. [`../10_specializations/04_saas_b2b.md`](../10_specializations/04_saas_b2b.md)).
- Берлинское агентство: 4 дизайнера делают объём, который раньше требовал 7 ([similarlabs](https://similarlabs.com/blog/figma-ai-review)).

### 2.3. Копирайтинг и микрокопи

- Headers, button labels, error messages, tooltips, empty-state copy — Claude/ChatGPT с конкретным tone-of-voice брифом дают 10 вариантов за минуту.
- Особенно ценно для не-нативного English: backend-dev русскоязычный делает product UI на английском за минуты с правильным tone.
- Промпт: «Empty state for analytics dashboard, no data yet, encouraging tone, max 12 words, B2B SaaS».
- См. [`02_prompt_engineering_for_design.md`](02_prompt_engineering_for_design.md) для шаблонов.

### 2.4. Accessibility-аудит

- Скриншот / live URL → audit по WCAG 2.1 AA: контраст, размеры targets, focus order, ARIA, alt-tags.
- Claude Design plugin: «Audit this page for WCAG 2.1 AA» — выдаёт список с severity ([plugin page](https://claude.com/plugins/design)).
- Stark + axe DevTools остаются для CI; AI — для human-readable summary и priorities.
- См. [`../06_accessibility/01_wcag_principles.md`](../06_accessibility/01_wcag_principles.md).

### 2.5. Таблицы данных и dashboards

- Точечная сила. AI знает паттерны density/sort/empty-state/loading лучше большинства middle-дизайнеров.
- Скармливаешь CSV-схему → получаешь готовый column layout с приоритетами, formatting (даты, числа, статусы), фильтрами.
- См. [`../10_specializations/03_dashboards_data_viz.md`](../10_specializations/03_dashboards_data_viz.md).

### 2.6. Research synthesis

- 5 user-interviews (транскрипты) → темы, цитаты, JTBD, painpoints за 15 минут.
- Dovetail AI делает это нативно ([Dovetail](https://dovetail.com/)). Claude Projects с загрузкой транскриптов — то же бесплатно/через Pro подписку.
- Раньше: senior researcher 1–2 дня. Сейчас: middle с правильным промптом — 2 часа.
- Critical: AI-выводы — это **первый pass**, не финал. Themes нужно валидировать руками, иначе hallucinated patterns.

### 2.7. Mockup-to-code (production)

- Figma frame → React + Tailwind через Figma MCP + Claude Code.
- Полный цикл «дизайн → deployed page» за 1 день вместо 3–5.
- Реальный пример (HN): adriand задеплоил footer из Claude Design в production за один день ([HN thread](https://news.ycombinator.com/item?id=47818700)).
- Условие: design system существует и tokenized. Без DS — получишь inline-стили, мусор.
- См. [`05_dev_handoff_qa.md`](../09_workflow/05_dev_handoff_qa.md).

### 2.8. Первый pass дизайн-системы из codebase

- Claude Design читает codebase → строит токены и компоненты автоматически ([Anthropic](https://www.anthropic.com/news/claude-design-anthropic-labs)).
- Не финальная DS, но baseline для аудита: «вот ваши 47 разных оттенков серого, давайте сократим до 8».
- См. [`../05_design_systems/02_design_tokens.md`](../05_design_systems/02_design_tokens.md).

### 2.9. Competitive analysis и moodboards

- Промпт: «10 dashboards of leading B2B observability tools (Datadog, New Relic, Grafana). Common patterns? Density? Color coding for severity?»
- ChatGPT/Claude с web-search или MCP даёт structured analysis за 20 минут.
- Mobbin / Page Flows — лучший curated reference, но AI добавляет synthesis layer сверху.

### 2.10. Variants и icon sets

- 1 icon → 24 варианта (filled/outline, sizes, states) — Recraft, Midjourney с consistent style, или skill **canvas-design** в Claude.
- Component variants в Figma — Skill **UI/UX Pro Max** генерирует 67 UI-стилей × 161 палитра ([GitHub](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill)).

---

## 3. Где AI НЕ помогает (или вредит)

### 3.1. Нюанс бренда и tone

- AI знает «generic SaaS», «generic fintech». Не знает, **что именно делает Linear не похожим на Asana**.
- Цитата Andy Allen про Figma AI 2024: «looks rather heavily trained on existing apps» — AI генерирует усреднённое.
- Если бренд имеет identity (типографика custom, motion language, illustration style) — AI делает 60%, остальное руками.

### 3.2. Сложные interactions и motion

- Drag-and-drop с физикой, gesture-driven UI, multi-step animation choreography — AI на апрель 2026 не понимает.
- Figma Make / Stitch генерируют статичные экраны или базовые transitions. Серьёзная motion — Rive / Framer / ProtoPie / руками в коде.
- См. [`../07_tools_stack/06_motion_rive_lottie.md`](../07_tools_stack/06_motion_rive_lottie.md).

### 3.3. Taste и финальный craft

- Хороший дизайн отличает 5%: правильный spacing на 4px, выбор weight у текста, micro-typography, asymmetric layout, который «дышит».
- AI делает «correct but boring». Senior руками доводит до «memorable».
- Frontend-design Skill (564k установок) специально создан **против AI slop**: distinctive типографика, asymmetric, depth, orchestrated motion ([GitHub](https://github.com/anthropics/skills/blob/main/skills/frontend-design)). Но даже с ним финал требует ревью.

### 3.4. Продуктовая стратегия

- «Что нам строить дальше?», «Какой OKR?», «Какой trade-off важнее — speed или depth?» — AI даёт generic советы.
- Strategy = понимание контекста (рынок, команда, история, ресурсы) + taste. AI без full context — не сильнее middle PM'а из 2020-го.

### 3.5. Уникальные иллюстрации, логотипы, SVG-детали

- Claude Design «слабо работает с SVG/иллюстрациями/логотипами» (см. [research/claude_ecosystem.md](../../research/claude_ecosystem.md)).
- Midjourney/Recraft — для image-style assets, но IP-риски (Apple Weather прецедент с Figma Make 2024).

### 3.6. Edge cases без явного запроса

- AI генерирует «happy path». Empty/error/loading/i18n/long-content — нужно явно требовать.
- Без напоминания получишь 3 экрана, которые сломаются на первом длинном email или пустой подписке.
- См. [`../03_ux_design/06_empty_error_loading_states.md`](../03_ux_design/06_empty_error_loading_states.md).

### 3.7. Real-time collaboration

- Claude Design — нет shared cursors, нет одновременной работы (см. [Banani review](https://www.banani.co/blog/claude-design-review)).
- Stitch — нет real-time collab.
- Для команды Figma остаётся центром синхронной работы.

---

## 4. 70/30 правило (operating principle)

Это не лозунг, а **operating mode** для middle-senior 2026.

**70% — то, что AI делает за тебя:**

| Задача | Время руками | С AI |
|---|---|---|
| 5 wireframe-концептов | 4–8 ч | 10–20 мин |
| Empty state copy + variants | 30 мин | 2 мин |
| Data table с states | 4 ч | 30 мин |
| WCAG audit одного экрана | 1 ч | 5 мин |
| Component variant enumeration | 2 ч | 10 мин |
| Synthesis 5 интервью | 1–2 дня | 1–2 ч |
| Design system из codebase (draft) | 2–3 дня | 30 мин + ревью |
| React-handoff одного компонента | 2–3 ч | 20 мин |

**30% — то, что делаешь ты:**

- **Brief**: что и зачем строим. Без брифа AI выдаст generic.
- **Constraints**: бюджет токенов, brand, audience, accessibility floor.
- **Curation**: выбор из 10 вариантов AI того, что соответствует strategy.
- **Polish**: spacing, typography micro, motion, edge cases.
- **Defense**: защита решения перед stakeholders с обоснованием (data + user + principles).
- **Synthesis**: связывание решения с roadmap, with metrics.

Если переворачиваешь пропорцию (30% AI / 70% manual) — теряешь скорость и не оправдываешь senior-уровень.
Если 90% AI / 10% manual — выдаёшь slop без taste.

---

## 5. Design Engineer loop (рабочий пайплайн 2026)

Это **central pattern** AI-augmented workflow для backend-dev → designer перехода. Подробно в [`04_design_engineer_future.md`](04_design_engineer_future.md).

```
1. Brief             ← голова + Notion/Markdown
        ↓
2. Ideation          ← Claude Design / Stitch (5–10 концептов)
        ↓
3. Wireframe         ← Figma Make (полировка с DS)
        ↓
4. Hi-fi mockup      ← Figma руками (taste, polish, micro)
        ↓
5. Tokens / DS       ← Tokens Studio + Style Dictionary (token sync)
        ↓
6. Code              ← Figma MCP → Claude Code → React + Tailwind
        ↓
7. Storybook         ← компоненты в Storybook + Chromatic visual regression
        ↓
8. Production        ← deploy через Vercel/Cloudflare
        ↓
9. Audit             ← Claude Design plugin (a11y) + axe DevTools CI
        ↓
10. Ship + measure   ← PostHog / Mixpanel
```

**Что меняется:** этапы 2, 6, 9 раньше занимали 60% времени. Сейчас — 15%. Высвободившееся время идёт на 4 (taste), 1 (brief), 10 (analytics).

**Где петля рвётся:**

- Без tokenized DS этап 6 даёт мусорный код.
- Без brief этап 2 даёт generic ideation.
- Без QA-checklist этап 7 не ловит regressions (см. [`05_dev_handoff_qa.md`](../09_workflow/05_dev_handoff_qa.md)).

---

## 6. Практические сценарии по seniority

### 6.1. Junior (0–1.5 года)

AI используешь для **обучения**, не для production.

- ChatGPT/Claude: «Объясни, почему я выбрал бы Tabs вместо Accordion для этого use case».
- Figma Make для wireframe — учишься смотреть на структуру.
- **НЕ используешь AI для финальных deliverables без senior-ревью** — слишком велик риск slop.
- Stitch / Figma Make для tutorial reproduction.

Red flag junior'а 2026: «я сгенерировал 3 экрана через Claude Design, отправил клиенту». Без ревью — выгораешь профессию за квартал.

### 6.2. Middle (1.5–4 года)

AI — **дневной инструмент**, но финал ты подписываешь сам.

- Ideation в Stitch (бесплатно, multi-screen).
- Polish в Figma руками.
- Skills (frontend-design, UI/UX Pro Max) встроены в workflow.
- Promtps для микрокопи и audit — стандарт.
- 70/30 — реальность. Скорость production выросла 2–3×.

### 6.3. Senior (4–7+)

AI — **rate-multiplier для twin tasks** (research, DS, audit) и **review tool** для junior работы.

- Кастомные Skills для команды (dev-handoff, a11y audit, token export).
- Claude Code в дизайн-пайплайне для prototyping и code-handoff.
- Sub-agents для parallel research (3 агента читают 3 competitor sets).
- См. [`03_claude_skills_ecosystem.md`](03_claude_skills_ecosystem.md).

### 6.4. Lead

AI — **процесс, который ты внедряешь команде**.

- Token budget management (сколько Claude Pro / Figma AI credits на дизайнера).
- Skills governance (какие community skills approved для команды).
- Workflow как культура (70/30 как правило, не суждение).

---

## 7. Anti-patterns 2026 (red flags)

### 7.1. AI-final-without-review

Самый частый. «Промпт → Figma Make → handoff». Результат: generic dashboard, который похож на 1000 других + edge cases broken.

### 7.2. Token bleed

Figma Make: 700 кредитов на промпт без оптимизации ([Forum](https://forum.figma.com/share-your-feedback-26/figma-make-ai-credit-limits-not-feasible-51713/index4.html)).
Claude Pro: 2 сессии Claude Design = 58% недельного лимита; 1 с DS = 95% ([HN](https://news.ycombinator.com/item?id=47818700)).
Не следишь — попадаешь в ситуацию «нужно срочно, а лимит закончился».

### 7.3. AI-as-black-box

Не понимаешь, что модель может/не может — генерируешь slop. Перед использованием инструмента читай его limits (см. research/-files в этом repo).

### 7.4. Vendor lock

Framer / Webflow CMS / Make-only — стратегический риск. Дизайн-output должен быть портативен (Figma → tokens → код). См. [`../07_tools_stack/01_stack_by_seniority.md`](../07_tools_stack/01_stack_by_seniority.md) red flag #8.

### 7.5. AI-replaces-research

Claude Synthesis вместо real interviews. Промпт «who's our user?» к LLM возвращает stereotype, не reality. AI synthesises **существующие** данные, не заменяет сбор.

### 7.6. Delegating taste

«AI выберет цвет / шрифт / spacing». Это твоя работа. Если делегируешь — не приходи на промо-ревью.

### 7.7. Skipping handoff understanding

Figma Make генерирует код «который работает». Если ты не читаешь этот код — не знаешь, что в нём `style={{margin: '17px'}}` вместо token. См. [`05_dev_handoff_qa.md`](../09_workflow/05_dev_handoff_qa.md).

### 7.8. Promptzilla

10-страничный промпт с противоречивыми constraints. Лучше 5 итераций по 100 слов, чем 1 стена текста. См. [`02_prompt_engineering_for_design.md`](02_prompt_engineering_for_design.md).

### 7.9. AI-fixes-broken-DS

«Дизайн-система плохая, AI как-то сгенерирует». Нет — AI воспроизводит хаос, который видит. Сначала чисти DS, потом AI.

### 7.10. Outsource of judgment

Самое опасное. «Claude сказал, что этот pattern лучше». Claude — не product manager и не expert. Ответственность на тебе.

---

## 8. Инструменты по задачам (cheat-sheet апрель 2026)

| Задача | Best tool 2026 | Бюджет |
|---|---|---|
| Multi-screen wireframe (free) | Google Stitch | $0, 550 ген/мес |
| Wireframe с DS context | Figma Make | $16 + credits |
| Hi-fi с taste | Claude Design (Opus 4.7) | Pro $20 / Max $100–200 |
| Code из Figma | Figma MCP + Claude Code | $0 + Pro $20 |
| Production React-компонент | v0 by Vercel | $0–$30/team |
| Brand-aware ideation | Claude + Skill `frontend-design` + brand context | Pro $20 |
| Component variants | Skill `UI/UX Pro Max` | Pro $20 |
| Image gen (illustrations) | Recraft / Midjourney v7 | $10–60 |
| WCAG audit | Claude Design plugin / axe DevTools | Pro $20 / free |
| Research synthesis | Dovetail AI / Claude Projects | $89/seat / Pro |
| Microcopy | ChatGPT / Claude | $20 |
| Mockup → React + Tailwind | v0 / Claude Code + shadcn skill | $0–30 |

См. [`../07_tools_stack/01_stack_by_seniority.md`](../07_tools_stack/01_stack_by_seniority.md) для полной матрицы.

---

## 9. Метрики «где я применяю AI правильно»

Раз в месяц проверяй (как stack audit):

1. **Acceleration**: какие задачи стали быстрее в 3–10×? (если ничего — AI не встроен)
2. **Token budget**: укладываешься в Pro / Figma credits без top-up? (если перерасход — оптимизируй промпты)
3. **Slop rate**: % AI-generated работ, которые выпустил **без** human-revision? Должен быть 0% для production.
4. **Handoff quality**: dev-team претензии после AI-кода? Если да — где gap (DS не tokenized? без edge cases?).
5. **Time saved → time spent**: высвободившееся время идёт на taste/strategy/learning или на «больше задач за те же деньги»? Второе — burn-out.

---

## 9.5. Бенчмарки команд, реально применяющих 70/30 (апрель 2026)

Цифры из public reports / case studies / собеседований публичных designer'ов:

- **Berlin agency (similarlabs case)**: 4 дизайнера делают объём 7. Net: 75% productivity gain ([similarlabs review](https://similarlabs.com/blog/figma-ai-review)).
- **Anthropic internal** (через Claude Design): «Design review cycles compressed from week to single conversation» ([VentureBeat](https://venturebeat.com/technology/anthropic-just-launched-claude-design-an-ai-tool-that-turns-prompts-into-prototypes-and-challenges-figma)).
- **Vercel DE**: «20 prompts in competing tools, 2 в Claude Design» (senior product designer Anthropic, [Medium](https://medium.com/design-bootcamp/claude-design-complete-guide-figma-to-frontend-d94dcc06320c)).
- **Linear** (public talks): Design Engineer roles compress 3-role pipeline (designer/frontend/QA) до 1.

Reverse: команды, ignoring AI 2025-2026:
- Compete для same talent, но slower throughput.
- Token-based companies (Lovable, Bolt, v0) расширяют market — incumbents must adopt.
- Junior hiring drops 25-40% YoY (anecdotal, multiple X/HN threads): firms hire fewer juniors when AI does junior work.

Для backend-dev → designer перехода: applying for jobs **without** AI-augmented portfolio в 2026 — equivalent to applying for backend без git. Tier-1 companies expect это.

---

## 10. Что точно изменится дальше (форсайт на конец 2026 — 2027)

Не гадание, а тренд из текущей trajectory:

- **Claude Design GA + Figma response** (Q4 2026 ожидаемо). Real-time collab + Figma-native output.
- **Stitch выйдет из Labs** (прогноз Q4 2026), $10–15/мес. Free tier останется ([NxCode](https://www.nxcode.io/resources/news/google-stitch-pricing-plans-complete-guide-2026)).
- **MCP станет стандартом** (см. [`03_claude_skills_ecosystem.md`](03_claude_skills_ecosystem.md)) — каждая дизайн-tool будет MCP-сервером.
- **Voice-driven design** будет нормой для ideation (Stitch Voice Canvas — старт).
- **Design Engineer** как роль обгонит pure designer в зарплате в продуктовых командах ([rauno.me](https://rauno.me/), Linear/Vercel/Stripe).
- **Junior как роль исчезнет** в части компаний (то, что junior делал руками, делает middle с AI). См. [`../11_career/04_seniority_career_path.md`](../11_career/04_seniority_career_path.md).

Что делать тебе как backend-dev: **строй ceiling, не floor**. AI закрывает floor, twoя ценность — taste и стратегия.

---

## 11. Further reading

- [Claude Design announcement](https://www.anthropic.com/news/claude-design-anthropic-labs) — Anthropic Labs анонс, описание возможностей
- [Figma Make GA blog](https://www.figma.com/blog/figma-make-general-availability/) — детали prompt-to-code в Figma
- [Google Stitch 2.0](https://blog.google/innovation-and-ai/models-and-research/google-labs/stitch-ai-ui-design/) — infinite canvas + Voice Canvas
- [Frontend-design skill](https://github.com/anthropics/skills/blob/main/skills/frontend-design) — официальный Anthropic skill против AI slop
- [Claude Design + Figma MCP + Claude Code: Full Loop](https://medium.com/design-bootcamp/claude-design-complete-guide-figma-to-frontend-d94dcc06320c) — практический guide пайплайна
- [Rauno Freiberg blog](https://rauno.me/) — Design Engineer perspective, taste и motion
- [Linear Engineering Blog](https://linear.app/blog) — как продуктовая команда применяет AI
- [Banani review of Claude Design](https://www.banani.co/blog/claude-design-review) — критический обзор
- [HN thread on Claude Design pricing](https://news.ycombinator.com/item?id=47818700) — реальные user reports о token consumption

---

## Cross-references

- [`02_prompt_engineering_for_design.md`](02_prompt_engineering_for_design.md) — как писать промпты, которые работают
- [`03_claude_skills_ecosystem.md`](03_claude_skills_ecosystem.md) — Skills, MCP, plugins подробно
- [`04_design_engineer_future.md`](04_design_engineer_future.md) — роль Design Engineer и почему backend-dev → DE короткий путь
- [`../07_tools_stack/01_stack_by_seniority.md`](../07_tools_stack/01_stack_by_seniority.md) — матрица инструментов по уровням
- [`../09_workflow/05_dev_handoff_qa.md`](../09_workflow/05_dev_handoff_qa.md) — handoff и QA в AI-augmented пайплайне
- [`../05_design_systems/02_design_tokens.md`](../05_design_systems/02_design_tokens.md) — почему tokenized DS — prerequisite AI-кода
- [`../11_career/04_seniority_career_path.md`](../11_career/04_seniority_career_path.md) — как AI меняет seniority-ladder
- [`../../research/claude_ecosystem.md`](../../research/claude_ecosystem.md) — глубокий research по Claude
- [`../../research/figma_ai_suite.md`](../../research/figma_ai_suite.md) — глубокий research по Figma AI
- [`../../research/google_stitch.md`](../../research/google_stitch.md) — глубокий research по Stitch

---

## Changelog

- **2026-04-20** — создан как часть roadmap. Контекст: Claude Design release 17.04.2026, Stitch 2.0 18–19.03.2026, Figma MCP open beta. Структура: 70/30 правило, Design Engineer loop, anti-patterns, seniority-сценарии.
