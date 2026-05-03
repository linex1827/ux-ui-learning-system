# 05 — Handoff: Dev Mode, Code Connect, MCP, Storybook, visual regression

## TL;DR

Дизайн-handoff в 2026 — это не «прислать .png + spec». Это **pipeline**: Figma Dev Mode → Code Connect → MCP server → Storybook → Chromatic visual regression → production deploy. **Dev Mode** ($25/seat или включён в Full seat) — официальный режим инспекции компонент с экспортом code (React/Tailwind/Swift/Compose). **Code Connect** (2024) — связывает Figma component с реальным React/Vue source. **MCP server** (open beta март 2026) — Cursor/Claude Code запрашивают Figma напрямую, получают actual variables и component code. **Storybook 8+** — обязательный component playground (Args, Controls, Play functions, MDX). **Chromatic** — visual regression в каждой PR. **Zeplin** — legacy, ещё используется в enterprise. Specify — token pipeline. Этот стек превращает handoff из bottleneck в continuous delivery дизайн-системы.

---

## 1. Эволюция handoff

```
2010-15: Photoshop → .psd + redline-PNG + Word-spec       — недели работы dev'а на «прочитать макет»
2015-19: Sketch + Zeplin + Invision → spec auto-generated  — handoff бомба
2019-23: Figma Inspect → CSS/iOS code snippet              — handoff = ссылка
2023+:   Dev Mode + Code Connect + Storybook + tokens      — handoff = published library + PR
2026:    + MCP + AI codegen + Code Layers                   — handoff = «AI implements from Figma»
```

Сegодня дизайнер не «передаёт макет». Дизайнер **owns design system as a contract**: tokens published, components in Storybook, code generated through Code Connect / MCP. Dev consumer'ит этот contract.

---

## 2. Figma Dev Mode

### 2.1 Что это

Specialized режим Figma для разработчика. Включается переключателем в right panel.

[help.figma.com/dev-mode](https://help.figma.com/hc/en-us/articles/15023124644247-Guide-to-Dev-Mode).

### 2.2 Что показывает

**Inspect panel:**
- Размеры, padding, gap, alignment.
- Color (как hex / rgb / variable name если bound).
- Typography (font, size, weight, line-height, letter-spacing).
- Effects (shadow, blur).
- CSS / iOS Swift / Android Compose / Tailwind code snippets.
- Generated code (с 2024 — больше реального кода, не примитивных snippet'ов).

**Variables view:**
- Какие variables использованы в этом frame.
- Mode (light/dark/density), на котором отрендерен.

**Annotations:**
- Sticky comments дизайнера: «note: this animates 250ms ease-out», «target Sheet API v2».

**Sections + Ready for dev:**
- Помечать frame'ы статусом «Ready for dev» — dev видит только готовое.
- Sections группируют frame'ы по feature.

**Compare changes:**
- Side-by-side старая vs новая версия. Дев видит точно что изменилось.

**Code Connect mappings:**
- Если component связан с реальным source (см. ниже) — показывает как код.

### 2.3 Цена

- Включён в **Professional / Organization / Enterprise** Full seat.
- Отдельный **Dev seat $25/мес** для разработчиков, не редактирующих Figma.
- На Starter (free) — НЕ включён.

### 2.4 Workflow для дизайнера

1. Дизайнить в обычном Figma.
2. Когда frame готов — пометить «Ready for dev» (Section status).
3. В сайдбаре оставить annotation для сложных моментов.
4. Опубликовать комментарий в Figma file для dev: «Login flow ready, sections marked».
5. Если что-то меняется — Compare changes показывает diff.

### 2.5 Что Dev Mode не делает

- Не пишет production code за тебя (snippet — primer, не финал).
- Не понимает design system контекст (если без Code Connect).
- Не валидирует accessibility.
- Не handoff'ит animation timing (нужно annotation).

---

## 3. Code Connect (2024)

### 3.1 Что это

[figma.com/code-connect-docs](https://www.figma.com/code-connect-docs/). Линкует Figma component с реальным React / Vue / Web Components / SwiftUI / Compose компонентом из repo.

### 3.2 Зачем

**Без Code Connect:** Dev открывает Dev Mode, видит сгенерированный код (mostly правильный). Копирует, адаптирует под реальный component. Drift между Figma и реальностью растёт.

**С Code Connect:** Dev открывает Dev Mode, видит **реальный код использования вашего <Button> компонента**:
```tsx
<Button variant="primary" size="md" leftIcon={<SearchIcon />}>
  Search
</Button>
```
Не «div with classes», а реальный API. Копируется в codebase as-is.

### 3.3 Setup

1. В repo: `npx @figma/code-connect@latest connect Button.tsx` — генерирует CodeConnect-файл.
2. Заполнить mapping: какой Figma property → какой React prop.
3. Publish: `npx @figma/code-connect@latest publish` — отправляет в Figma.
4. В Figma — component теперь связан, в Dev Mode виден real code.

### 3.4 Что нужно для эффективного использования

- Figma component с **разумными properties** (variant, size, etc.).
- Реальный component с **похожим API** (не divergent).
- CI step `code-connect publish` после merge в main.
- Versioning: code-connect ссылается на конкретный commit.

### 3.5 Поддержка

Официальные интеграции: React, Vue, Web Components, SwiftUI, Jetpack Compose, HTML/CSS, Angular (community).

---

## 4. MCP server (open beta март 2026)

### 4.1 Что это

[figma.com/blog/introducing-figma-mcp-server](https://www.figma.com/blog/introducing-figma-mcp-server/), [help.figma.com/mcp-guide](https://help.figma.com/hc/en-us/articles/32132100833559-Guide-to-the-Figma-MCP-server).

**Model Context Protocol** — открытый стандарт от Anthropic (ноябрь 2024) для доступа AI-моделей к external context. **Figma MCP server** — endpoint, к которому подключаются Cursor, Claude Code, любая MCP-aware IDE.

### 4.2 Что доступно через MCP

- Variables (по mode) — реальные значения tokens.
- Components — структура, properties, instances.
- Styles, fills, strokes.
- Selected frame с children.
- Code Connect mappings (если настроены).

### 4.3 Workflow

1. Дизайнер: «Login screen готов в Figma».
2. Dev в Cursor: «Implement Login screen from current Figma selection. Use existing components from /src/components».
3. Cursor → MCP → Figma → получает структуру + variables + component refs.
4. AI генерирует код с реальными tokens (`var(--color-primary)`, не `#3B82F6`) и реальными components (`<Button>`, не `<button class="btn">`).
5. Diff в PR.

### 4.4 Цена

Включён в **Professional / Organization / Enterprise**. Не на Starter.

### 4.5 Setup

```
claude mcp add --transport http figma https://mcp.figma.com/mcp
```

В Cursor — settings → MCP servers → add.

### 4.6 Текущие ограничения (apr 2026)

- Open beta — нестабильность.
- Слабо работает с большими файлами (timeouts).
- Ограничения rate-limit зависят от плана.
- Не все features Figma exposed.

См. [`../09_ai_design_tools/claude_ecosystem.md`](../09_ai_design_tools/claude_ecosystem.md), [`../09_ai_design_tools/figma_ai_suite.md`](../09_ai_design_tools/figma_ai_suite.md).

---

## 5. Storybook 8+

### 5.1 Что это

[storybook.js.org](https://storybook.js.org/). **Component workshop** — изолированная среда для разработки и документации UI-компонентов. Каждый component → "stories" (примеры использования) → live preview + controls.

Ставится в frontend repo как dev-dependency.

### 5.2 Зачем дизайнеру

- Live, актуальная документация: что реально есть в продакшене (не Figma-фантазия).
- Playground: меняешь props через UI, видишь поведение.
- Чек-лист: все ли states компонента нарисованы (default, hover, focus, disabled, error, loading).
- A11y: addon тестирует контраст, ARIA, keyboard.
- Точка истины для design-eng синхронизации.

### 5.3 CSF (Component Story Format)

С Storybook 7+ — CSF 3 format:

```ts
// Button.stories.ts
import { Button } from './Button';
import type { Meta, StoryObj } from '@storybook/react';

const meta: Meta<typeof Button> = {
  title: 'Atoms/Button',
  component: Button,
  argTypes: {
    variant: { control: 'select', options: ['primary', 'secondary', 'ghost'] },
    size: { control: 'select', options: ['sm', 'md', 'lg'] },
  },
};
export default meta;

type Story = StoryObj<typeof Button>;

export const Primary: Story = { args: { variant: 'primary', children: 'Click me' } };
export const Secondary: Story = { args: { variant: 'secondary', children: 'Secondary' } };
export const Disabled: Story = { args: { disabled: true, children: 'Disabled' } };
```

### 5.4 Args + Controls

Args = props компонента в story. Controls = UI panel в Storybook для изменения args в realtime. Дизайнер открывает story, переключает variant / size — видит вариант мгновенно.

### 5.5 Play functions

Симуляция interaction (click, type, hover). Используется для:
- Visual regression test (state после клика).
- Interaction testing (без отдельного Cypress/Playwright setup).

```ts
export const Hovered: Story = {
  play: async ({ canvasElement }) => {
    const button = within(canvasElement).getByRole('button');
    await userEvent.hover(button);
  },
};
```

### 5.6 Addons (must-have)

- **@storybook/addon-essentials** — Controls, Actions, Backgrounds, Viewport, Toolbars.
- **@storybook/addon-a11y** — axe-core integration, accessibility check на каждой story.
- **@storybook/addon-docs** — auto-generated docs из props + JSDoc.
- **@storybook/addon-designs** — embed Figma frame рядом со story (live!).
- **@storybook/addon-storysource** — show source code each story.

### 5.7 Chromatic integration

Storybook сам по себе — playground. Чтобы сделать его production safety net — добавляешь Chromatic (см. ниже).

---

## 6. Chromatic (visual regression)

### 6.1 Что это

[chromatic.com](https://www.chromatic.com/). От создателей Storybook (Tom Coleman et al.). **Cloud-hosted visual regression testing** для Storybook.

### 6.2 Workflow

1. Команда: `npx chromatic --project-token <TOKEN>` (типично из CI).
2. Chromatic deploy'ит Storybook, делает screenshot каждой story (cross-browser × cross-viewport).
3. На каждой PR — сравнивает screenshots с baseline. Diff highlight.
4. Reviewer: одобряет / отклоняет diff. Approved → новый baseline.

### 6.3 Что ловит

- Pixel diff в любой story.
- Breakage от refactor CSS.
- Drift от token rename.
- Ошибки в новых components (не предполагали, что они меняют другие).

### 6.4 Цена

- Free до 5K snapshots/мес.
- Pro $149/мес (35K snapshots).
- Enterprise custom.

Snapshot = одна story × один browser × один viewport. С 200 stories × 3 browsers × 2 viewports = 1200/run. На 30 PR/мес = 36K. Free tier обычно недостаточен для serious проекта.

### 6.5 Альтернативы

- **Percy** ([percy.io](https://percy.io/)) — BrowserStack-owned. Цена сравнима. Ассимилировался с BrowserStack ecosystem.
- **Applitools** ([applitools.com](https://applitools.com/)) — AI-powered visual diff (ignore «irrelevant» changes). Дороже. Для крупных enterprise.
- **Playwright + screenshot tests** (DIY) — бесплатно, но maintenance.
- **Lost Pixel** ([lost-pixel.com](https://lost-pixel.com/)) — open-source, self-host.

---

## 7. Zeplin (legacy, всё ещё жив)

[zeplin.io](https://zeplin.io/). Эталон handoff с 2014. До Figma Dev Mode — стандарт.

### 7.1 Что есть

- Import Figma / Sketch / Adobe XD frames.
- Auto-generated specs.
- Style guide.
- Comments per element.
- Component-level docs.

### 7.2 Кому всё ещё нужен

- Enterprise с established Zeplin workflow и сотнями продуктов.
- Команды на legacy Sketch / XD (ещё встречаются).
- Команды, которые хотят отдельную «handoff-зону», изолированную от живого Figma.

### 7.3 Кому НЕ нужен

- Если Figma + Dev Mode — редко добавляет ценность.
- Цена: $6-26/seat ([pricing](https://zeplin.io/pricing/)).

---

## 8. Token pipeline: Specify, Style Dictionary, Tokens Studio

### 8.1 Цель

Token, описанный дизайнером, должен:
1. Жить в одном источнике истины.
2. Транслироваться во все платформы (web CSS, iOS Swift, Android XML, react-native).
3. Обновляться через PR + review.
4. Versioning через semver.

### 8.2 Style Dictionary (Amazon, free open source)

[styledictionary.com](https://styledictionary.com/). CLI tool: token JSON (W3C DTCG format) → output на любую платформу.

```json
{
  "color": {
    "primary": { "value": "#3B82F6", "type": "color" }
  }
}
```

→ build →
- `--color-primary: #3B82F6;` (CSS)
- `let primary = UIColor(hex: "#3B82F6")` (Swift)
- `<color name="primary">#3B82F6</color>` (Android)

### 8.3 Tokens Studio (Figma plugin + GitHub sync)

[tokens.studio](https://tokens.studio/). Figma plugin, который syncronize Figma Variables ↔ GitHub repo с tokens.json. От $49/seat/мес.

Workflow:
1. Дизайнер меняет color в Figma через Tokens Studio.
2. Plugin commit'ит в GitHub branch.
3. PR → review → merge.
4. CI pipeline: Style Dictionary build → publish npm package.
5. Frontend dependency обновляется → новая token live в production.

### 8.4 Specify (alternative)

[specifyapp.com](https://specifyapp.com/). Token-first SaaS. Источник истины — Specify, экспорт в Figma, GitHub, npm. От $50/мес.

### 8.5 Supernova / Knapsack

DS-as-a-platform: tokens + components + docs в одном продукте.
- **Supernova** ([supernova.io](https://www.supernova.io/)) — $50-100/seat.
- **Knapsack** ([knapsack.cloud](https://knapsack.cloud/)) — enterprise.

См. [`../05_design_systems/design_tokens.md`](../05_design_systems/design_tokens.md), [`../05_design_systems/documentation_governance.md`](../05_design_systems/documentation_governance.md).

---

## 9. Pipeline end-to-end (целевой 2026)

```
┌──────────────────┐
│  Figma           │  ← дизайнер
│  - Variables     │
│  - Components    │
│  - Annotations   │
└────────┬─────────┘
         │  Tokens Studio sync
         ▼
┌──────────────────┐
│  GitHub repo     │
│  tokens.json     │
└────────┬─────────┘
         │  Style Dictionary build
         ▼
┌──────────────────┐
│  npm @ds/tokens  │
│  CSS / iOS / etc │
└────────┬─────────┘
         │  consumed by
         ▼
┌──────────────────┐
│  React app +     │
│  Component lib   │  ← @ds/components (Button, Input...)
│  + Storybook     │
└────────┬─────────┘
         │  Code Connect publishes
         ▼
┌──────────────────┐
│  Figma Dev Mode  │  ← dev видит реальный код
│  + MCP server    │  ← AI читает actual values
└────────┬─────────┘
         │  PR
         ▼
┌──────────────────┐
│  Chromatic       │  ← visual regression
│  Storybook deploy│
└──────────────────┘
```

Это setup для senior+ команды. Junior/middle обычно не отвечает за весь pipeline, но должен понимать структуру.

---

## 10. Что дизайнер кладёт в handoff (checklist)

Перед «ready for dev» frame должен иметь:

- [ ] Все states нарисованы (default, hover, focus, active, disabled, loading, error, empty).
- [ ] Variables использованы (не hex hardcoded).
- [ ] Components использованы (не custom rect для button).
- [ ] Auto Layout, не absolute positioning.
- [ ] Annotations для:
  - [ ] Animation timing (`250ms ease-out`)
  - [ ] Loading behavior (skeleton, spinner, optimistic UI?)
  - [ ] Error message wording
  - [ ] Validation rules
  - [ ] Empty state copy
- [ ] A11y notes:
  - [ ] Heading structure (h1, h2 …)
  - [ ] Tab order indicators
  - [ ] ARIA roles/labels для нестандартных компонент
  - [ ] Live region для dynamic updates
  - [ ] Focus return после modal close
- [ ] Responsive frames (mobile / tablet / desktop) если применимо.
- [ ] Edge content: long names, RTL, zero items, max items.
- [ ] Code Connect linked (если component senior'ом мейнтейнится).
- [ ] Sections с status «Ready for dev».
- [ ] Compare changes к предыдущей версии (highlight diffs).

См. [`../06_accessibility/keyboard_screenreader_aria.md`](../06_accessibility/keyboard_screenreader_aria.md), [`../03_ux_design/empty_error_loading_states.md`](../03_ux_design/empty_error_loading_states.md).

---

## 11. Async handoff workflow (для distributed team)

1. **Design walkthrough Loom** (5 min): дизайнер показывает экран, объясняет интерактивность, тонкости.
2. **Figma file**: ссылка на section с «Ready for dev».
3. **Linear/Jira ticket**: link на Figma + Loom + acceptance criteria.
4. **Async Q&A**: dev оставляет comments в Figma → дизайнер отвечает в течение 1 рабочего дня.
5. **Sync если нужно**: только если 3+ comment threads → 30-мин Zoom.

Это ускоряет vs. «один общий sync на каждое feature» в 2-3 раза.

---

## 12. Monitoring drift

«Drift» = расхождение между Figma и production. Через 6 месяцев без контроля — design system становится фикцией.

### 12.1 Drift detection

- **Chromatic** ловит visual diff в коде.
- **Storybook addon-designs** показывает Figma frame рядом со story — quick eyeball check.
- **Code Connect** + CI step: если token name в Figma больше нет в коде — fail build.
- **Manual quarterly audit**: дизайнер проходит ключевые экраны live vs Figma.

### 12.2 Source of truth

Жёсткое правило: **код — source of truth, не Figma**. Если в коде Button имеет padding 12, а в Figma — 16, дизайнер обновляет Figma.

(Альтернатива «Figma source of truth» — работает только если Tokens Studio + Code Connect полностью настроены и все изменения идут через Figma.)

---

## 13. Бюджеты

### Solo / freelance
- Figma Pro $16, без Dev Mode dev seats (клиенту дай view-only link).
- Storybook free.
- Chromatic free tier.
- Без Tokens Studio (overkill).

**~$16/мес.**

### Middle in-house
- Figma Pro $16.
- Возможно Storybook + Chromatic free от eng team.

**Команда платит больше, но дизайнер ничего сам.**

### Senior product team (10-30 человек)
- Figma Org $55/seat.
- Dev seats $25 × N (devs).
- Tokens Studio $49 × дизайнеров.
- Storybook + Chromatic Pro $149.
- zeroheight $30/editor.

**~$2-5K/мес для команды.**

### Enterprise
- Figma Enterprise $90/seat.
- Supernova / Knapsack.
- Chromatic Enterprise.
- Specify.
- Custom CI.

**$10-50K/year на handoff stack.**

---

## 14. Red flags

1. **«Скриншот в Slack» как handoff** — нет version control, нет inspect, нет doc.
2. **Дизайнер не открывает Storybook** — не видит, что реально в проде.
3. **Token наказан в одном месте, в Figma и в коде разный** — drift.
4. **Code Connect setup есть, но никто не обновляет mappings** — fake handoff.
5. **MCP setup есть, но нет правильного DS контекста** — AI ген slop.
6. **Storybook есть, но без a11y addon** — ловишь contrast только в production.
7. **Chromatic есть, но никто не review diffs** — false sense of safety.
8. **«Ready for dev» помечают всё подряд** — статус теряет смысл.
9. **Annotation для очевидного, не для важного** — dev игнорирует.
10. **Async-only handoff без Loom-walkthrough** — для сложных features dev теряется в нюансах.
11. **Не учитывать Edge states в handoff** — production падает на пустом списке.
12. **Token-rename без deprecation** — все consumers ломаются одновременно.

---

## 15. Cheat-sheet

```
HANDOFF = pipeline, не файл
Figma → Code Connect → MCP → Storybook → Chromatic → prod

DEV MODE essentials
- Inspect (size, colors, type)
- Variables view
- Annotations
- Sections + Ready for dev
- Code Connect mappings
- Compare changes

CODE CONNECT
- Связывает Figma component с реальным React/Vue/Swift
- npm @figma/code-connect
- CI publish step

MCP (open beta 03/2026)
- IDE → Figma direct
- Real variables / real components
- Cursor / Claude Code support

STORYBOOK 8+
- CSF 3
- Args + Controls
- Play functions
- Addons: a11y, designs, docs

CHROMATIC
- Visual regression per PR
- Cross-browser × viewport
- Free 5K snapshots/мес
- Pro $149

DRIFT prevention
- Code = source of truth
- Quarterly audit
- Storybook addon-designs (Figma side-by-side)
```

---

## 16. Further reading

- [Figma Dev Mode docs](https://help.figma.com/hc/en-us/articles/15023124644247-Guide-to-Dev-Mode).
- [Figma Code Connect](https://www.figma.com/code-connect-docs/).
- [Figma MCP server blog](https://www.figma.com/blog/introducing-figma-mcp-server/).
- [Storybook 8 docs](https://storybook.js.org/docs).
- [Storybook CSF 3 introduction](https://storybook.js.org/blog/component-story-format-3-0/).
- [Chromatic — Visual testing handbook](https://www.chromatic.com/blog/visual-testing-handbook/).
- [Style Dictionary docs](https://styledictionary.com/).
- [Tokens Studio docs](https://docs.tokens.studio/).
- [Brad Frost — DS as a product](https://bradfrost.com/blog/post/your-design-system-is-trying-to-do-too-much/).
- [Nathan Curtis — Design Tokens Guide](https://medium.com/eightshapes-llc/tagged/design-tokens).
- [Smashing — Design ↔ Code workflows](https://www.smashingmagazine.com/category/design-systems).

---

## Cross-references

- [`01_stack_by_seniority.md`](01_stack_by_seniority.md) — handoff в общем стеке
- [`02_figma_mastery.md`](02_figma_mastery.md) — Figma как первоисточник
- [`03_prototyping_tools.md`](03_prototyping_tools.md) — handoff после prototype
- [`../05_design_systems/design_tokens.md`](../05_design_systems/design_tokens.md) — token architecture
- [`../05_design_systems/component_architecture.md`](../05_design_systems/component_architecture.md) — components
- [`../05_design_systems/documentation_governance.md`](../05_design_systems/documentation_governance.md) — docs / governance
- [`../06_accessibility/keyboard_screenreader_aria.md`](../06_accessibility/keyboard_screenreader_aria.md) — a11y handoff spec
- [`../11_practice_workflow/dev_handoff_qa.md`](../11_practice_workflow/dev_handoff_qa.md) — process
- [`../09_ai_design_tools/ai_augmented_workflow.md`](../09_ai_design_tools/ai_augmented_workflow.md) — AI в handoff
- [`../09_ai_design_tools/figma_ai_suite.md`](../09_ai_design_tools/figma_ai_suite.md) — Figma MCP
- [`../09_ai_design_tools/claude_ecosystem.md`](../09_ai_design_tools/claude_ecosystem.md) — Claude Code + MCP

---

## Changelog

- **2026-04-20** — создан. Dev Mode + Code Connect + MCP server (open beta 03/2026), Storybook 8+ CSF 3 + addons, Chromatic visual regression, Zeplin legacy, Style Dictionary / Tokens Studio / Specify / Supernova, end-to-end pipeline, drift prevention, чек-листы.
