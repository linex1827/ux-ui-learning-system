# Storybook 9 + Chromatic — production workflow для UI engineering

## TL;DR

**Storybook 9** (release jun 2025) — UI component workshop: build/test/document компоненты в isolation. **9.0** — переписан testing slot на Vitest, встроены **Visual / Interaction / Accessibility** тесты, размер пакета **в 2 раза меньше** чем Storybook 8, поддержка React Native + Svelte 5. **Chromatic** (от создателей Storybook) — managed visual regression testing across browsers/viewports/themes. Snapshot-based: каждый PR diff'ится pixel-perfect с baseline. **Pricing 2026:** Free 5K snapshots/mo, Pro $149/mo, Enterprise custom. **Setup:** `npx storybook@latest init` + `npx chromatic --project-token=X` + GitHub Actions YAML на 15 строк. **Когда брать:** ≥10 reusable components в проде или дизайн-система. Без Storybook — Chromatic не имеет смысла.

---

## 1. Зачем эта пара существует

### 1.1 Проблема, которую решают

В реальном продукте кнопка имеет:
- 4 variants (primary/secondary/ghost/destructive)
- 3 sizes (sm/md/lg)
- 4 states (default/hover/focus/disabled)
- 2 themes (light/dark)
- 3 viewports (mobile/tablet/desktop)
- иногда RTL вариант

= **288 visual permutations** для одного компонента. Никто не проверит руками после каждого commit'а. Visual regression — багу заметишь только когда дизайнер откроет страницу через неделю.

**Storybook + Chromatic** автоматизируют: каждая permutation = stories, на CI снимаются screenshots, diff с baseline.

Backend-аналогия: Storybook = unit tests для UI (компонент в изоляции). Chromatic = snapshot testing + visual regression CI (как Jest snapshots, но для скриншотов).

### 1.2 Кто использует в проде

- **Stripe** — design system публичный Storybook, used internally + externally
- **Atlassian** — Storybook для всех Atlassian Design System компонентов
- **GitHub** — Primer DS на Storybook
- **Shopify** — Polaris компоненты публикуются с Storybook + Chromatic
- **Microsoft** — Fluent UI 2 React components
- **Linear, Vercel, Cal.com, Mux** — internal DS на Storybook

Если в продукте есть DS — Storybook стандарт. Альтернативы (Ladle, Histoire) существуют но узкие.

---

## 2. Storybook 9 — что нового (release jun 2025)

### 2.1 Headline features

#### A. Storybook Test (Vitest partnership)
Раньше: separate runner (`@storybook/test-runner`) для interaction-tests, плюс a11y-addon, плюс Chromatic для visual.

Теперь: **единый Test widget** в sidebar Storybook UI. Один клик — запускается:
- **Interaction tests** (Vitest + `@storybook/testing-library`)
- **Accessibility tests** (axe-core integration)
- **Visual tests** (опционально через Chromatic plugin)

```tsx
// Button.stories.tsx
import { expect, fn, userEvent, within } from '@storybook/test';

export const ClickHandler = {
  args: { onClick: fn() },
  play: async ({ canvasElement, args }) => {
    const canvas = within(canvasElement);
    await userEvent.click(canvas.getByRole('button'));
    await expect(args.onClick).toHaveBeenCalledOnce();
  },
};
```

В Test widget — зелёная галочка / красный X на каждом story.

#### B. Test coverage
Storybook посчитает какие функции / branches / lines покрыты твоими stories. Coverage для UI без отдельного фреймворка.

#### C. 50% меньше размер
Storybook 9 — half the size of v8. Flatter dependency tree, faster install, fewer conflicts с другими dev-deps.

#### D. Watch mode
Сохранил файл — тесты перезапустились. Local feedback loop как у Vitest для unit tests.

#### E. Svelte 5 + React Native
Полная поддержка Svelte 5 runes/snippets, добавлен React Native rendering.

### 2.2 Что осталось от прежних Storybook

- **Stories format** — `Component.stories.tsx`, default export + named exports
- **Args, ArgTypes, controls** — UI для interactive props
- **Addons ecosystem** — accessibility, viewport, themes, backgrounds, etc.
- **MDX docs** — рядом со stories пишешь MDX-документацию
- **Composition** — несколько Storybook'ов могут композироваться в один

### 2.3 Stories — concept

```tsx
// src/components/Button/Button.stories.tsx
import type { Meta, StoryObj } from '@storybook/react';
import { Button } from './Button';

const meta: Meta<typeof Button> = {
  component: Button,
  title: 'UI/Button',
  args: {
    children: 'Click me',
    variant: 'primary',
  },
  argTypes: {
    variant: { control: 'select', options: ['primary', 'secondary', 'ghost'] },
    size: { control: 'select', options: ['sm', 'md', 'lg'] },
  },
};

export default meta;
type Story = StoryObj<typeof Button>;

export const Primary: Story = {};

export const Secondary: Story = {
  args: { variant: 'secondary' },
};

export const AllSizes: Story = {
  render: () => (
    <div style={{ display: 'flex', gap: 8 }}>
      <Button size="sm">Small</Button>
      <Button size="md">Medium</Button>
      <Button size="lg">Large</Button>
    </div>
  ),
};

export const Loading: Story = {
  args: { loading: true, children: 'Submitting...' },
};

export const WithInteraction: Story = {
  play: async ({ canvasElement }) => {
    const canvas = within(canvasElement);
    await userEvent.click(canvas.getByRole('button'));
  },
};
```

Каждый named export = отдельная story. Появляется в sidebar Storybook'а.

---

## 3. Chromatic — visual regression as a service

### 3.1 Что делает

Принимает Storybook build → деплоит как hosted preview → снимает screenshot каждой story (по browser/viewport/theme) → сравнивает с baseline → показывает diffs.

### 3.2 Workflow

1. **Push commit** в фичу-ветку
2. CI запускает `npx chromatic` → builds Storybook → uploads
3. Chromatic снимает screenshots всех stories
4. Сравнивает с baseline (последний approved snapshot)
5. PR check: «X visual changes detected» с link
6. Designer/dev открывает Chromatic UI → review side-by-side diffs
7. Approve → новый baseline, или Reject → fix code

### 3.3 Cross-browser / viewport / theme

В `chromatic` config указываешь:
```ts
// .storybook/preview.ts
export const parameters = {
  chromatic: {
    viewports: [320, 768, 1280],
    modes: {
      light: { theme: 'light' },
      dark: { theme: 'dark' },
    },
  },
};
```

Chromatic снимет: 3 viewports × 2 themes = 6 screenshots на каждый story.

Browser support: Chromium (default Free), Firefox, Safari, Edge (Pro+).

### 3.4 TurboSnap

Smart feature: при PR Chromatic анализирует git changes → перезапускает только те stories, которые потенциально affected (через imports graph). Снижает snapshot count на 80–95% обычно.

### 3.5 Pricing 2026

| План | Цена | Snapshots/mo | Browsers |
|------|------|--------------|----------|
| **Free** | $0 | 5,000 | Chromium |
| **Pro** | $149/mo | 35,000 | Chromium + Firefox |
| **Enterprise** | Custom | Unlimited | All + custom SLA |

Overage: ~$0.005 per extra snapshot на Pro, лучше rate на Enterprise (~$0.002–0.004).

**5K на Free — это ~150 stories × 30 commits/mo** — для small open-source проекта хватает.

**35K на Pro** — production team с DS обычно ест 50K+. Знаменитая [история ComplyAdvantage](https://technology.complyadvantage.com/how-we-cut-our-chromatic-costs-by-60-a-visual-testing-optimisation-story/) о снижении затрат на 60% через TurboSnap.

### 3.6 Sources

- [Chromatic pricing](https://www.chromatic.com/pricing) — официальные планы
- Pricing details обновляются — проверь на момент purchase

<!-- CONFIDENCE: HIGH — pricing проверен на 2026-04, может измениться -->

---

## 4. Setup — minimal viable workflow

### 4.1 Day 1: install Storybook 9

В существующий React/Vue/Svelte проект:

```bash
npx storybook@latest init
```

Установит Storybook 9, добавит scripts в `package.json`:
- `npm run storybook` — local dev server (`localhost:6006`)
- `npm run build-storybook` — статический build в `storybook-static/`

Создаст example stories — удали или замени.

### 4.2 Day 1.5: первые 3–5 stories

Возьми наиболее used компоненты — Button, Input, Card. Для каждого 5–10 stories покрывая:
- Default
- Each variant
- Each size
- Disabled / loading / error states
- Edge cases (very long text, no children, etc)

```bash
npm run storybook
```

Открыл в браузере, кликнул по каждой story — мини-acceptance test.

### 4.3 Day 2: Chromatic signup + first publish

```bash
# Signup на chromatic.com (с GitHub login)
# Создай проект, копируй project token

npm i -D chromatic
npx chromatic --project-token=<token>
```

Первый run upload'нёт ~150 snapshots, заведёт baseline. Получишь URL: `https://yourproject.chromatic.com`.

### 4.4 Day 3: GitHub Actions CI

Создай `.github/workflows/chromatic.yml`:

```yaml
name: Chromatic
on: push  # not pull_request — баги с baseline иначе

jobs:
  chromatic:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0  # CRITICAL — Chromatic нужна вся git history

      - uses: actions/setup-node@v4
        with:
          node-version: '20'

      - run: npm ci

      - uses: chromaui/action@latest
        with:
          projectToken: ${{ secrets.CHROMATIC_PROJECT_TOKEN }}
          token: ${{ secrets.GITHUB_TOKEN }}
          exitZeroOnChanges: true  # не failить PR на первом diff
```

Добавить `CHROMATIC_PROJECT_TOKEN` в repo secrets.

**Critical:** `fetch-depth: 0` — без этого Chromatic не сможет рассчитать changes vs baseline и постоянно показывает «no baseline».

### 4.5 Day 4: review + branch protection

В GitHub → Settings → Branches → main → require status check `Chromatic`. Без approved visual changes PR не мержится.

В Chromatic → Project settings → Branch protection: require **at least 1 reviewer** на visual changes.

### 4.6 Outcome после недели

- Каждый PR показывает 0–N visual changes
- Designer/dev review side-by-side
- Refactor с уверенностью — Chromatic покажет если что-то сломалось
- Новые компоненты сразу documented в Storybook

---

## 5. Полный CI workflow с Storybook 9 testing

```yaml
name: CI

on: [push, pull_request]

jobs:
  test-unit:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
      - run: npm ci
      - run: npm run test            # Vitest unit tests

  test-storybook:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
      - run: npm ci
      - run: npm run build-storybook
      - run: npx playwright install --with-deps chromium
      - run: npx http-server storybook-static --port 6006 &
      - run: npx wait-on http://localhost:6006
      - run: npm run test-storybook  # interaction + a11y tests

  visual-regression:
    runs-on: ubuntu-latest
    needs: test-storybook
    steps:
      - uses: actions/checkout@v4
        with: { fetch-depth: 0 }
      - uses: actions/setup-node@v4
      - run: npm ci
      - uses: chromaui/action@latest
        with:
          projectToken: ${{ secrets.CHROMATIC_PROJECT_TOKEN }}
          token: ${{ secrets.GITHUB_TOKEN }}

  lighthouse:
    runs-on: ubuntu-latest
    needs: test-storybook
    steps:
      - uses: actions/checkout@v4
      - run: npm ci
      - run: npm run build-storybook
      - uses: treosh/lighthouse-ci-action@v11
        with:
          urls: 'http://localhost:6006'
          uploadArtifacts: true
```

**Stack:** unit (Vitest) → component (Storybook test) → visual (Chromatic) → perf (Lighthouse). Полное coverage для UI.

---

## 6. Документация компонентов через MDX

В Storybook MDX-файлы рядом со stories дают rich docs:

```mdx
{/* Button.mdx */}
import { Meta, Canvas, Story, Controls } from '@storybook/blocks';
import * as ButtonStories from './Button.stories';

<Meta of={ButtonStories} />

# Button

Primary call-to-action в формах и hero sections.

## Когда использовать

- Submit формы (`variant="primary"`)
- Secondary actions рядом с Primary (`variant="secondary"`)
- Inline action в тексте (`variant="ghost"`)
- Destructive (`variant="destructive"`) — delete, cancel subscription

## Основные варианты

<Canvas of={ButtonStories.AllVariants} />

## Sizes

<Canvas of={ButtonStories.AllSizes} />

## Props

<Controls of={ButtonStories.Primary} />

## Accessibility

- Keyboard: focusable, Enter/Space activate
- ARIA: `role="button"` (по дефолту через `<button>`)
- Disabled state: `aria-disabled="true"` + visual desaturation
- Color contrast: текст vs фон ≥ 4.5:1 для всех variants (см. tokens.css)

## Anti-patterns

- Не использовать Button для navigation. Используй `<Link>` (semantic + native browser behavior).
- Не более одного Primary на screen — нарушает visual hierarchy.
```

Получаешь публикуемую DS-документацию на `https://storybook.yourorg.com/` через build + deploy в Netlify/Vercel/GitHub Pages.

---

## 7. Production patterns на 2026

### 7.1 Co-location stories с компонентом

```
src/components/Button/
├── Button.tsx
├── Button.stories.tsx
├── Button.mdx
├── Button.test.tsx
├── Button.figma.ts        ← Code Connect mapping
└── index.ts
```

Один component = всё в одной папке. PR с component change включает обновлённые stories.

### 7.2 Stories для каждого state, не только happy path

```tsx
// Bad: только default
export const Default: Story = {};

// Good: покрытие всех состояний
export const Default: Story = {};
export const Loading: Story = { args: { loading: true } };
export const Error: Story = { args: { error: 'Network failed' } };
export const Empty: Story = { args: { items: [] } };
export const LongContent: Story = { args: { items: longList } };
```

Чем больше stories — тем больше Chromatic ловит регрессии.

### 7.3 Composite stories для layouts

Не только atomic компоненты, но и **realistic combinations**:

```tsx
// LoginForm.stories.tsx — composition Input + Button + Card
export const StandardLogin: Story = {
  render: () => (
    <Card>
      <CardHeader>Sign in</CardHeader>
      <CardBody>
        <Input label="Email" type="email" />
        <Input label="Password" type="password" />
      </CardBody>
      <CardFooter>
        <Button variant="primary" fullWidth>Sign in</Button>
      </CardFooter>
    </Card>
  ),
};
```

### 7.4 Themes / dark mode coverage

Сделать все основные stories с явным переключением:

```tsx
// .storybook/preview.ts
export const globalTypes = {
  theme: {
    name: 'Theme',
    toolbar: {
      icon: 'circlehollow',
      items: ['light', 'dark'],
    },
  },
};
```

Chromatic снимает обе темы автоматически если modes настроены.

### 7.5 Code Connect интеграция

Каждый component — `*.figma.ts` рядом → Figma Dev Mode показывает реальный snippet вашего компонента. Один источник правды для design + dev.

См. `figma_dev_mode_deep.md` для setup.

---

## 8. Альтернативы и trade-off'ы

### 8.1 Visual regression alternatives

| Tool | Плюсы vs Chromatic | Минусы |
|------|---------------------|--------|
| **Percy (BrowserStack)** | Корпоративный stack | Дороже, 2x overage rate |
| **Loki** | Free, open-source | Self-hosted, slower setup |
| **Argos** | Cheaper Pro tier | Меньше browsers/features |
| **Playwright visual** | Без external service | Manual baseline management |
| **Self-hosted Reg** | Full control | Maintenance overhead |

**Рекомендация 2026:** Chromatic для professional team с бюджетом, Loki / Playwright visual для side projects.

### 8.2 Storybook alternatives

| Tool | Когда лучше |
|------|-------------|
| **Ladle** | Vite-only, минимализм, быстрее dev |
| **Histoire** | Vue/Svelte-focused, lightweight |
| **Pajamas** (GitLab) | Только если уже в GitLab |
| **Storybook 9** | Default. Самая большая ecosystem, addons, integrations |

Default — Storybook. Альтернативы для specific needs.

---

## 9. Pricing math для small team

### 9.1 Сценарий: 5-person team, ~30 components, ~200 stories

**Stories × commits в месяц = snapshots:**
- 200 stories × ~50 PRs/month × 1 viewport × 1 theme = 10,000 snapshots/mo
- С TurboSnap (~85% reduction): **~1,500 snapshots/mo** → влезает в Free

**Но если включить:**
- 3 viewports = ×3
- 2 themes = ×2
- 2 browsers = ×2

**Total:** 10,000 × 12 = 120,000 snapshots → **Pro план $149/mo, плюс overage** или Enterprise.

**Стратегия экономии:**
- TurboSnap включить (бесплатно, экономит 80%+)
- `chromatic.modes` — только для critical components, не для всех
- `chromatic.disableSnapshot: true` на trivial stories
- `--only-changed` flag на CI (если без TurboSnap)

### 9.2 Стоимость workflow в год

- Chromatic Pro: $149 × 12 = **$1,788/year**
- Storybook: free
- GitHub Actions CI: free на public, paid by minutes на private (~50/mo)

= **~$2,000/year** для small team. Сравнимо с одним JIRA Premium seat. Окупается первой не-найденной регрессией в проде.

---

## 10. Red flags и pitfalls

1. **Stories без visual coverage** — написал `<Button>` story, но не сделал «with icon», «long text», «disabled». Регрессия проходит.
2. **Не настроен `fetch-depth: 0`** в GitHub Actions — Chromatic постоянно жалуется на «no baseline». Самая частая ошибка setup'а.
3. **Pull_request trigger вместо push** — может сломать baseline tracking. Используй push events.
4. **5K snapshots Free выйдут на 10-й день месяца** — нужен Pro или TurboSnap.
5. **Stories для каждой возможной комбинации** — 200 components × все combinations = десятки тысяч snapshots, дорого. Покрывай **state transitions** и **edge cases**, не Cartesian product.
6. **MDX docs в каждой story = разрастается** — pick MDX только для shared компонентов, для one-off — TypeDoc + autoGenerate.
7. **Chromatic как replacement для unit-тестов** — нет, это VR. Логику тестируй Vitest, UI — Storybook + Chromatic.
8. **Деплой Storybook на public URL без auth** — открытый source code competitor. Используй Vercel/Netlify password protection или Chromatic Hosted (auth-gated).
9. **Не маркать `chromatic.disableSnapshot`** на анимациях — анимация вечно «changes» каждый snapshot. Disable или Wait-state.
10. **Storybook без поддержки команды** — designer не открывает Storybook → docs устаревают. Делай weekly UI review через Storybook.

---

## Further reading

- [Storybook 9 release notes](https://storybook.js.org/announce/sb9) — официальный анонс
- [Storybook 9 docs](https://storybook.js.org/docs) — полная документация
- [Storybook Test introduction](https://storybook.js.org/docs/writing-tests/test-runner) — Vitest integration
- [Chromatic official site](https://www.chromatic.com/) — overview
- [Chromatic pricing](https://www.chromatic.com/pricing) — actual plans
- [Chromatic GitHub Actions guide](https://www.chromatic.com/docs/github-actions/) — CI setup
- [Chromatic action repo](https://github.com/chromaui/action) — официальный GitHub Action
- [Storybook + Chromatic в CI/CD (Dina Muscanell)](https://dina-muscanell.com/blog/2023-10-18-adding-storybook-to-ci-cd) — practical guide
- [How ComplyAdvantage cut Chromatic costs by 60%](https://technology.complyadvantage.com/how-we-cut-our-chromatic-costs-by-60-a-visual-testing-optimisation-story/) — оптимизация snapshots
- [Storybook Test Runner guide](https://storybook.js.org/tutorials/ui-testing-handbook/react/en/automate/) — interaction tests on CI

## Cross-references

- `../07_design_tools/handoff_devmode_storybook.md` — общее место Storybook в handoff workflow
- `../07_design_tools/figma_dev_mode_deep.md` — Code Connect mapping в `*.figma.ts` рядом со stories
- `../05_design_systems/component_architecture.md` — где Storybook в DS-архитектуре
- `../05_design_systems/documentation_governance.md` — Storybook + MDX как DS docs

## Changelog

- 2026-05-03 — создан
