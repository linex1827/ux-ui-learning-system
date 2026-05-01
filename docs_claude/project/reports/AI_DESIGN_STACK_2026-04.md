# AI-Design Stack 2026-04 — Action Plan

> **Синтез 3 research-агентов:** Claude Skills ecosystem + Claude products + outside (Google Design, v0, Stitch, Figma AI).
> **Цель:** конкретный стек и workflow для backend-dev → middle/senior Design Engineer через 10 недель с AI-ускорением.
> **Дата:** 2026-04-20. Источники в Appendix.

---

## TL;DR

**Стек из 5 инструментов (не 20):**
1. **Figma Pro** ($16/мес) — базовый canvas + Figma Make
2. **Claude Pro** ($17/мес annual) — Claude Code + Cowork + Design preview + все Skills/plugins
3. **v0 Premium** ($20/мес, с недели 7) — production React код
4. **Google Stitch** (бесплатно, beta) — ideation 5-экранных flow
5. **Mobbin** ($25/мес) — реальные UI паттерны для копирования

**Старт: $58/мес, полный: ~$78/мес.** Итого за 10 недель ≈ $200–250.

**Главный инсайт:** Claude Design читает твой codebase → автоматически извлекает design-system. Это **уникальная ниша**, которую не может ни Figma Make, ни v0, ни Stitch. Для backend-dev это killer feature.

**Честный предел ускорения:** AI даёт x2–3 в неделях 5–10 (генерация, итерации, handoff). В неделях 1–4 — x1.1 в лучшем случае (foundation строится руками, не промптами). Не торопиться с AI.

---

## 1. Карта инструментов по задаче

### Таблица «задача → инструмент»

| Задача | Выбор №1 | Когда |
|--------|----------|-------|
| Canvas для ежедневной работы | **Figma Pro** | с недели 1 |
| Первый набросок 5 экранов | **Google Stitch** (free) | с недели 7 |
| Production React/Next.js код | **v0 Premium** | с недели 7 |
| Прототип из существующего кода | **Claude Design** | с недели 7 |
| Design system extraction из codebase | **Claude Design** | с недели 9 |
| Figma → код, код → Figma loop | **Claude Code + Figma MCP** | с недели 7 |
| Референсы и паттерны | **Mobbin** | с недели 1, daily |
| Marketing-сайт (если пригодится) | Relume | optional |
| Hand-sketch → digital | Uizard Wireframe Scanner | optional, workshop |

### Что ИГНОРИРОВАТЬ (не тратить время)

| Инструмент | Почему мимо |
|-----------|-------------|
| **openclaw.ai** | Не Claude. Автор ушёл в OpenAI. Отношения к дизайну нет. |
| **Galileo AI** | Больше не существует — куплен Google, превратился в Stitch. |
| **claude-skills.org** | SEO-каталог третьей стороны. Инвентарь на `github.com/anthropics/skills` и `platform.claude.com/docs`. |
| **UX Pilot как основа workflow** | Перекрывается Figma Make + Stitch. Нишевый, не тратить $. |
| **Uizard вне ideation** | Screenshot Scanner полезен раз в квартал. Не daily. |
| **AWS/Terraform/security MCP** | DevOps территория. Для дизайнера — overkill. |
| **Claude Max $100/мес** | В первые 4 недели лимиты Pro достаточны. Апгрейд **только** если упрёшься в Claude Design usage caps. |
| **Команды в сторонних туториалах типа `@anthropic-ai/mcp-figma`** | Галлюцинации блогов. Проверять через официальные docs. |

---

## 2. Essential Skills (github.com/anthropics/skills)

Клонировать один раз, слинковать в `~/.claude/skills/`.

```bash
git clone https://github.com/anthropics/skills ~/anthropic-skills
mkdir -p ~/.claude/skills
ln -s ~/anthropic-skills/skills/frontend-design ~/.claude/skills/frontend-design
ln -s ~/anthropic-skills/skills/web-artifacts-builder ~/.claude/skills/web-artifacts-builder
ln -s ~/anthropic-skills/skills/webapp-testing ~/.claude/skills/webapp-testing
ln -s ~/anthropic-skills/skills/brand-guidelines ~/.claude/skills/brand-guidelines
ln -s ~/anthropic-skills/skills/theme-factory ~/.claude/skills/theme-factory
```

| Skill | Что даёт | Когда читать |
|-------|----------|--------------|
| **frontend-design** | Антиманифест AI-slop: запрет Inter, фиолетовых градиентов, cookie-cutter layouts. **Главный skill-документ для дизайн-мышления.** | Неделя 1, прочитать как эссе |
| **web-artifacts-builder** | React 18 + TS + Vite + Tailwind + shadcn/ui генерация | Недели 7–10 |
| **webapp-testing** | Playwright тесты + скриншоты | Недели 8–10 |
| **brand-guidelines** | Шаблон для собственного brand-guidelines (Anthropic как пример) | Неделя 9, когда строишь свой DS |
| **theme-factory** | 10 пресетных тем — изучить структуру design tokens | Неделя 5–6 |

**Остальные 12 скиллов** (docx, pdf, pptx, xlsx, internal-comms, slack-gif-creator, etc.) — не core для дизайнера. Пропустить.

---

## 3. Essential MCP servers

```bash
# Figma MCP (требует минимум Dev-seat на Figma Pro)
claude mcp add --transport http figma https://mcp.figma.com/mcp
# После: /mcp → Authenticate (OAuth)

# Playwright MCP — для a11y ARIA-tree + скриншотов
claude mcp add playwright -- npx -y @playwright/mcp

# Context7 MCP — свежие docs 50+ библиотек
claude mcp add context7 -- npx -y @upstash/context7-mcp

# a11y-mcp (community axe-core) — WCAG аудит бесплатно
# git clone github.com/priyankark/a11y-mcp → настроить как local MCP
```

**Обязательно:** Figma MCP + Playwright MCP.
**Желательно:** Context7 + a11y-mcp.
**Skip:** Deque axe paid ($$$), если нет корпоративной подписки.

---

## 4. Essential Claude plugins

Через Claude Code: `/plugin install <name>@claude-plugins-official`

| Plugin | Use case | Priority |
|--------|----------|----------|
| **figma** | `/implement-design`, `/create-design-system-rules`, `/code-connect-components` | MUST |
| **frontend-design** | Production-grade фронт без AI-slop эстетики (564k installs) | MUST |
| **design** | Design critique, UX writing, a11y audit, dev handoff. Anthropic Verified. | MUST |
| **playwright** | Browser automation для визуального regression | HIGH |
| **chrome-devtools** | Audit живого продакшна | HIGH |
| **playground** | Интерактивные HTML-прототипы с visual controls | MEDIUM |
| **context7** | Live docs lookup (Figma API, WCAG, MDN) | MEDIUM |
| **posthog** | Analytics + A/B для data-driven UX решений | LOW (когда есть реальный продукт) |
| **linear / slack / jira** | Workflow без switching контекста | LOW (когда в команде) |

---

## 5. Intégration в LEARNING_PATH по неделям

### Недели 1–2: Visual Fundamentals — **AI почти не нужен**

**Цель:** перестать делать страшные интерфейсы. **Руки, не промпты.**

- Figma Pro — **только** Figma. Не Figma Make.
- Mobbin daily 20–30 мин.
- Refactoring UI книга + видео.
- Перерисовать 10 кнопок + 10 форм руками с реальных приложений.

**AI допускается:** Claude Code для анализа `frontend-design` skill — прочитать как эссе о том, что такое не-AI-slop дизайн. Это **концептуальный** use, не генеративный.

**Запрещено:** Figma Make, v0, Stitch для первых дизайнов. Кривая рука > кривой промпт. Foundation строится репликацией.

**Реальный speed-up от AI:** x1.0–1.1 (только ссылочное чтение).

---

### Недели 3–4: Typography / Color / Layout — **AI как референс**

**Цель:** осознанная работа с типографикой и цветом.

- Mobbin + [fontpair.co](https://fontpair.co/) daily.
- 5 color palette под 5 brand-характеров (руками).
- 10 вариантов hero — только типографика + space.

**AI integration:**
- Claude Code с `frontend-design` skill — **критикует** твои работы (не генерирует). Prompt: «Вот screenshot моего hero. Примени принципы frontend-design skill. Какие 5 проблем?»
- **Первые попытки** Stitch (бесплатно): сгенерировать 3 landing, скопировать что нравится **руками** в Figma. Не экспортировать чужой код.

**Запрещено:** использовать AI-output как финальный. Только как reference.

**Реальный speed-up от AI:** x1.2–1.5.

---

### Недели 5–6: Design Systems — **AI становится полезным**

**Цель:** мини design-system + проект на ней.

- Material Design 3 Foundations (tokens уровни primitive / semantic / component).
- Material Theme Builder — поиграть.
- shadcn/ui docs — как построен typical component set.
- Atomic Design (Brad Frost) главы 2.

**AI integration:**
- **Claude Skills** — слинковать `theme-factory`, изучить структуру tokens.
- **Claude Code + Figma MCP** — импортировать свои Figma Variables, сгенерировать component code под свой DS.
- **Figma Make** — подключить впервые. Сгенерировать 3 экрана dashboard на базе **своей** мини-DS, проверить consistency.
- **v0 (free tier 5 credits)** — попробовать один раз для ощущения production-кода.

**Workflow A (Figma → Code loop):**
```
Figma frame → /implement-design (Figma plugin) → React + Tailwind код
→ review в Claude Code → правки → /publish-to-figma → обновлённый canvas
```

**Реальный speed-up от AI:** x2.0.

---

### Недели 7–8: UX Flow + A11y + Full AI Integration — **AI на максимуме**

**Цель:** end-to-end flows + a11y + полный AI workflow.

- Don't Make Me Think (Krug) — целиком.
- Nielsen 10 Heuristics.
- A11y Project checklist.
- WCAG 2.1 AA + 2.2 новое.

**AI integration:**
- **Claude Design** (Anthropic Labs) — **главный инструмент этой фазы**. Research preview. Скормить свой backend codebase → автоматический design system → прототипы 5–7 экранов.
- **Google Stitch** — параллельно делать идеации 3–5 вариантов flow, чтобы не зацикливаться.
- **Playwright MCP + a11y-mcp** — автоматический WCAG аудит своих прототипов.

**Workflow B (A11y audit pipeline):**
```
Prompt в Claude Code: «Прогони Playwright по моим 5 экранам,
сделай axe-core WCAG 2.2 AA аудит, создай Markdown отчёт
с violations по приоритету + before/after скриншоты».
```

**Workflow C (Design review с sub-agents):**
```
Main agent → 3 sub-agents параллельно:
  1. frontend-design skill → критика на AI-slop
  2. a11y-mcp → WCAG compliance
  3. Context7 MCP → consistency с tailwind/shadcn docs
→ Main aggregate → структурированный review
```

**Реальный speed-up от AI:** x3.0. Ручной 2-week review → 3 дня с AI.

---

### Недели 9–10: Capstone — **Design Engineer mindset**

**Цель:** полный продукт-портфолио + case study.

**AI integration:**
- **Claude Design** — discovery + прототипирование.
- **v0 Premium** — конвертация финальных экранов в production React.
- **Cursor + Figma MCP** — финальный bridge для production-кода.
- **Claude Code** с кастомным Skill `my-design-system` (созданным на неделях 5–6) — применяется везде автоматически.
- **Playwright + a11y-mcp** — финальный audit перед публикацией.

**Workflow D (Capstone pipeline):**
```
День 1: Brief + competitive research (Firecrawl MCP + Mobbin)
День 2: IA + flows (FigJam + Claude Code ideation)
Дни 3–4: Wireframes (Stitch → Figma копирование)
Дни 5–7: Hi-fi (Figma + Claude Design + своя DS)
День 8: Prototype (Figma + v0 для кода)
День 9: Review (Claude Design critique + Playwright a11y + ADPList external)
День 10: Case study 1500 слов (Claude Code как редактор)
```

**Реальный speed-up от AI:** x3–4. Обычный capstone у дизайнера — 3–4 недели. С AI — 10 дней.

---

## 6. Три killer workflow'а (memorize)

### Workflow #1 — Design System extraction (недели 9–10)

**Ценность:** уникальная фича Claude Design. Никто другой так не умеет.

```
1. Открыть Claude Design (claude.ai/design, Pro+ required)
2. Onboarding: указать свой backend-репо + существующие дизайн-файлы
3. Claude читает код → извлекает:
   - Цвета из CSS variables / theme files
   - Шрифты из imports / package.json
   - Компонентные паттерны (если React/Vue)
4. Получаешь auto-generated design system
5. Применяется ко всем следующим промптам автоматически
```

**Для backend-dev с 10 лет кода:** у тебя уже ЕСТЬ накопленные system-паттерны в коде. AI вытягивает их — ты получаешь design system «бесплатно». Кнопочный дизайнер так не может.

### Workflow #2 — Bidirectional Figma ↔ Code loop (недели 7–10)

**Ценность:** eliminates handoff friction полностью.

```
1. Дизайнер правит компонент в Figma
2. `/implement-design <figma-url>` в Claude Code → React код апдейтится
3. Production deploy (v0 или свой build)
4. Исправления в коде (bug fix, a11y)
5. `/publish-to-figma <component>` → Figma layers апдейтятся
6. Дизайнер видит live-продакшн рядом со своим новым вариантом
```

Это killer feature именно для Design Engineer роли. Senior IC без этого навыка — не senior в 2026.

### Workflow #3 — Parallel a11y + critique audit (недели 7–10)

**Ценность:** за 20 минут — то, что раньше было week of manual work.

```
Prompt: «Прогонись по 30 самым посещаемым страницам продукта
(pull из PostHog plugin), сделай parallel audit:
  - WCAG 2.2 AA через axe (a11y-mcp)
  - AI-slop detection через frontend-design skill
  - Consistency check с design-system через Context7 MCP
Создай Linear issue для каждой problem с severity по трафику.»
```

Запустить в Cowork как scheduled task раз в неделю — получаешь automated design QA без ручной работы.

---

## 7. Финансовая математика

### Стартовый стек (недели 1–6)

| Item | Monthly | One-time |
|------|---------|----------|
| Figma Pro | $16 | — |
| Claude Pro (annual) | $17 | — |
| Mobbin | $25 | — |
| Refactoring UI | — | $129 |
| **Subtotal** | **$58** | **$129** |

### Full stack (недели 7–10)

| Item | Monthly | One-time |
|------|---------|----------|
| + v0 Premium | $20 | — |
| + ADPList/freelance review | $50–100 / 2 недели | — |
| **Subtotal all** | **$78 + reviews** | $129 |

### Totals за 10 недель
- Subscriptions: ~$200 (2.5 мес × $78 + 1.5 мес × $58)
- Reviews: ~$200 (4 sessions × $50)
- Books/courses: $129 one-time
- **Grand total: ~$530**

### Что **не** покупать
- Claude Max $100/мес — НЕ нужен пока Pro не исчерпан
- Figma Org $55 — только для команд ≥5
- UX Pilot / Uizard — перекрывается free tools
- Deque Axe paid — бесплатный a11y-mcp покрывает 95%
- Designcode.io $240/год — optional, после 10 недель если захочешь углубиться

---

## 8. Setup checklist — первая неделя

Выполняется один раз. Потом только работать.

```bash
# 1. Figma Pro — оформить подписку
# → figma.com/pricing → Professional $16/mo
# → создать first design file
# → включить Dev Mode (обязательно для Figma MCP)

# 2. Claude Pro — оформить ($17/mo annual, $200 upfront)
# → claude.com/pricing → Pro

# 3. Claude Code install (если ещё нет)
# → уже есть, проверить: `claude --version`

# 4. Клонировать Anthropic Skills
git clone https://github.com/anthropics/skills ~/anthropic-skills
mkdir -p ~/.claude/skills
for skill in frontend-design web-artifacts-builder webapp-testing brand-guidelines theme-factory; do
  ln -s ~/anthropic-skills/skills/$skill ~/.claude/skills/$skill
done

# 5. Установить MCP servers
claude mcp add --transport http figma https://mcp.figma.com/mcp
# В Claude Code: /mcp → Authenticate figma (OAuth)

claude mcp add playwright -- npx -y @playwright/mcp
claude mcp add context7 -- npx -y @upstash/context7-mcp

# 6. Установить plugins (в Claude Code)
/plugin install figma@claude-plugins-official
/plugin install frontend-design@claude-plugins-official
/plugin install design@claude-plugins-official
/plugin install playwright@claude-plugins-official
/plugin install chrome-devtools@claude-plugins-official

# 7. Mobbin подписка → mobbin.com $25/mo
# 8. ADPList профиль → adplist.org (бесплатно, записаться на 1:1 через 2 недели)
# 9. Refactoring UI → refactoringui.com $129

# 10. Claude Cowork desktop app
# → claude.com/product/cowork → download for Mac
# → sign in
# → verify Claude Design access (research preview, Pro+)
# → open claude.ai/design in browser для ручной работы
```

**Время выполнения:** ~2 часа.

---

## 9. Red flags — когда AI ломает обучение

| Симптом | Причина | Лечение |
|---------|---------|---------|
| «Мой Stitch-output выглядит круто» в неделе 2 | AI покрывает отсутствие foundation | Выключить AI, вернуться к Mobbin + Figma руками |
| Не могу объяснить **почему** этот шрифт/цвет | Промптил вместо учил | Прочитать Refactoring UI гл. 4–5 |
| Figma Make генерирует за меня 80% | Stackholm syndrome | Недели 7+ допустимы; недели 1–4 — НЕТ |
| Портфолио = «сделал через Claude Design × 5» | Нет craft, нет decision trail | Case study на 1500 слов обязателен для каждого проекта |
| 12+ плагинов установлены, использую 3 | Cargo cult | Оставить 5 MUST, остальные удалить |
| Плачу $100/мес Claude Max с недели 2 | Overkill | Вернуться на Pro $17 |
| Трачу 2 часа в день на YouTube про «лучший AI tool» | Procrastination | Видео из PLAN.md только по графику LEARNING_PATH |

---

## 10. Честный предел ускорения

**AI даёт:**
- Недели 1–4: x1.0–1.3 (только чтение/референс)
- Недели 5–6: x2.0 (генерация вариантов + component code)
- Недели 7–8: x3.0 (full pipeline + a11y automation)
- Недели 9–10: x3–4 (capstone за 10 дней вместо 3–4 недель)

**AI НЕ даёт** (это остаётся руками/глазами/критиком):
- **Вкус** — формируется репликацией 100+ референсов с Mobbin
- **Design decisions** — почему этот цвет, этот flow; история в case study
- **User empathy** — интервью с 5 реальными людьми > 50 промптов
- **Внешняя критика** — ADPList / freelance designer видит что AI не видит
- **Portfolio differentiation** — «сделал с AI» не продаёт middle+ позицию

**Итоговое realistic ускорение:** 10-недельный план без AI → 15–18 недель. С AI — **реально 10 недель** при дисциплине.

Это **x1.5–1.8**, не x10. Не верь markertingу AI-tools на их обещание «5x productivity». Это враньё.

---

## 11. Первое действие (сегодня)

**Не ещё один read. Действие.**

1. Оформить Figma Pro (10 мин)
2. Оформить Claude Pro annual (5 мин)
3. Установить MCP + plugins из setup checklist §8 (30 мин)
4. Записаться на Mobbin ($25) — **начать daily habit** 20 мин вечером
5. **Открыть Figma и перерисовать 3 кнопки** с любого app из Mobbin (45 мин)

Total: ~90 минут. **После этого** — Week 1 LEARNING_PATH стартует официально.

---

## Appendix — Sources

### Claude Skills & MCP ecosystem
- https://github.com/anthropics/skills
- https://platform.claude.com/docs/en/agents-and-tools/agent-skills/overview
- https://platform.claude.com/docs/en/agents-and-tools/agent-skills/quickstart
- https://help.figma.com/hc/en-us/articles/32132100833559-Guide-to-the-Figma-MCP-server
- https://developers.figma.com/docs/figma-mcp-server/remote-server-installation/
- https://github.com/priyankark/a11y-mcp (community axe-core)
- https://www.anthropic.com/engineering/equipping-agents-for-the-real-world-with-agent-skills

### Claude product surface
- https://claude.com/plugins
- https://claude.com/plugins/design
- https://claude.com/plugins/figma
- https://claude.com/plugins/frontend-design
- https://claude.com/product/cowork
- https://claude.com/solutions/agents
- https://claude.com/solutions/coding
- https://claude.com/pricing
- https://www.anthropic.com/news/claude-design-anthropic-labs (launch 2026-04-17)
- https://www.figma.com/blog/introducing-claude-code-to-figma/

### Outside / Google / Competitors
- https://design.google/ — Google Design hub
- https://m3.material.io/ — Material Design 3 docs
- https://stitch.withgoogle.com/ — Google Stitch (ex-Galileo)
- https://www.figma.com/ai/ — Figma AI suite / Figma Make
- https://v0.app/ — Vercel v0
- https://uxpilot.ai/ — UX Pilot
- https://uizard.io/ — Uizard
- https://relume.io/ — Relume
- https://github.com/grab/cursor-talk-to-figma-mcp

### Что не рекомендовано (ложные leads)
- ❌ https://openclaw.ai/ — не Claude, автор в OpenAI
- ❌ https://claude-skills.org/ — SEO-каталог сторонний, инвентарь без названий
- ❌ Galileo AI — больше не существует (стал Stitch)

### Decision tree — когда что

```
Задача → Инструмент
─────────────────
Новый production компонент ────────────→ v0 Premium
Первая идея, 5 экранов ────────────────→ Google Stitch (free)
Production UI в Figma с team ──────────→ Figma Pro + Figma Make
Прототип из существующего кода ────────→ Claude Design
Marketing-сайт (Webflow/Framer) ───────→ Relume
Bridge дизайн↔код ─────────────────────→ Claude Code + Figma MCP
Изучить реальные DS паттерны ──────────→ Material Design 3
Вдохновение, AI-UX кейсы ──────────────→ design.google
```

---

## Changelog

- **2026-04-20** — создан после research 3 агентов. Claude Design запущен 3 дня назад (research preview), Galileo→Stitch transition подтверждён, openclaw.ai дезавуирован как ложный lead.
