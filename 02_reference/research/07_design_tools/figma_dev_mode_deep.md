# Figma Dev Mode — deep practical guide на 2026

## TL;DR

Dev Mode — отдельный режим Figma для разработчиков. **Что внутри:** Inspect (CSS/iOS/Android значения), Specs (measurements), Code suggestions (auto-generated React/Swift/Kotlin), Code Connect (mapping Figma component → real React component), MCP Server (для Claude Code, Cursor, Copilot, Windsurf). **Pricing 2026:** Dev seat $25/month (annual). Full seat выше. Free Starter — лимит 6 MCP tool calls/month. Paid plans с Dev/Full seat — rate limits Tier 1 REST API. **Workflow:** дизайнер маркает sections «Ready for dev» → разраб входит в Dev Mode → видит specs + Code Connect-snippet'ы → копирует в IDE / делегирует MCP-агенту. **Vs Zeplin:** Dev Mode внутри Figma (всегда in sync), Zeplin отдельная платформа (locked snapshots, лучше handoff контракт). 2026 default = Dev Mode для большинства, Zeplin для команд где нужна жёсткая граница «design freeze».

---

## 1. Что такое Dev Mode и зачем

**Dev Mode** — отдельная вью внутри Figma для роли «developer». Появился apr 2024, к 2026 стал production-ready ecosystem с MCP-server и Code Connect.

**Цель:** перестать гонять design→code через скриншоты и слова. Дать разрабу:
- Точные measurements (px/dp/pt)
- Color values в нужном формате (HEX, RGB, HSL, CSS variables)
- Token references если связаны с дизайн-системой
- Auto-generated code snippets
- Mapping на real components в репо

Backend-аналогия: Dev Mode = OpenAPI документация для дизайна. Раньше — слово «у нас отступ 16-ish». Теперь — `padding: 16px; gap: var(--space-4)`.

---

## 2. Anatomy: что видишь в Dev Mode

### 2.1 Toggle и доступ

- **Шортcut:** `Shift + D` в любом Figma-файле
- **UI:** Top bar получает Dev/Design toggle, левая панель упрощается, правая Inspect расширяется
- **Доступ:** Dev seat или Full seat на paid plans; Starter / View / Collab — лимит 6 MCP tool calls/month

### 2.2 Tabs / panels

#### A. Inspect panel
Главный экран. При выборе слоя показывает:
- **Layout** — width, height, position (auto-layout детали: gap, padding, alignment)
- **Typography** — font family, size, weight, line-height, letter-spacing (numeric и percentage variants)
- **Color** — fills, strokes (HEX, RGB, HSL, CSS-variables если bound к Figma Variables)
- **Effects** — shadow, blur, opacity
- **Variables** — если слой использует Figma Variables, показывает токен-имя
- **Component properties** — variants, instance overrides

#### B. Code section
Ниже Inspect. Auto-generated snippet:
- React + CSS / Tailwind / styled-components (выбор)
- iOS Swift / SwiftUI
- Android Compose / XML
- Plain CSS / Flutter

**Quality 2026:** улучшено vs 2024, но всё ещё «отправная точка», не production-ready (особенно для сложного auto-layout). Code Connect делает это лучше.

#### C. Code Connect snippet
Если компонент имеет Code Connect mapping — показывается **реальный snippet из репо**, не auto-generated.

Например, дизайнер вставил Button в Figma; в репо есть `Button.tsx` с Code Connect → Dev Mode показывает:
```tsx
<Button variant="primary" size="lg">Submit</Button>
```
Вместо bloated CSS блока на 30 строк.

#### D. Annotations
Дизайнер может оставлять **аннотации** прямо на canvas — стрелки на элементах с пометками («loading state showed here», «accessibility: announce status»). Разраб видит при выборе.

#### E. Status: «Ready for dev»
Sections можно маркать готовыми. Появляется Ready-for-dev список — разраб видит «что мне работать сегодня».

**Caveat:** маркировка не блокирует designer'а от изменений. Tooling показывает changed-since-marked, но никакой lock.

### 2.3 Variables в Inspect

При наведении на token-bound значение видишь:
- Имя token (`color/bg/primary`, `space/md`)
- Resolved значение в текущем mode (`#3B82F6` для light)
- Доступные modes (`light`, `dark`)

**Limitation:** Number variables (числа, dimensions) показываются. **String variables не отображаются**, потому что часто нет CSS-эквивалента.

---

## 3. Code Connect — production-grade handoff

### 3.1 Что это

Code Connect — мост между Figma компонентом и реальным компонентом в репозитории. Вместо auto-generated кода Dev Mode показывает копи-paste-ready snippet, использующий ваши props.

### 3.2 Два варианта setup

#### A. Code Connect UI (no-code, в Figma)
- Дизайнер/dev открывает Figma → правая панель → Code Connect → Add mapping
- Вставляет import path и пример использования
- Mapping живёт в Figma cloud
- Pro: быстрая инициализация, language-agnostic
- Con: less version control, легко рассинхронизироваться с кодом

#### B. Code Connect CLI (`.figma.ts` файлы)
- Для каждого компонента создаёшь `Button.figma.ts` рядом с `Button.tsx`
- Файл коммитится в репо, версионируется с кодом
- CLI пушит mapping в Figma при CI/CD
- Pro: source-of-truth in repo, PR review для mappings
- Con: setup сложнее, ограничено на TS/JS/Swift/Kotlin/SwiftUI/Compose

### 3.3 Пример Code Connect для React

```ts
// src/components/Button/Button.figma.ts
import { figma } from '@figma/code-connect';
import { Button } from './Button';

figma.connect(Button, 'https://figma.com/file/abc123?node-id=42:0', {
  props: {
    variant: figma.enum('Variant', {
      Primary: 'primary',
      Secondary: 'secondary',
      Ghost: 'ghost',
    }),
    size: figma.enum('Size', {
      Small: 'sm',
      Medium: 'md',
      Large: 'lg',
    }),
    label: figma.string('Label'),
    disabled: figma.boolean('Disabled'),
  },
  example: ({ variant, size, label, disabled }) => (
    <Button variant={variant} size={size} disabled={disabled}>
      {label}
    </Button>
  ),
});
```

**Что произойдёт:** в Dev Mode при выборе `Button` инстанса с variant=Primary, Size=Large, Label="Submit", Disabled=false:
```tsx
<Button variant="primary" size="lg" disabled={false}>
  Submit
</Button>
```

### 3.4 CLI workflow

```bash
# Install
npm i -D @figma/code-connect

# Init (создаст figma.config.json)
npx figma connect init

# Создать .figma.ts для компонентов
npx figma connect create --node-url=<figma-url>

# Опубликовать mappings в Figma
npx figma connect publish --token=<figma-personal-access-token>
```

В CI:
```yaml
- run: npx figma connect publish
  env:
    FIGMA_ACCESS_TOKEN: ${{ secrets.FIGMA_TOKEN }}
```

---

## 4. MCP Server — Figma → AI agents

### 4.1 Что это

MCP (Model Context Protocol) — стандарт для tools, доступных AI-агентам. Figma MCP server — даёт Claude Code, Cursor, Copilot, Windsurf доступ к Figma-файлам как контексту.

### 4.2 Архитектура

```
Figma file
    │
    ▼
Figma Desktop App (MCP server)
    │  ← порт по умолчанию 3845
    ▼
Claude Code / Cursor / Copilot
    │
    ▼
Generates code based on Figma context
```

Server запускается **внутри Figma Desktop app** — для work нужен установленный desktop client (не browser-only). Browser-version MCP может быть позже, на 2026 — desktop required.

### 4.3 Что получает агент

При запросе «implement this Figma frame» агент через MCP получает:
- Структура frame (auto-layout tree, children)
- Resolved токены (если bound к Figma Variables)
- Code Connect mappings (если есть)
- Component metadata
- Image references (downloads)

### 4.4 Setup для Claude Code

```bash
# В Claude Code добавить MCP server
claude mcp add figma -- /path/to/figma-mcp-server
```

Документация: [Claude Code и Figma](https://help.figma.com/hc/en-us/articles/39888612464151-Claude-Code-and-Figma-Set-up-the-MCP-server).

### 4.5 Limits

- **Free Starter:** 6 tool calls/month
- **Dev/Full seat (Pro/Org/Enterprise):** Tier 1 REST API rate limits per minute
- **Write to Canvas:** в beta (free сейчас), станет paid usage-based

### 4.6 Реальный workflow с MCP

1. Дизайнер сделал новый screen в Figma
2. Маркирует «Ready for dev»
3. Разраб открывает Claude Code в репо
4. Команда: «implement frame X из Figma file Y, use our Button + Card components»
5. Claude через MCP читает frame + Code Connect mappings
6. Генерит JSX используя реальные компоненты репо
7. Разраб ревьюит / правит детали

Это **существенно сильнее** чем «скриншот → guess JSX». Code Connect — критично, без него агент будет догадываться.

---

## 5. Pricing на 2026

### 5.1 Seat types

| Seat | Доступ | Цена annual (на месяц) |
|------|--------|-------------------------|
| **View** | Read-only, comments | Free на любом плане |
| **Collab** | Comments + базовое prototyping | Free / в plan |
| **Dev** | Dev Mode + Inspect + Code Connect | $25 на Pro, выше на Org/Ent |
| **Full** | Design + Dev + всё | $25/$45/$75 в зависимости от плана |

<!-- CONFIDENCE: MEDIUM — точные suммы могут измениться, проверь figma.com/pricing на момент purchase -->

### 5.2 Plan tiers (apr 2026)

- **Starter** — Free. До 3 файлов, 3 пейджа на файл. Dev Mode доступ ограничен (6 MCP calls/mo).
- **Professional** — paid. Unlimited файлов, full Dev Mode, Code Connect, MCP rate-limited.
- **Organization** — для команд. SSO, advanced library management, design system analytics.
- **Enterprise** — для больших организаций. Audit logs, custom retention, security review.

### 5.3 Pricing controversy 2026

В 2024 Figma переделала pricing — Dev Mode стал отдельной paid feature, многие команды ругались. К 2026 устаканилось, но **бюджет на Figma вырос** для команд: дизайнер + 3 разраба = 4 Dev seats × $25 = $100/мес vs раньше Inspect был free.

Источник скандала: [Figma forum thread](https://forum.figma.com/share-your-feedback-26/new-dev-mode-seat-pricing-is-unacceptable-what-do-we-do-now-8322).

---

## 6. Workflow: design → code на 2026

### 6.1 Полный цикл

```
1. DESIGNER в Figma
   - создаёт frame
   - использует components из shared library
   - применяет Variables (tokens)
   - mark "Ready for dev"
   ▼
2. DEV открывает Figma → Dev Mode (Shift+D)
   - выбирает frame
   - inspect: tokens, measurements, code snippet
   - копирует Code Connect snippet
   ▼
3. DEV в IDE (VS Code / Cursor)
   - paste snippet
   - tweak props по необходимости
   - использует tokens из своего DS-package
   ▼
4. ALTERNATIVE: AI agent
   - в Claude Code: "implement frame X"
   - агент через MCP читает Figma context
   - генерит код используя Code Connect
   ▼
5. PR review
   - Storybook stories для нового компонента
   - Chromatic для visual regression
   - Designer ревьюит "matches design"
```

### 6.2 Когда какой подход

| Сценарий | Лучший подход |
|----------|---------------|
| Новый component не в DS | DEV inspects + manually пишет, добавляет Code Connect |
| Reuse existing component | Code Connect snippet → копи-paste |
| Сложный layout (dashboard) | AI agent через MCP + cleanup |
| Быстрый prototype landing | Figma Make / Stitch напрямую |
| Точная pixel-perfect анимация | Manual + animation library, MCP не помогает |

---

## 7. Vs Zeplin — fundamental differences

### 7.1 Pricing comparison

- **Zeplin:** $12/seat (или per-project flat fee)
- **Figma Dev Mode:** $25/seat (Pro), выше на Org/Ent

### 7.2 Approach difference

**Figma Dev Mode** — *встроено в design tool*. Always sync. Designer и dev смотрят на ту же файл. Pro: zero handoff overhead, design changes мгновенно видны. Con: «нет границы» — designer может изменить уже-в-разработке компонент и dev узнает по тому что код перестал matching.

**Zeplin** — *отдельная платформа handoff*. Дизайнер пушит snapshot в Zeplin. Snapshot **lock'ed** — не меняется пока designer не запушит новую версию. Pro: чёткий контракт, version history, designer и dev в разных tool'ах. Con: дополнительный шаг publish, extra subscription, может рассинхрониться.

### 7.3 Когда Zeplin лучше

- Большая команда где designer/dev разделены geographically + temporally
- Нужен жёсткий контракт «design freeze before dev»
- Multi-source design (Figma + Sketch + Adobe XD)
- Zeplin специфические фичи (project-organized handoff, не file-based)

### 7.4 Когда Figma Dev Mode лучше

- Команда уже в Figma
- Designer + dev часто общаются, готовы к live изменениям
- Бюджет позволяет ($25 vs $12 — но один tool вместо двух)
- Нужен Code Connect / MCP для AI workflow (Zeplin этого нет)

### 7.5 Detailed comparison

| Критерий | Figma Dev Mode | Zeplin |
|----------|----------------|--------|
| **Цена per seat** | $25 (Pro) | $12 |
| **Live sync с design** | ✓ | — (snapshot-based) |
| **Lock for «ready for dev»** | мягкий маркер | жёсткий snapshot lock |
| **Code Connect / MCP** | ✓ | — |
| **AI agent integration** | ✓ (MCP server) | — |
| **Multi-tool design source** | только Figma | Figma + Sketch + XD |
| **Version history с diffs** | через комментарии | structured per snapshot |
| **Organization флоу** | по файлам | по проектам |
| **Annotations** | ✓ | ✓ |
| **Style guide auto-generation** | базовое | extensive |

---

## 8. Practice: 1-day setup для small team

### 8.1 Day 1 — design system foundation

```
Утро:
- Создать Figma library с базовыми components (Button, Card, Input, Heading)
- Setup Figma Variables: color/spacing/typography tokens
- Publish library

День:
- В коде: создать @yourorg/ui-react package с теми же компонентами
- Установить @figma/code-connect
- npx figma connect init
```

### 8.2 Day 2 — Code Connect для каждого component

Для Button, Card, Input (3 компонента, 30 минут каждый):

```ts
// Button.figma.ts
import { figma } from '@figma/code-connect';
import { Button } from './Button';

figma.connect(Button, '<figma-url>', {
  props: { /* mappings */ },
  example: ({ ...props }) => <Button {...props} />,
});
```

```bash
npx figma connect publish
```

### 8.3 Day 3 — MCP setup и AI workflow

```bash
# Установить Figma MCP
# В Claude Code:
claude mcp add figma

# Тест: "implement /admin/dashboard frame from Figma file X"
```

### 8.4 Day 4 — CI integration

GitHub Actions:

```yaml
name: Update Code Connect mappings
on:
  push:
    branches: [main]
    paths: ['src/**/*.figma.ts']
jobs:
  publish:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
      - run: npm ci
      - run: npx figma connect publish
        env:
          FIGMA_ACCESS_TOKEN: ${{ secrets.FIGMA_TOKEN }}
```

### 8.5 Outcome

После 4 дней setup:
- Designer создаёт new screen → mark Ready for dev
- Dev в IDE: «implement screen X через Claude Code MCP»
- Агент использует ваши real components
- PR с Storybook story → Chromatic visual test
- Merge → новая фича в проде

Время на новый screen: 1 день вместо 1 недели.

---

## 9. Red flags и анти-паттерны

1. **Использовать auto-generated code как final** — он bloated, не использует ваши utility classes / DS компоненты. Всегда run через Code Connect или manual cleanup.
2. **Без Code Connect MCP-агент будет hallucinate** — придумает Button-компонент с своими props. Code Connect = ground truth.
3. **String Variables в Figma не показываются в Inspect** — не используй их для критичных values (label text), используй plain text.
4. **«Ready for dev» — soft marker, не блок** — designer может перерисовать без warning. Используй design tickets / changelog rituals.
5. **MCP rate limits на Free плане** — 6 calls/month. Для работы нужен Dev seat $25/mo.
6. **Code Connect UI (no-code) рассинхронизация** — mapping живёт в Figma cloud, не в репо. PR не показывает изменения. Используй CLI вариант для серьёзных проектов.
7. **Без shared library** — Inspect показывает исходные fills/strokes, не tokens. Сначала переведи дизайн на Variables, потом включай Dev Mode.
8. **Думать что Dev Mode = production code generator** — нет, это handoff layer. Production code пишется dev'ом, Dev Mode даёт specs + starting point.

---

## Further reading

- [Figma Dev Mode official page](https://www.figma.com/dev-mode/) — feature overview, demo
- [Guide to Dev Mode (Figma Help Center)](https://help.figma.com/hc/en-us/articles/15023124644247-Guide-to-Dev-Mode) — официальная документация
- [Guide to inspecting](https://help.figma.com/hc/en-us/articles/22012921621015-Guide-to-inspecting) — Inspect panel deep-dive
- [Code Connect documentation](https://help.figma.com/hc/en-us/articles/23920389749655-Code-Connect) — main docs
- [Code Connect for React](https://developers.figma.com/docs/code-connect/react/) — TS/React-specific guide
- [Figma MCP Server intro](https://www.figma.com/blog/introducing-figma-mcp-server/) — blog announcement
- [Guide to Figma MCP server](https://help.figma.com/hc/en-us/articles/32132100833559-Guide-to-the-Figma-MCP-server) — setup инструкция
- [MCP Server developer docs](https://developers.figma.com/docs/figma-mcp-server/) — для plugin-developer'ов
- [Figma MCP Catalog](https://www.figma.com/mcp-catalog/) — каталог доступных MCP-tools
- [Figma to Code: 2026 workflow](https://inhaq.com/blog/figma-to-code-design-engineer-workflow) — практический гид
- [Zeplin vs Dev Mode comparison (LogRocket)](https://blog.logrocket.com/ux-design/zeplin-design-handoff-figma-dev-mode/) — детальный анализ

## Cross-references

- `../07_design_tools/figma_mastery.md` — общее владение Figma (auto-layout, components, variants)
- `../07_design_tools/handoff_devmode_storybook.md` — handoff workflow с Storybook
- `../07_design_tools/zeroheight_zeplin_documentation.md` — Zeplin как альтернатива
- `../05_design_systems/dtcg_design_tokens_2026_state.md` — Variables в Dev Mode = tokens

## Changelog

- 2026-05-03 — создан
