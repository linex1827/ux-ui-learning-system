# AI Design 4-layer Model — Ideation, Grounding, Handoff, QA

> Дата: 2026-05-03. Концептуальная модель, на которую опирается весь AI-дизайн стек 2026. Без неё AI-инструменты выглядят как «куча генераторов». С ней — становятся pipeline'ом.

## TL;DR

1. AI в UX/UI 2026 — это **не один инструмент**, а **четырёхслойный pipeline**: Ideation → Grounding → Handoff → QA. Каждый слой — отдельная специализация, отдельный набор инструментов, отдельный навык.
2. **Эффект мультипликативный**, не аддитивный. Speed = Ideation × Grounding × Handoff × QA. Если хоть один слой = 0.5, общий output ≤ 0.5 даже при остальных = 1.0. Идеальный prompt без grounding = «красивый шум». Хорошая генерация без QA = production баги.
3. **Главный множитель в 2026 — Grounding.** Figma Dev Mode MCP + Code Connect + design tokens — без них AI генерит generic-UI, который потом приходится переделывать руками.
4. **Без QA Layer — false velocity.** Кажется, что быстро; на самом деле потеряно больше времени на debugging, рефакторинг и accessibility audits.
5. **Travel/housing app workflow** требует все 4 слоя одинаково: Ideation для exploration date pickers, Grounding для consistency с booking flow patterns, Handoff для production React Native + Web, QA для WCAG/EAA compliance под реальный travel-аудиторию (Senior+, mobile-heavy).

---

## 1. Происхождение модели

### 1.1 Откуда взялась 4-layer модель

Модель сформирована Anthropic Labs + community через 2024–2026 как ответ на хаос «AI design tools». До 2024 был один слой — **«генерация»**. После запуска Figma Dev Mode MCP (Q4 2025), Code Connect GA (февраль 2026), Claude Design (17 апреля 2026) и стандартизации Tokens Studio + W3C DTCG — стало возможно говорить о **связанной системе**, а не о наборе генераторов.

Аналог из backend-мира: 2010 «у нас есть PHP, MySQL и Apache» → 2026 «у нас CI/CD, observability, IaC, secret management, RBAC, schema migrations». То же самое с дизайном: одиночные tools → многослойная инфраструктура.

### 1.2 Почему именно 4 слоя

Каждый слой решает **отдельный класс проблем**:

| Слой | Проблема, которую решает | Что произойдёт без слоя |
|------|--------------------------|--------------------------|
| **Ideation** | «У меня нет вариантов / референсов / стартовой точки» | Дизайн застревает на blank canvas |
| **Grounding** | «Сгенерированный UI не похож на наш продукт» | Generic UI, рефакторинг руками, drift от DS |
| **Handoff** | «Дизайн → код требует перерисовки руками в React» | Bottleneck при scale, timeline blow-out |
| **QA** | «В production баги, контраст, a11y, broken states» | Дорогие fix'ы после релиза, accessibility lawsuits |

3 слоя — мало (любые два сольёшь → теряешь специализацию). 5+ слоёв — uncomfortable: handoff и QA начинают перетекать друг в друга.

### 1.3 Альтернативные модели — почему 4-layer победил

| Модель | Слоёв | Плюсы | Минусы |
|--------|-------|-------|--------|
| GPT-5 ответ «AI design tools» | 8 категорий | Покрытие | Категории по функциям, без иерархии «зависит от» |
| 11-layer tools taxonomy | 11 (L-1 → L10) | Полная карта индустрии | Слишком детально для AI-pipeline; см. [`tools_taxonomy_11_layers.md`](tools_taxonomy_11_layers.md) |
| 7-layer roadmap matrix | 7 | Привязка к seniority | Не отделяет AI-специфику от классических tools |
| **4-layer AI model** | **4** | **AI-фокус, минимально достаточный** | **Не покрывает foundation rules / inspiration** |

**Когда что использовать:**
- 4-layer — для проектирования AI-pipeline (этот документ)
- 11-layer — для общей карты индустрии
- 7-layer matrix — для seniority-планирования карьеры

---

## 2. Слой 1 — Ideation (генерация идей)

### 2.1 Что решает

«Дай мне 10 вариантов hero-секции для travel landing». «Сгенерируй варианты date picker UI». «Накидай 3 варианта tab bar для booking app». Цель — **расширить пространство решений** до того, как сужать.

### 2.2 Инструменты май 2026

| Tool | Тип | Цена | Сильная сторона |
|------|-----|------|------------------|
| **Claude Design** (Anthropic Labs, 17.04.2026) | Generative + interactive | Pro $20+/Max $100+ | Reads codebase + DS, генерит interactive prototypes |
| **Figma Make** | In-Figma AI | Pro $15+/мес | Make Kits — твоя DS как контекст |
| **Google Stitch** (ex-Galileo) | Generative web | Free + paid tiers | Быстрые web-mockups |
| **v0 by Vercel** | Generative React | Free + Pro $20 | Production React + Tailwind |
| **Bolt.new / Lovable** | Generative full-stack | Free + paid | Full-stack apps from prompt |
| **Uizard** | Wireframe AI | Free + Pro $19 | Sketches → wireframes |
| **Visily UX Pilot** | Wireframe + flows | Free + paid | Auto-generated user flows |

### 2.3 Принципы Ideation Layer

1. **Generate quantity first, quality after.** Цель — 10 вариантов за час, не 1 «идеальный». Селекция — следующий шаг.
2. **Не привязывайся к первому генерату.** Скорее всего, он generic. После 5 итераций prompt'а появляется direction.
3. **Используй existing references как seed.** Mobbin / Page Flows / Refero → screenshot → «inspired by, but for our brand».
4. **Image input > text-only.** Скрин конкурента + DS-fragment → лучше чем «design booking flow like Airbnb».

### 2.4 Red flags Ideation Layer

- **Stop при первом «красивом» варианте.** Это не выбор — это удача.
- **Pure text prompt без референсов.** AI генерит mean-of-distribution → bland.
- **Игнор существующего DS.** Без Make Kits / Claude Design grounding — generic UI.
- **Слишком детальный prompt.** «Hero section с blue header, 3 cards…» — это рисование руками через текст. Лучше: «landing для travel SaaS, vibe Linear+Booking».

---

## 3. Слой 2 — Grounding (привязка к контексту)

### 3.1 Что решает

«AI сгенерировал кнопку, но она использует `#3B82F6` вместо нашего `--color-primary-500 = #2563EB`». «Карточка использует `border-radius: 12px`, у нас в DS — `8px`». «Шрифт — Inter, у нас Suisse».

Без Grounding слоя — каждый генерат **переделывается руками**, теряется speed.

### 3.2 Главный сдвиг 2026

**Figma Dev Mode MCP Server (GA февраль 2026)** + **Code Connect** = AI-IDE (Claude Code, Cursor, Windsurf) теперь видит **структурированный контекст** Figma-файла:
- Variables / tokens (color, spacing, typography)
- Components (с props, variants, slots)
- Auto-layouts (gap, padding, alignment)
- Selection-aware (что выделено в Figma → что генерится в коде)

До этого AI получал screenshot → угадывал. Сейчас — получает **граф компонентов**.

### 3.3 Tools

| Tool | Назначение | Цена |
|------|------------|------|
| **Figma Dev Mode MCP Server** | Структурированный контекст Figma → AI | Включён в Dev Mode ($25/мес seat) |
| **Code Connect** | Mapping Figma component ↔ React/Vue/SwiftUI | Free with Figma Pro+ |
| **Tokens Studio** | Token authoring + Style Dictionary export | Free + paid $9+/мес |
| **Style Dictionary** (Amazon OSS) | Token transform → CSS/iOS/Android | Free OSS |
| **DTCG format** (W3C) | Стандарт JSON-структуры токенов | Free standard |

### 3.4 Workflow Grounding

```
Designer:
  Figma file → variables → components → Code Connect template → React code

AI (Claude Code / Cursor):
  Read Figma via MCP → see tokens + components + Code Connect mappings
  → Generate code that USES existing components (не дубли!)
  → "Use Button from @/design-system, not new <button>"
```

### 3.5 Red flags Grounding Layer

- **AI без MCP / Code Connect.** Получает только screenshot → угадывает токены → drift от DS.
- **Tokens только в Figma, не экспортированы в код.** Дизайнеры и разработчики работают с разными значениями.
- **Code Connect не настроен на core components.** AI каждый раз создаёт `<div className="button-like">` вместо `<Button variant="primary">`.
- **DS не versioned.** Tokens меняются → старые сгенерированные UI ломаются.

---

## 4. Слой 3 — Handoff (дизайн → код)

### 4.1 Что решает

«Дизайн готов, теперь нужен production React Native + Web код». «Designer файл → developer тратит 3 дня на pixel-perfect implementation». Цель — **минимизировать перерисовку** руками.

### 4.2 Tools

| Tool | Тип | Strong side |
|------|-----|-------------|
| **Builder.io Visual Copilot** | Figma → код в существующий codebase | Понимает существующий проект, не генерит с нуля |
| **Anima** | Figma → React/Vue/HTML | Старый игрок, broad framework support |
| **Locofy.ai** | Figma → код + interactivity | Auto-detect interactive components |
| **Claude Code** | Любой prompt → код | Reads Figma via MCP, applies DS, edits codebase |
| **Cursor / Windsurf** | AI-IDE | Same MCP, IDE-native experience |

### 4.3 Workflow Handoff

```
Designer Figma → Designer "Open in Dev Mode" + share link
                                    ↓
Developer Claude Code → "Implement this Figma frame as React component"
                       → AI reads MCP context (tokens, components, Code Connect)
                       → AI generates code USING existing DS
                       → Designer/Engineer review → merge
```

### 4.4 Принципы Handoff Layer

1. **Codebase context required.** Без существующих компонентов AI генерит с нуля → дубли + drift.
2. **Iterative, не one-shot.** Первый pass — структура. Второй — interactions. Третий — edge cases (loading, error, empty).
3. **Designer присутствует на review.** Pixel-perfect implementation проверяет тот, кто знает intent.
4. **Не доверять «production-ready».** Visual Copilot / Anima генерят 80%; последние 20% (a11y, edge cases, motion) — руками.

### 4.5 Red flags Handoff Layer

- **One-shot mentality.** «Сгенерировал → готово». Без iteration не доходит до production.
- **No Code Connect.** AI создаёт duplicates вместо переиспользования компонентов.
- **Designer не review handoff.** Implementation теряет nuance (focus states, animations, edge cases).
- **Skip QA layer.** Сразу commit без accessibility / contrast / keyboard testing.

---

## 5. Слой 4 — QA / Governance

### 5.1 Что решает

«Контраст текста ниже 4.5:1». «Фокус не виден на dropdown». «Edge case: empty state не задизайнен». «Storybook падает после изменения токена».

QA Layer — **защита от false velocity**. Без него скорость растёт на старте, но падает после релиза (баги в production, accessibility lawsuits, redesign под compliance).

### 5.2 Tools

| Tool | Назначение | Цена |
|------|------------|------|
| **Storybook** (v9, jul 2025) | Component docs + visual + a11y testing | Free OSS |
| **Chromatic** | Visual regression testing | Free + Pro $149/мес |
| **Stark** (Figma + Web) | A11y compliance в design + dev | Free + Pro $15/мес |
| **axe DevTools** | Browser-extension + CI/CD a11y | Free + Pro $45/seat/мес |
| **WAVE** (WebAIM) | Visual a11y eval | Free |
| **Lighthouse** (Chrome DevTools) | Perf + a11y + SEO + best practices | Free |
| **Polypane** | Multi-viewport + a11y dev browser | $129/year |
| **Pa11y** | CI a11y testing | Free OSS |

Подробно: [`../06_accessibility/accessibility_testing_tools.md`](../06_accessibility/accessibility_testing_tools.md).

### 5.3 Workflow QA

```
Per component:        Storybook story + a11y addon → red flag if WCAG fail
Per PR:               Chromatic visual diff + axe CI check → block merge
Per release:          Polypane multi-viewport audit + manual screen reader pass
Per quarter:          External a11y audit (Deque, Level Access)
```

### 5.4 Принципы QA Layer

1. **Shift-left.** A11y check в design (Stark), не post-release.
2. **Automated + manual.** Axe ловит ~30% issues, остальное — manual screen reader + keyboard testing.
3. **Storybook = single source of truth.** Если компонент не в Storybook — он не существует.
4. **Visual regression = safety net.** Без Chromatic малейшее изменение токена ломает 50 компонентов незаметно.

### 5.5 Red flags QA Layer

- **A11y только перед релизом.** Слишком поздно, переделка дороже.
- **Только automated tools.** Axe / Lighthouse / WAVE покрывают 30–40%; остальное — manual.
- **Нет visual regression.** Token changes приводят к незаметному drift.
- **Storybook отдельно от production code.** Stories устарели → false positive в QA.

---

## 6. Multiplicative Effect — главный принцип

### 6.1 Формула

```
Speed = Ideation × Grounding × Handoff × QA × (1 - switching_cost) × skill_investment
```

Это **умножение**, не сложение. Если любой слой = 0.5, общий output ≤ 0.5 даже при остальных = 1.0.

### 6.2 Примеры

**Сценарий A: Идеальный Ideation, нет Grounding**
```
Ideation = 1.0 (Claude Design генерит 10 вариантов)
Grounding = 0.3 (нет MCP, generic UI)
Handoff = 0.5 (handoff bundle generic)
QA = 0.7 (нашли часть багов)
Speed = 1.0 × 0.3 × 0.5 × 0.7 = 0.105 → 10% от max
```

**Сценарий B: Все слои = 0.7**
```
Speed = 0.7^4 = 0.24 → 24%
```

**Сценарий C: Все слои = 0.9**
```
Speed = 0.9^4 = 0.66 → 66%
```

**Сценарий D: Все слои = 1.0 (теоретический максимум)**
```
Speed = 1.0 → 100%
```

**Вывод:** усиление **слабого слоя с 0.5 → 0.9** даёт больше, чем выжимание сильного с 0.9 → 1.0.

### 6.3 Что это значит на практике

1. **Найди свой weakest layer.** У большинства команд это Grounding (нет MCP, no Code Connect) или QA (нет Storybook).
2. **Инвестируй в weakest, не в strongest.** Команда уже хороша в Ideation? Не покупай ещё один Generative-tool. Купи Storybook + Chromatic.
3. **Skill investment > tool selection.** Кастомный prompt + DS-aware skill > 10 generic-генераторов.
4. **Switching cost — реальная.** Каждый переход «Figma → Stark → Storybook → axe → Chromatic» = время. Минимизируй tool count, max integration.

---

## 7. Применение к travel/housing app workflow

### 7.1 Контекст

Travel/housing app (вроде Booking, Airbnb, Hostelworld) — высокие требования по:
- **Mobile-first** (75%+ traffic mobile)
- **Accessibility** (EAA с 28.06.2025 — booking apps в scope; ADA US — 5000+ digital lawsuits 2025)
- **Internationalization** (multi-currency, RTL, локализация дат)
- **Edge cases** (no availability, sold out, fare class changes, partial refunds)
- **Trust** (booking — крупная покупка; UI должен быть predictable)

### 7.2 Layer-by-layer для travel

#### Ideation Layer
- **Refero** (MCP-native): найти референсы по «travel calendar», «hotel card», «flight selector»
- **Mobbin Travel collection**: реальные screens Booking, Airbnb, Skyscanner, Hopper
- **Page Flows**: видео flow «Disney+ booking», «Sonos onboarding» (booking patterns)
- **Claude Design**: генерация вариантов с Make Kits = твоя DS
- **Travel-specific**: Baymard Travel Accommodations Benchmark — 290+ guidelines на категорию

#### Grounding Layer
- **Tokens** (Tokens Studio): semantic tokens для travel — `--color-availability-high`, `--color-pricing-discount`
- **Code Connect**: маппинг `<DateRangePicker>`, `<RoomCard>`, `<FareSelector>` (домен-специфичные components)
- **Figma Variables**: режимы (`mode: light/dark`, `mode: web/mobile`, `mode: ltr/rtl`)
- **Make Kits**: твой existing DS подкормить AI

#### Handoff Layer
- **Claude Code + MCP**: «Implement this booking flow as React Native screens, use existing `<DateRangePicker>` and `<PriceCard>`»
- **Builder.io Visual Copilot**: для one-off marketing pages (landing для нового country market)
- **Storybook stories** для каждого новой компоненты — обязательно
- **Multi-platform**: React Native (mobile) + React (web) + Code Connect для обоих

#### QA Layer
- **Stark** в Figma: contrast check на каждой booking screen + vision simulator (для разных категорий travel users)
- **axe DevTools CI**: блокировать PR с a11y violations
- **Polypane**: multi-viewport (320 / 768 / 1024 / 1440 + iPhone notch / iPad)
- **Manual screen reader pass**: VoiceOver iOS на booking flow (60% iOS среди travel users)
- **EAA compliance audit** (booking apps в scope с 28.06.2025): full WCAG 2.1 AA конformance + accessibility statement

### 7.3 Worst case для travel — пропуск Grounding

Скрипт без Grounding слоя:
1. **Ideation:** «Сгенерируй date picker для Booking-style app» → Claude Design выдаёт 5 вариантов.
2. **No Grounding:** UI использует generic colors / radii / typography.
3. **Handoff:** разработчик копирует Tailwind классы → создаёт **новый** `<DatePicker>`, не используя existing `<DateRangePicker>` из DS.
4. **QA:** через 2 спринта в production есть **3 разных date picker** (старый, новый-1, новый-2). Visual regression ломается, a11y разная.

**Cost:** 2–3 спринта на consolidation, technical debt, drift.

### 7.4 Best case для travel — все слои настроены

1. **Ideation:** Claude Design генерит варианты with Make Kits.
2. **Grounding:** AI видит existing `<DateRangePicker>` через MCP + Code Connect.
3. **Handoff:** Claude Code генерит код, **переиспользуя** existing component, добавляя только новую variant.
4. **QA:** Storybook story для новой variant, Chromatic visual diff, axe CI clean, Stark contrast check pass.

**Cost:** 1 спринт. Без drift.

---

## 8. Как развивать каждый слой по неделям (для backend-dev)

| Неделя | Что делать | Слой |
|--------|-----------|------|
| **1–2** | Установить Claude Design + Figma Make. Сгенерировать 30+ вариантов. | Ideation |
| **3–4** | Setup Tokens Studio + Style Dictionary. Создать 3-tier token system. | Grounding |
| **5–6** | Code Connect для 5–10 ключевых components. MCP в Claude Code. | Grounding + Handoff |
| **7–8** | Storybook + axe + Stark. Visual regression в Chromatic. | QA |
| **9–10** | Полный workflow: Claude Design → MCP → Claude Code → Storybook → CI. | Все 4 |

К концу 10 недель — **multiplicative speedup ~2–3x** по сравнению с manual workflow.

---

## 9. Red flags общего AI Design Pipeline

- **«Один tool решит всё».** Не существует. Все 4 слоя — отдельные специализации.
- **«AI заменит дизайнеров».** Нет. AI закрывает 70–75% рутинной работы. Последние 25% — таste, edge cases, business logic, a11y nuance — руками.
- **«У нас нет DS, начнём с Ideation».** Без foundation (DS, tokens, Code Connect) Ideation генерит generic-UI, который не masшtaba.
- **«Skip QA, поедем быстрее».** False velocity. В долгосроке — больше debugging, accessibility lawsuits, redesign.
- **Tool sprawl.** 15+ AI-инструментов в стеке = constant context switching, нет integration. Лучше 4–5 well-integrated.

---

## Further reading

- [Claude Design — Anthropic Labs](https://www.anthropic.com/news/claude-design-anthropic-labs) — официальный анонс 17.04.2026
- [Figma Dev Mode MCP Server](https://www.figma.com/blog/dev-mode-mcp-server/) — главный сдвиг 2026
- [Code Connect — Figma Docs](https://www.figma.com/code-connect-docs/) — mapping Figma ↔ code
- [W3C Design Tokens Community Group](https://www.w3.org/community/design-tokens/) — DTCG format спецификация
- [Storybook 9 Release Notes](https://storybook.js.org/blog/storybook-9/) — built-in Vitest, a11y addon
- [Anthropic — Claude for Creative Work](https://www.anthropic.com/news/claude-for-creative-work)
- [AI for Design Workflows — NN/G](https://www.nngroup.com/courses/ai-for-design/)

## Cross-references
- [`tools_taxonomy_11_layers.md`](tools_taxonomy_11_layers.md) — 11-layer таксономия (общая карта индустрии)
- [`design_engineer_mental_model.md`](design_engineer_mental_model.md) — Design Engineer как роль будущего
- [`UI_UX_AI_TOOLS_2026_RESEARCH.md`](UI_UX_AI_TOOLS_2026_RESEARCH.md) — master research, исходник 4-layer модели
- [`ux_ui_tools_landscape_2026.md`](ux_ui_tools_landscape_2026.md) — 11-layer indust map + travel/housing stack
- [`../09_ai_design_tools/ai_augmented_workflow.md`](../09_ai_design_tools/ai_augmented_workflow.md) — practitioner-level workflow
- [`../09_ai_design_tools/mcp_for_design_2026.md`](../09_ai_design_tools/mcp_for_design_2026.md) — MCP deep-dive
- [`../11_practice_workflow/production_workflow_deep_dive_2026.md`](../11_practice_workflow/production_workflow_deep_dive_2026.md) — Linear/Airbnb/Stripe production process

## Changelog
- 2026-05-03 — создан
