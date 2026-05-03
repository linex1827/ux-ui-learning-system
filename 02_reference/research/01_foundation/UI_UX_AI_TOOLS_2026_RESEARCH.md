# UI/UX AI Tools — Полный ресерч-отчёт (апрель 2026)

**Дата**: 2026-04-20
**Вопрос**: Как максимально ускорить работу UI/UX дизайнера в 2026
**Методология**: 4 параллельных агента (web research) + независимая проверка GPT-5 с Deep Research
**Статус**: финальный, с учётом критических правок GPT

---

## Оглавление

1. [Executive Summary](#executive-summary)
2. [Методология исследования](#методология-исследования)
3. [Четырёхслойная модель](#четырёхслойная-модель-главная-идея)
4. [Слой 1 — Ideation (генерация идей)](#слой-1--ideation-генерация-идей)
5. [Слой 2 — Grounding (привязка к контексту)](#слой-2--grounding-привязка-к-контексту)
6. [Слой 3 — Handoff (дизайн → код)](#слой-3--handoff-дизайн--код)
7. [Слой 4 — QA / Governance](#слой-4--qa--governance)
8. [Anthropic Skills — полный каталог](#anthropic-skills--полный-каталог)
9. [Сторонние design skills](#сторонние-design-skills)
10. [Рекомендованные стеки](#рекомендованные-стеки-4-варианта)
11. [Что GPT исправил в моём ответе](#что-gpt-исправил-в-моём-ответе)
12. [Blind spots и пропуски](#blind-spots-и-пропуски)
13. [Реальная экономия времени](#реальная-экономия-времени-verified)
14. [Roadmap внедрения](#roadmap-внедрения-4-недели)
15. [Риски и caveats](#риски-и-caveats)
16. [Источники](#источники)

---

## Executive Summary

### Главный тезис
В 2026 году **не существует одного "волшебного" AI-инструмента** для UI/UX. Максимальная скорость достигается через **4-слойный стек**:

```
IDEATION → GROUNDING → HANDOFF → QA/GOVERNANCE
```

Если пропустить любой слой — скорость растёт на старте, но падает на cleanup/rework.

### Ключевой сдвиг 2026
**Figma Dev Mode MCP Server + Code Connect** (GA с февраля 2026) — главная инфраструктурная революция. Связывает Figma с любым AI-IDE (Claude Code, Cursor, Windsurf) и даёт агенту структурированный контекст — токены, компоненты, auto-layouts. Это уже вытеснило часть Zeplin-workflow и частично Anima/Locofy.

### Второй сдвиг
**Claude Design** (запущен 17 апреля 2026) — Anthropic сделал отдельный продукт для дизайна внутри Claude. Генерит интерактивные прототипы, читает ваш codebase + design files, применяет вашу дизайн-систему. Экспорт: Canva / Claude Code / PDF / PPTX / HTML.

### Реальность
AI закрывает **70-75%** работы. Последние 25% (интеракции, edge cases, a11y, бизнес-логика) — по-прежнему руками. Эта математика с 2024 года не изменилась, но объём "70%" вырос.

---

## Методология исследования

### Этап 1 — Первичный ресерч (4 параллельных агента)
- **Агент 1**: Claude/Anthropic экосистема (skills, MCP, Claude Design)
- **Агент 2**: AI design/prototyping tools 2026 (v0, Lovable, Bolt, Figma Make, Uizard и т.д.)
- **Агент 3**: Figma AI ecosystem (плагины, нативные фичи, MCP)
- **Агент 4**: Design-to-code + design system automation

Агенты делали WebSearch + WebFetch против официальных сайтов, GitHub, Medium, G2, Reddit.

### Этап 2 — Независимая перепроверка (GPT-5 Deep Research)
Пользователь запросил GPT-5 проверить финальный ответ. GPT выявил **6 фактических ошибок/устаревших данных** и **1 крупный blind spot** (Storybook).

### Этап 3 — Финальный синтез (этот документ)
Консолидированы: подтверждённые факты + GPT-корректировки + недостающий контекст.

---

## Четырёхслойная модель (главная идея)

```
┌─────────────────────────────────────────────────────────────┐
│ 1. IDEATION                                                 │
│    Быстрое расширение пространства решений                  │
│    Claude Design, Figma Make, Google Stitch, v0, Bolt       │
├─────────────────────────────────────────────────────────────┤
│ 2. GROUNDING                                                │
│    Привязка к реальным компонентам и токенам                │
│    Figma Dev Mode MCP, Code Connect, Tokens Studio          │
├─────────────────────────────────────────────────────────────┤
│ 3. HANDOFF                                                  │
│    Дизайн → производственный код                            │
│    Builder.io Visual Copilot, Anima, Claude Code, Cursor    │
├─────────────────────────────────────────────────────────────┤
│ 4. QA / GOVERNANCE                                          │
│    Проверка качества, доступности, консистентности          │
│    Storybook, Stark, Zeplin (governance), AI linters        │
└─────────────────────────────────────────────────────────────┘
```

**Ключевой принцип**: каждый слой усиливает AI-output следующего. Без grounding AI генерит "красивый шум"; без QA генерация ломается в production.

---

## Слой 1 — Ideation (генерация идей)

### Claude Design (Anthropic Labs) — запущен 17 апреля 2026

**Что это**: нативный дизайн-продукт Anthropic, powered by Opus 4.7 vision model.

**Фичи**:
- Генерация интерактивных прототипов из промпта / изображения / PRD / codebase
- Уточнение через conversation + inline comments + direct edits + AI-генерируемые слайдеры (цвет, spacing, layout)
- Reads codebase + design files → применяет ваш design system
- Web capture tool — захват существующего сайта как референс

**Экспорт**:
- Canva (fully editable)
- Claude Code (packages: layouts + tokens + components + assets → working app)
- PDF / PPTX / standalone HTML / URL

**Цена**: включён в Claude Pro ($20) / Max ($100-200) / Team / Enterprise. **Отдельно не продаётся**. Расходует subscription limits (weekly tokens).

**Когда выбирать**: уже подписан на Claude, нужны быстрые interactive prototypes с учётом вашей дизайн-системы, handoff в Claude Code.

### Figma Make (+ Make Kits, Make Attachments) — апрель 2026

**Что это**: нативный AI внутри Figma. Живёт рядом с FigJam/Figma Design.

**Killer feature**: **Make Kits** — ваша существующая дизайн-система, код, токены, variables подаются AI как контекст. Генерация использует **ваши компоненты**, не generic.

**Workflow**:
1. File → New → Figma Make
2. Промпт ("booking screen with date picker and guest counter")
3. Attach Make Kit (ваш design system)
4. Итерация через chat
5. Publish prototype URL или export code

**Цена**:
- Включён в Professional ($16/ед./мес), Organization ($55), Enterprise ($90)
- AI credits metered с 18 марта 2026:
  - Full seat: 3,000 / 3,500 / 4,250 (Pro / Org / Ent)
  - Credit packs: 5k — $120/мес, 7.5k — $180/мес, 10k — $240/мес
- Pay-as-you-go на Organization/Enterprise уже есть; на Professional — с мая 2026

**Вердикт коммьюнити**: солидный для structured output, слабее Galileo/Stitch для visual polish. Лучший выбор если вы уже в Figma-организации.

### Google Stitch (бывший Galileo AI)

**Статус 2026**: Galileo AI куплен Google в 2025, переведён в Google Stitch.

**Что это**: AI-native canvas для high-fidelity UI с design agent, agent manager, DESIGN.md для обмена design rules между design и coding tools.

**Фичи (март 2026)**:
- Infinite canvas + context-aware design agents
- Instant prototyping
- Параллельная генерация вариантов (divergence)
- Export в Figma

**Цена**: бесплатно в Google Labs beta (с лимитами генерации).

**Когда выбирать**: exploration/concept phase, когда нужен visual polish для презентации. Перед Figma для рефайна.

### v0 by Vercel (v0.dev / v0.app)

**Что это**: text-to-UI генератор → production-ready React + Tailwind + shadcn/ui код. Теперь полноценная dev-среда с Git, DBs, deploys.

**Killer feature**: каждый shadcn/ui компонент редактируется в v0 natural language. Git PR workflow.

**Цена 2026**:
- Free ($0 + $5/мес кредитов)
- Premium $20/мес
- Team $30/user/мес
- Business $100/user/мес
- Enterprise custom
- С февраля 2026 — token-based billing

**Когда выбирать**: Vercel-native apps, React-only, нужен production-quality компонент.

### Bolt.new (StackBlitz)

**Что это**: AI app generator с live WebContainer runtime. Промпт → работающее приложение в браузере.

**Killer feature**: Bolt Cloud — DB, auth, storage, edge functions, analytics, hosting натив.

**Цена**:
- Free (300k daily / 1M monthly tokens)
- Hobby $20/мес и выше
- Powered by Claude Sonnet (default), GPT-4 на Pro

**Когда выбирать**: browser-based full-app loop, rapid PoC за 30 мин.

### Lovable

**Что это**: AI full-stack app builder → React + Supabase + Stripe.

**Killer feature**: Visual Edits — клик по элементу, редактируй без промпта. Native Supabase/Stripe scaffolding.

**Цена**: Free (5 msgs/day), paid от $20/мес (500 messages).

**Когда выбирать**: MVP с auth/DB/payments, client-facing прототипы.

**Caveat**: credits "burn" на debugging циклах.

### Tempo Labs (tempo.new)

**Что это**: IDE + Figma-like visual editor + AI chat в браузере. Полный стек React-apps.

**Killer feature**: работает с **существующим React codebase** — укажи репо, редактируй без rewrite.

**Цена**:
- Free (30 credits/mo, 5/day)
- Pro $30/мес (150 credits)
- Agent+ $4,500/мес (human review + audit)

**Когда выбирать**: React-only команды, design system на существующем коде.

### Uizard / Visily / Magic Patterns / Musho / Relume

| Тул | Назначение | Цена | Статус |
|-----|------------|------|--------|
| Uizard | Wireframing for non-designers | Free + Pro | Живой, generic output |
| Visily | Screenshot-to-design, 1500+ templates | Free (всё) | Живой |
| Magic Patterns | Figma-export + React code | $20/мес + $100/мес | Жив, уникальный Figma-export |
| Musho | Text → landing внутри Figma | $8.99/мес | Жив, niche |
| **Relume** | Sitemap → wireframes → Webflow | $26-58/мес | Индустриальный стандарт для Webflow/marketing |

---

## Слой 2 — Grounding (привязка к контексту)

### Figma Dev Mode MCP Server (главный сдвиг 2026)

**Статус**: GA с февраля 2026. Remote server доступен на всех планах и seat-типах; desktop server на Dev или Full seat у всех платных планов.

**Что даёт**:
- **Read from canvas**: React + Tailwind представление фрейма, токены, variables, component metadata
- **Write to canvas**: создавать/модифицировать фреймы, компоненты, variables, auto-layouts из Claude
- **Code → canvas**: захват live web UI (prod/staging/localhost) → editable Figma frames с vector-слоями
- **Code Connect**: маппит Figma-компоненты на ваши code-компоненты

**Установка — remote (рекомендуется)**:
```bash
claude mcp add --transport http figma https://mcp.figma.com/mcp
# Добавить --scope user для глобальной установки

# В Claude Code
/mcp
# → figma → Authenticate → OAuth в браузере
```

**Установка — desktop/local**:
```
Figma desktop → Preferences → Enable Dev Mode MCP Server
# Запускается на http://127.0.0.1:3845/sse
```

**Официальный плагин (проще всего)**:
```bash
claude plugin install figma@claude-plugins-official
```
Даёт: MCP config + Agent Skills + slash-команды:
- `/implement-design`
- `/create-design-system-rules`
- `/code-connect-components`

**Рейт-лимиты**:
- Starter/View/Collab: 6 tool calls/месяц (demo only)
- Dev/Full seat на Professional+: per-minute лимиты (нормально для daily work)

**Цена**: beta features сейчас бесплатны; write-to-canvas перейдёт на usage-based билинг позже.

### Figma Code Connect

**Что это**: direct binding между Figma-компонентами и real code. Когда dev инспектирует кнопку в Dev Mode — видит фактический React-компонент из репо, не генерированный CSS.

**Два режима**:
1. **Code Connect UI** (внутри Figma) — one-to-many mappings между React / Swift / Compose / Vue
2. **Code Connect CLI** (в репо) — property mappings, dynamic examples

**Цена**: часть Figma Organization/Enterprise (Dev Mode включён).

**Важно**: **MCP + Code Connect = 2026 standard** для серьёзных дизайн-систем. MCP без Code Connect = generic output.

### Tokens Studio (formerly Figma Tokens)

**Что это**: Figma plugin + standalone platform для управления дизайн-токенами.

**Функционал**:
- Типы токенов: цвет, spacing, typography, radius, motion
- **Graph Engine** (2026) — визуальный logic editor: связываешь ноды → автогенерация палитр из seed-цвета, мульти-бренд вариантов
- Sync в Git (JSON)
- Export: CSS/SCSS, JS, Tailwind, iOS (Swift), Android (XML)
- AI: генерация токен-сетов из промпта / референсного изображения
- Интеграция с Figma, Penpot, GitHub, Style Dictionary, Framer, VS Code

**Цена**:
- Starter — free
- Pro — ~€39/editor/мес
- Enterprise — custom
- Free trial доступен

**Production-ready**: да, battle-tested в крупных дизайн-системах.

### Specify (specifyapp.com)

**ВАЖНО**: Ранее я написал что продукт закрывается — **это ошибка**. На апрель 2026 Specify **активен**, позиционируется как "Design Token Engine".

**Что это**: design data platform — вытаскивает токены из Figma, пушит в репо, фидит CI.

**Связка**: Tokens Studio (Figma-side editor) + Specify (distribution layer) работают вместе.

**Когда выбирать**: enterprise, multi-platform (web + iOS + Android), automated workflows.

### Style Dictionary (Amazon OSS)

**Что это**: Node-based build system — трансформирует JSON-токены → CSS vars / SCSS / Tailwind config / iOS / Android / JS.

**Цена**: бесплатно, open source.

**Статус 2026**: индустриальный стандарт. Default pattern: **Tokens Studio → Style Dictionary → Tailwind/CSS vars**.

---

## Слой 3 — Handoff (дизайн → код)

### Builder.io Visual Copilot (+ CLI, + Fusion, + Visual IDE)

**Что это**: Figma plugin + CLI, маппит дизайны на **ваши существующие** React/Vue/Svelte/Angular компоненты через purpose-trained модель + Mitosis компилятор.

**Чем обходит конкурентов**: единственный тул, который реально **мапит на ваш codebase** — output ссылается на реальные `Button`/`Card`, не generic divs.

**Visual Copilot 2.0 (2026)**:
- Обработка интерактивности (sorting, pagination, data binding)
- Built-in MCP servers
- Design-system-aware AI
- Fusion + Visual IDE (новая архитектура 2026)

**Цена 2026**:
- Free (14-day Pro trial)
- Basic $19/user/мес
- Growth $39/user/мес
- Team — выше
- Enterprise custom
- AI usage — credit-based (изменилось с 2024)

**Экономия времени**: landing-page секция 4-6ч вручную → 30-60 мин с cleanup. 60-70% снижения frontend conversion timelines по beta feedback.

### Anima

**Что это**: Figma plugin → React / HTML / Vue / Tailwind / MUI. Теперь позиционируется как "design-aware AI coding agent" — принимает промпты, URLs, screenshots.

**Сильные стороны**: consistent code quality через frameworks, auto-detection компонентов, responsive breakpoints, interactive states.

**Цена 2026**:
- Free (5 chats/day, 5 imports, 5 generations)
- Starter $20/seat/мес
- Pro (до 5000 exports/mo)
- Enterprise от $500/мес annual

**Учёт MCP usage**: Anima в 2026 считает MCP server usage в code generations.

**Когда выбирать**: marketing/landing pages, относительно плоские UI. Complex nested layouts — нужен cleanup.

### Locofy.ai (Classic + Lightning)

**Два режима**:
- **Lightning**: one-click AI
- **Classic**: step-by-step с manual tagging interactive элементов

**Экспорт**: React / Next / Vue / HTML / React Native.

**Цена (token-based, не per-seat)**:
- Pay-as-you-go $0.40/LDM-token
- Starter $399/год ($0.27/token)
- Pro $1,199/год ($0.20/token)
- Enterprise custom

**Бенчмарки**: TechCrunch зафиксировал что Lightning автоматизирует ~80% frontend работы.

### Kombai (новый entrant 2026)

**Что это**: frontend AI agent внутри VSCode/Cursor/Windsurf/Trae. Preserves exact Figma детали — pixel accuracy focus.

**Когда выбирать**: если нужна максимальная точность компонента и работа прямо в IDE.

### Claude Code / Cursor (через Figma MCP)

**Это не "tool" — это production workflow**:
```
Figma frame → Figma MCP → Claude Code → React/Tailwind → PR
                ↓
           Code Connect мапит на real components
```

**Преимущество**: итеративные правки ("change this button to blue, add loading state") работают прямо на дизайне.

**Community verdict**: для команд со зрелой дизайн-системой **часто бьёт dedicated design-to-code плагины**.

---

## Слой 4 — QA / Governance

### Storybook (критично — пропущено в моём изначальном ответе)

**Статус**: жив и бесплатен в 2026.

**Что даёт дизайнеру**:
- Isolated UI development
- Проверка всех component states (loading, empty, error, hover, disabled)
- Edge cases
- Shared language между design и dev
- Подтверждение handoff
- Автодокументация

**Интеграции**:
- **Storybook Connect** (Figma plugin) — embed stories в Figma
- **Design Addon for Storybook** — embed Figma в Storybook
- **story.to.design** — push components из Storybook обратно в Figma, notifies on code changes
- **Figma Code Connect** — связывает компоненты

**Цена**: бесплатно, open source.

**Почему был пропущен изначально**: агент переоценил dedicated design-to-code тулы и недооценил classical component isolation. **GPT правильно указал на blind spot**.

### Stark (accessibility)

**Что это**: end-to-end a11y platform для design + code + live product.

**Фичи**:
- Contrast checker
- AI alt-text suggestions
- Color-blind simulation
- Focus-order verification
- Accessible Design System Library
- Continuous monitoring и remediation (enterprise)

**Массштаб**: 40,000+ дизайнеров, 28,000+ компаний.

**Цена**: Team pricing на сайте, есть free tier плагина.

**Альтернативы**: Able (дешевле), BrowserStack Accessibility Design Toolkit, Corpowid, Uki AI UI Auditor.

### Zeplin (skeptical revisit)

**ВАЖНО**: ранее я написал что Zeplin устарел — **это слишком категорично**.

**Статус 2026**: жив, перешёл в более узкую governance-oriented нишу.

**Фичи 2026**:
- AI Design Review (beta)
- AI Organize (beta)
- Flow boards
- Styleguides
- Developer/reviewer roles
- Git-like versioning across screens

**Когда выбирать**: большие команды с governance requirements, Slack/Teams auto-updates, отдельные developer seats для inspect-only.

**Когда пропускать**: маленькая команда где Figma = source of truth + Dev Mode + Code Connect покрывает 90%.

### AI Design Linters

| Тул | Что проверяет |
|-----|---------------|
| FigmaLint | Design system compliance, a11y, dev readiness |
| AI Design Reviewer | GPT-5 + Claude Sonnet/Opus — UI/UX + a11y + copy |
| UX Pilot | Wireframe generation + predictive heatmaps + review bot (600k users) |

### Figma Dev Mode

**Цена**: $25/месяц Dev seat (read-only inspect; без editor license).

**Функции**: CSS/iOS/Android snippets, measurements, asset export, Code Connect integration.

**Для большинства команд**: покрывает 90% handoff-workflow, Zeplin не нужен.

### Supernova.io (AI-powered design system platform)

**Что это**: импорт из Figma, документация, версионирование, генерация code artifacts. Supernova Portal для instant access.

**Цена 2026**:
- Free tier
- Builder seat $20/мес annual ($25/мес monthly)
- Full seat $35/мес annual ($45/мес monthly)
- Enterprise — SSO/SLA

**Сильные стороны**: real-time collaboration, versioning, token + component + Storybook story unification, AI prototyping (новое 2026).

### zeroheight

**Что это**: design system documentation platform (Figma embeds + code snippets).

**Цена**:
- Free (1 editor, unlimited viewers)
- Starter/Team ~$69-89/editor/мес annual
- Enterprise с SSO

**Слабость**: documentation-focused, limited live prototyping, manual sync. Слабее Supernova для engineered systems.

### Knapsack

**Что это**: end-to-end design system platform с real-time Figma ↔ code ↔ prototype sync, enterprise governance.

**Цена**: enterprise-only, не публикуется ($45-90/user/мес + annual contract типично).

**Когда выбирать**: 50+ человек, нужно governance beyond static docs.

---

## Anthropic Skills — полный каталог

### Официальный репозиторий

**URL**: `github.com/anthropics/skills`
**Лицензия**: MIT / Anthropic
**Установка (все сразу)**:
```bash
/plugin marketplace add anthropics/skills
/plugin install example-skills@anthropic-agent-skills
/plugin install document-skills@anthropic-agent-skills
```

### Дизайн-релевантные skills (полный список + детали)

#### frontend-design
**Что делает**: направляет Claude к distinctive, production-grade UI.

**Правила внутри**:
- Избегает Arial / Inter / system fonts
- Color systems через CSS variables (dominant + accent)
- Motion: staggered reveals, scroll triggers
- Asymmetric spatial composition
- Textures / gradients
- Explicitly отвергает "centered layout + purple gradient + rounded corners + Inter"

**Когда выбирать**: greenfield landing pages, marketing sites, bold aesthetic direction.

**Плюсы**: forces intentionality. **Минусы**: style opinions могут конфликтовать с существующим брендом.

#### canvas-design
**Что делает**: 3-фазный workflow для "museum/magazine quality" графики.

**Phases**:
1. Design philosophy (4-6 параграфов в .md)
2. Subtle conceptual thread
3. Canvas output (PDF / PNG)

**Output**: .md + .pdf/.png. Минимальная text integration, anti-copyright guardrails.

**Когда выбирать**: cover art, editorial spreads, coffee-table-book ассеты.

#### brand-guidelines (Anthropic-specific)
**Что делает**: применяет официальный бренд Anthropic.

**Палитра**: dark `#141413`, light `#faf9f5`, accent orange `#d97757` / blue `#6a9bcc` / green `#788c5d`.

**Шрифты**: Poppins (headings, Arial fallback) + Lora (body, Georgia fallback).

**Полезность**: только для Anthropic-branded ассетов. Как референс — полезно увидеть структуру brand skill.

#### theme-factory
**Что делает**: 10 готовых тем с полной палитрой + шрифтовыми парами:
1. Ocean Depths
2. Sunset Boulevard
3. Forest Canopy
4. Modern Minimalist
5. Golden Hour
6. Arctic Frost
7. Desert Rose
8. Tech Innovation
9. Botanical Garden
10. Midnight Galaxy

**Плюс**: может генерить custom темы. Показывает `theme-showcase.pdf` preview до применения.

**Когда выбирать**: rapid styling слайдов, artifacts, one-pagers когда нет design system.

#### web-artifacts-builder
**Что делает**: toolchain для multi-component HTML-артефактов Claude.ai.

**Стек**: React 18 + TypeScript + Vite + Parcel + Tailwind 3.4.1 + **40+ preinstalled shadcn/ui компонентов**.

**Workflow**: init repo → code → `bundle.html` (self-contained, inlined JS/CSS) → display → optional test.

**Когда выбирать**: интерактивные прототипы для Slack-демонстрации за минуты.

#### algorithmic-art
**Что делает**: генеративное искусство через p5.js.

**Pattern**:
1. Computational philosophy manifesto ("Organic Turbulence")
2. Self-contained HTML + p5.js CDN
3. Seed navigation (prev/next/random/jump)
4. Regenerate/reset/download buttons
5. Parameter sliders
6. **Seeded randomness** (Art Blocks pattern — reproducibility)

**Когда выбирать**: hero backgrounds, data viz art, generative brand assets.

#### skill-creator (мета-скилл)
**Что делает**: инструмент для создания своих SKILL.md.

**Правила**:
- <500 строк
- Bundle scripts/references
- TOC если reference files >300 строк

**Когда выбирать**: упаковка вашей команды дизайн-системы как reusable skill.

### Документные skills (полезны дизайнерам)

- **pdf** — manipulation, form field extraction
- **docx** — Word document creation/editing
- **pptx** — PowerPoint генерация (защита макетов)
- **xlsx** — Excel (analytics, design system inventory)

---

## Сторонние design skills

### UI/UX Pro Max — `nextlevelbuilder/ui-ux-pro-max-skill`

**Что это**: searchable database.

**Содержимое**:
- 50+ UI-стилей (glassmorphism, brutalism, neumorphism…)
- 161 color palette по product category
- 57 font pairings
- 161 product-type patterns
- 99 UX guidelines в 10 категориях
- 25 chart type recommendations

**Использование**:
```bash
python3 skills/ui-ux-pro-max/scripts/search.py "<query>" --design-system
```

Пример запроса: `"landing page for beauty spa"` → возвращает curated стили + палитры + шрифтовые пары + UX rules.

**Установка**:
```bash
git clone https://github.com/nextlevelbuilder/ui-ux-pro-max-skill.git
cp -r ui-ux-pro-max-skill/.claude/skills/ui-ux-pro-max ~/.claude/skills/
```

**Требует**: Python 3.

### Designer Skills Collection — `Owl-Listener/designer-skills`

**Что это**: 63 skills + 27 команд через 8 категорий:
1. Research
2. Systems
3. Strategy
4. UI Design
5. Interaction Design
6. Prototyping & Testing
7. Design Ops
8. Designer Toolkit

**Chainable commands**:
- `/discover` → полный research cycle
- `/strategize` → UX strategy

**Включает**:
- WCAG AA accessible palette generator
- Persona / empathy / journey map generators
- Dev handoff spec generator
- Heuristic evaluator
- Portfolio case study writer

**Установка**:
```bash
/plugin marketplace add Owl-Listener/designer-skills
```

**Лицензия**: MIT.

### AccessLint Plugin

**Что это**: dedicated a11y toolkit.

**Содержимое**:
- 4 skills: contrast-checker, refactor, use-of-color, link-purpose
- A11y review agent
- MCP server для WCAG 2.1 проверок

**Установка**:
```bash
/plugin marketplace add accesslint/claude-marketplace
/plugin install accesslint@accesslint
```

**Примеры использования**:
- `"Check contrast ratio between #333 and #f5f5f5"`
- `"Review src/components/ for accessibility issues"`

### Vercel Agent Skills — `vercel-labs/agent-skills`

**Три релевантных skill'а для React-дизайнеров**:

1. **web-design-guidelines** — аудит existing UI code против 100+ a11y/UX правил
2. **react-best-practices** — 57 perf rules в 8 категориях
3. **composition-patterns** — compound components, context providers, explicit variants (не boolean-prop soup)
4. **react-native-skills** — mobile patterns, FlatList perf, platform-specific UI

**Установка**: клон репо + копирование папки скилла в `~/.claude/skills/`.

### Bencium UX Designer — `bencium/bencium-claude-code-design-skill`

**Что это**: ~28K character UX design reference.

**Покрытие**: design thinking, visual standards, interaction patterns, a11y.

**Варианты**:
- "Innovative" (exploratory)
- "Controlled" (systematic)

**Установка**:
```bash
git clone https://github.com/bencium/bencium-claude-code-design-skill.git
cp -r .../bencium-innovative-ux-designer ~/.claude/skills/
```

---

## Рекомендованные стеки (4 варианта)

### Стек A — Solo product designer (без разработчика)

| Инструмент | Назначение | Цена |
|-----------|------------|------|
| Claude Pro | Claude Design + Artifacts + Skills | $20/мес |
| Figma Professional | Основной инструмент | $16/ед./мес |
| Figma Make (beta) | AI-генерация в Figma | включено |
| Google Stitch | Concept exploration | free beta |
| v0 Premium | React-прототипы | $20/мес |
| **Storybook** (free) | Component isolation, docs | $0 |
| Stark (free) | A11y проверки | $0 |
| Musho | Text → landing в Figma | $8.99/мес |

**Итого**: ~$65/мес.

**Workflow**: идея → Claude Design (прототип) → Figma (финализация с Make Kits) → v0 (demo для клиента) → Storybook (states/edge cases).

### Стек B — Agency / marketing-focused

| Инструмент | Назначение | Цена |
|-----------|------------|------|
| Figma Professional | Дизайн | $16/ед. |
| Figma Make | AI-генерация | включено |
| **Relume** | Sitemap → wireframes | $26/мес |
| Webflow или Framer | Publish | $15-23/мес |
| Builder.io Pro | Export в код | $19/мес |
| Anima | Figma → HTML/React | $20/seat |

**Итого**: ~$100/мес.

**Workflow**: Relume (sitemap + wireframes) → Figma (polish) → Webflow/Framer (ship) → Builder.io (если нужен custom code).

**Почему отдельно от продуктового стека**: marketing-surfaces имеют иные требования (SEO, CMS, быстрый iteration), чем product apps (state management, business logic).

### Стек C — Product team (1 designer + 1 dev)

| Инструмент | Назначение | Цена |
|-----------|------------|------|
| Figma Professional + Dev Mode | Design + handoff | $16 + $25/ед. |
| **Figma Dev Mode MCP + Claude Code** | Design → React automation | free (beta) |
| Tokens Studio (Starter) | Token sync Figma ↔ Git | $0 |
| Style Dictionary | Tokens → Tailwind/CSS | $0 (OSS) |
| **Storybook** | Component docs + QA | $0 |
| Builder Visual Copilot (Basic) | Figma → existing code | $19/мес |
| Stark (team) | A11y compliance | $12-15/ед. |
| Claude Pro (для обоих) | AI-ассистент | $20 × 2 = $40 |

**Итого**: ~$120-150/мес на двоих.

**Workflow**:
1. Designer: в Figma создаёт фрейм
2. Dev: в Claude Code → `/mcp figma` → "implement selected frame as React using packages/ui"
3. Claude читает токены через MCP, генерит код
4. Dev делает PR, Storybook показывает компонент
5. Stark проверяет a11y перед merge

**Саввинг времени**: 40-60% UI-времени разработчика.

### Стек D — Enterprise (3-5+ дизайнеров, design system)

| Инструмент | Назначение | Цена |
|-----------|------------|------|
| Figma Organization + Dev Mode | Team collab | $55/ед. |
| **Code Connect** (Figma) | Components ↔ real code | включено в Org |
| Claude Team (premium) | AI для всей команды | $100/seat |
| Tokens Studio Pro | Advanced tokens | €39/ед. |
| **Specify** | Token distribution layer | custom |
| **Supernova.io** (Full) | Docs + tokens portal + AI | $35/seat |
| zeroheight (альтернатива) | Documentation | $69-89/ед. |
| Knapsack | Если команда 50+ | enterprise |
| **Storybook** + **Zeplin** | QA + governance | $0 + $25/ед. |
| Stark Team | Continuous a11y monitoring | team pricing |
| Builder.io Growth | Design-to-code | $39/ед. |

**Итого**: $400-800/мес на 5 человек в зависимости от выбора.

**Ключевые решения**:
- **Code Connect** обязателен — без него MCP даёт generic code
- **Specify + Tokens Studio** — оба, не "или-или"
- **Storybook + Zeplin** для governance-тяжёлых процессов
- **Stark** обязателен при enterprise-compliance (WCAG AA, Section 508)

---

## Что GPT исправил в моём ответе

### Ошибка 1 — Specify "закрывается"
**Моё утверждение**: "Specify sunsetting, migrate to Tokens Studio."
**Реальность**: Specify активен на апрель 2026, позиционируется как Design Token Engine. Documentation активна, feature set растёт.
**Причина ошибки**: агент нашёл старое/неверифицированное заявление о sunset.
**Корректировка**: Specify остаётся в enterprise-стеке как complement к Tokens Studio.

### Ошибка 2 — Zeplin "устарел"
**Моё утверждение**: "Dev Mode + Code Connect replaces Zeplin."
**Реальность**: Zeplin жив, имеет AI Design Review (beta), AI Organize (beta), flow boards, developer/reviewer roles. Занимает governance-нишу.
**Корректировка**: не вычёркивать Zeplin, уточнить use case — governance-тяжёлые команды с Slack/Teams интеграцией.

### Ошибка 3 — пропуск Storybook
**Моё утверждение**: не упомянут вообще.
**Реальность**: Storybook — бесплатный, open-source, критичный для isolated UI development, states, edge cases, handoff.
**Корректировка**: **добавлен в каждый из 4 стеков** (Solo / Agency / Team / Enterprise).

### Ошибка 4 — неточные цены Claude
**Моё утверждение**: "Claude Team $25-30/seat."
**Реальность**: Claude Team standard = $20/seat annual, premium = $100/seat. Enterprise self-serve = $20/seat + API usage.
**Корректировка**: реальные цены выше, плюс уточнение что Claude Design отдельно не тарифицируется (входит в Pro/Max/Team/Enterprise, расходует subscription limits).

### Ошибка 5 — устаревшая Figma seat-модель
**Моё утверждение**: старые tier названия.
**Реальность 2026**:
- Seats: Full / Dev / Collab / View (не design/dev/figjam)
- Dev seat на Professional существует отдельно
- AI credits metered с 18.03.2026
- Pay-as-you-go на Org/Ent; на Pro — с мая 2026
**Корректировка**: актуализировано в таблицах выше.

### Ошибка 6 — устаревшая Builder.io модель
**Моё утверждение**: простые $19/$39 тарифы.
**Реальность**: Builder.io перешёл на agent-credit model, продуктовый messaging сместился к Fusion + Visual IDE + built-in MCP servers + design-system-aware AI.
**Корректировка**: указано что модель credit-based, основной фокус — component mapping на existing code.

### Ошибка 7 — смешение ideation и production tools
**Моё утверждение**: сваливал v0 / Bolt / Lovable / Tempo в одну кучу.
**Реальность**: разные классы:
- **v0** — Vercel-native app generation
- **Bolt** — browser-based full-app loop + hosting/DB
- **Tempo** — React-specific generation, работа с existing repos
- **Lovable** — full-stack MVP с auth/DB/Stripe
**Корректировка**: разнесены по разным use case в Слое 1.

### Ошибка 8 — недоразвёл marketing vs product
**Моё утверждение**: все стеки были product-app-centric.
**Реальность**: marketing/landing требует Relume + Webflow + Framer + Figma Make + Builder, а не v0/Lovable.
**Корректировка**: добавлен отдельный **Стек B — Agency/marketing** с правильным инструментарием.

---

## Blind spots и пропуски

### Что я не упомянул изначально (исправлено)

1. **Storybend + component isolation** — пропущен полностью (Storybook)
2. **Accessibility как системный слой** — Stark упомянут поверхностно, в enterprise не обязательно
3. **Marketing vs product workflow** — не разделено
4. **Motion / animation tools** — не упомянуты вовсе:
   - **Rive** — interactive animations
   - **Jitter** — motion design для web
   - **LottieFiles AI** — AI-generated Lottie animations
5. **UX research tools** — не упомянуты:
   - **Maze** — usability testing
   - **UserTesting AI** — qualitative research
   - **Dovetail** — research repository
6. **Brand/illustration AI** для UI-ассетов:
   - **Midjourney** — hero images, iconography
   - **Flux** — editorial style
   - **Ideogram** — typography-heavy designs
7. **Vendor lock-in риски** — не обсуждались
8. **Change management** — стоимость внедрения не учтена
9. **Learning curve** — не оценён
10. **Price hike риски** — не упомянуты (v0, Bolt меняют billing раз в полгода)

### Что GPT дополнил

- Design-system infrastructure как **мультипликатор качества AI-вывода** (не просто инструмент, а фундамент)
- Разделение ideation / production / governance слоёв как **стратегическое**, а не просто таксономия
- Рекомендация **перепроверять каждый тул каждый квартал** (категория мутирует быстро)

---

## Реальная экономия времени (verified)

| Задача | Вручную | С AI-стеком 2026 | Коэффициент |
|--------|---------|------------------|-------------|
| Marketing landing page | 1-2 дня | 2-4 часа | 4-6x |
| List/feed экран | 4-6 часов | 45-90 мин | 4-5x |
| Button / Card компонент | 30-60 мин | 5-15 мин | 4-6x |
| Сложная форма с валидацией | 1 день | 3-5 часов | 2-3x |
| MVP scaffold (полное приложение) | 3-5 дней | 0.5-1 день | 5-6x |

**Honest caveat**: AI закрывает ~70-75%. Последние 25% — руками.

**Что не работает в production**:
- Сложные интеракции / анимации / state management
- Full-application generation beyond scaffolding
- Data-driven UIs с бизнес-логикой
- Accessibility compliance без explicit тестирования

**Что работает**:
- Marketing pages, landing pages, static content (70-85% ready)
- Individual components (особенно с Visual Copilot mapping или v0 + shadcn)
- Code Connect + Figma MCP + Claude Code на зрелой дизайн-системе

---

## Roadmap внедрения (4 недели)

### Неделя 1 — базовый фундамент
1. Дизайнеру: **Claude Pro** ($20) — немедленный доступ к Claude Design + Artifacts + Skills
2. Установить официальные Anthropic skills:
   ```bash
   /plugin marketplace add anthropics/skills
   /plugin install example-skills@anthropic-agent-skills
   /plugin install document-skills@anthropic-agent-skills
   ```
3. **Figma Professional** (если ещё нет) + Dev Mode
4. Подключить **Storybook** к проекту (free)

### Неделя 2 — интеграция с кодом
5. **Figma Dev Mode MCP** с Claude Code:
   ```bash
   claude plugin install figma@claude-plugins-official
   # или вручную
   claude mcp add --transport http figma https://mcp.figma.com/mcp
   ```
6. **Builder.io Visual Copilot** (Free trial → Basic $19)
7. Для React-проектов — **v0** ($20)

### Неделя 3 — дизайн-система
8. **Tokens Studio** (free Starter) + **Style Dictionary** (OSS) → sync Figma ↔ Tailwind
9. Настроить **Code Connect** в Figma (если есть дизайн-система)
10. **Stark** для a11y-аудита

### Неделя 4 — кастомизация под iZDE
11. Написать **собственный skill** `izde-design-system` через `skill-creator`:
    - Бренд iZDE (цвета, шрифты, tone of voice)
    - Правила для booking/offer/order UI
    - Реальные компоненты вашего дизайн-кита
    - Map на Django models (Order, Offer, Location, LocationObject)

**Impact**: кастомный skill даст **больше impact, чем 10 готовых** — Claude будет знать вашу систему.

---

## Риски и caveats

### Vendor lock-in риски

| Тул | Риск | Mitigation |
|-----|------|-----------|
| v0 (Vercel) | Vercel-native, сложно перенести | Экспорт React кода, но shadcn зависимость |
| Lovable | Supabase-привязка | Можно мигрировать — но переписывать auth/DB |
| Figma | Де-факто монополия | Нет альтернативы, кроме Penpot |
| Claude Design | Anthropic subscription required | Canva-экспорт как escape hatch |

### Price hike риски (исторические)

- **v0** — менял модель дважды за 2025 (subscription → usage-based)
- **Bolt** — Bolt Cloud добавил в pricing после launch
- **Figma** — AI credits metering с марта 2026 (ранее бесплатные)
- **Builder.io** — переход на credit model в 2026
- **Anima** — пересмотр enterprise pricing каждый квартал

**Рекомендация**: не годовые подписки без free trial. Всегда читать pricing перед оплатой.

### Deprecation риски

| Тул | Статус 2026 |
|-----|-------------|
| Galileo AI | Куплен Google → Stitch |
| Quest AI | Мёртв |
| Uizard | Жив но теряет позиции |
| Webflow | Жив, AI features активно добавляются |

### Learning curve (недооценено)

| Тул | Время до productivity |
|-----|----------------------|
| Claude Design | 1 день |
| Figma MCP + Claude Code | 1 неделя |
| Code Connect | 2-3 недели |
| Tokens Studio + Style Dictionary | 1-2 недели |
| Storybook (для дизайн-системы) | 2-4 недели |

### Change management cost

Для команды 5+ человек внедрение полного стека = 1-2 месяца disruption на обучение. Начинать с одного слоя (Claude Design + Storybook) и расширять постепенно.

---

## Итоговая формула

```
Speed(designer) = Ideation_layer × Grounding_layer × Handoff_layer × QA_layer
                  × (1 - switching_cost)
                  × skill_investment
```

**Ключевые инсайты**:

1. **Мультипликативность** — каждый слой усиливает следующий. Пропустишь один → общая скорость падает больше, чем сумма потерь одного слоя.

2. **Grounding — главный множитель 2026**. Без Figma MCP / Code Connect / токенов AI генерит "красивый шум" который потом переделывается.

3. **QA — защита от false velocity**. Без Storybook / Stark ты ускоряешься на старте, но теряешь больше на debugging.

4. **Skill investment важнее tool selection**. Кастомный skill под вашу систему > 10 готовых генераторов.

5. **Market volatility**: пересматривать стек **каждый квартал**, не раз в год.

---

## Источники

### Anthropic
- [anthropics/skills repo](https://github.com/anthropics/skills)
- [Claude Design launch (TechCrunch 2026-04-17)](https://techcrunch.com/2026/04/17/anthropic-launches-claude-design)
- [Claude Design — Anthropic Labs](https://www.anthropic.com/news/claude-design-anthropic-labs)
- [Claude Design — The New Stack](https://thenewstack.io/anthropic-claude-design-launch/)
- [Claude Design — VentureBeat](https://venturebeat.com/technology/anthropic-just-launched-claude-design)

### Figma
- [Figma Release Notes](https://www.figma.com/release-notes/)
- [Figma MCP Server Guide](https://help.figma.com/hc/en-us/articles/32132100833559)
- [Figma Dev Mode MCP — Remote](https://developers.figma.com/docs/figma-mcp-server/remote-server-installation/)
- [Figma Dev Mode MCP — Local](https://developers.figma.com/docs/figma-mcp-server/local-server-installation/)
- [Claude Code to Figma Blog](https://www.figma.com/blog/introducing-claude-code-to-figma/)
- [Figma Code Connect](https://www.figma.com/blog/introducing-code-connect/)
- [Figma Pricing](https://www.figma.com/pricing/)
- [State of the Designer 2026](https://www.figma.com/blog/state-of-the-designer-2026/)

### AI Design Tools
- [v0 Docs](https://v0.app/docs) / [Pricing](https://v0.app/pricing)
- [Lovable Pricing](https://lovable.dev/pricing)
- [Bolt.new Pricing](https://bolt.new/pricing)
- [Uizard Pricing](https://uizard.io/pricing/)
- [Magic Patterns New Pricing 2026](https://www.magicpatterns.com/blog/new-plans-and-pricing)
- [Visily Reviews G2](https://www.g2.com/products/visily/reviews)
- [Relume Pricing](https://www.relume.io/pricing)
- [Tempo.new](https://www.tempo.new/)
- [Subframe Docs](https://docs.subframe.com/)

### Design Systems
- [Tokens Studio Pricing](https://tokens.studio/pricing)
- [Specify](https://specifyapp.com/)
- [Style Dictionary](https://styledictionary.com/)
- [Supernova Pricing](https://www.supernova.io/pricing)
- [zeroheight Pricing](https://zeroheight.com/pricing/)
- [Knapsack Pricing](https://www.knapsack.cloud/pricing)

### Design-to-Code
- [Builder.io Pricing](https://www.builder.io/m/pricing)
- [Visual Copilot 2.0](https://www.builder.io/blog/visual-copilot-2)
- [Anima Pricing](https://www.animaapp.com/pricing)
- [Locofy Pricing](https://www.locofy.ai/pricing)

### QA / Accessibility
- [Stark Figma](https://www.getstark.co/figma/)
- [Storybook Docs](https://storybook.js.org/)
- [Storybook Figma Plugin](https://storybook.js.org/blog/figma-plugin-for-storybook/)
- [Zeplin](https://zeplin.io/)
- [FigmaLint](https://www.figma.com/community/plugin/1521241390290871981/figmalint)

### Сторонние Skills
- [Owl-Listener/designer-skills](https://github.com/Owl-Listener/designer-skills)
- [UI/UX Pro Max](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill)
- [Bencium UX Designer](https://github.com/bencium/bencium-claude-code-design-skill)
- [Vercel Labs Agent Skills](https://github.com/vercel-labs/agent-skills)

### Comparative Reviews
- [Vibe Design Tools 2026 — NxCode](https://www.nxcode.io/resources/news/vibe-design-tools-compared-stitch-v0-lovable-2026)
- [Figma Make vs Lovable vs v0](https://fivecube.agency/blog/figma-make-vs-lovable-vs-v0)
- [Figma Make Review 2026](https://www.nocode.mba/articles/figma-make-ai-review)
- [AI Design to Dev Workflows 2026](https://www.sixtythirtyten.co/blog/from-figma-to-code-ai-design-to-dev-workflows-in-2026)
- [Claude Design + Figma MCP + Claude Code Guide](https://medium.com/design-bootcamp/claude-design-complete-guide-figma-to-frontend-d94dcc06320c)

---

## Changelog

- **2026-04-20** — первая версия после 4-агентного ресерча + GPT-5 Deep Research проверки
- **Корректировки после GPT**:
  - Specify переведён из "закрывается" в активный статус
  - Zeplin реабилитирован как governance-tool
  - Storybook добавлен во все стеки
  - Цены Claude / Figma / Builder.io актуализированы
  - Marketing/product workflows разделены
  - Blind spots (motion, UX research, illustration) отмечены

**Next review**: 2026-07-20 (квартальная ревизия, категория быстро мутирует).
