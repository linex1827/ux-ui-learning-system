# 05 — Theming & Versioning: темы, semver, deprecation, migration

## TL;DR

Theming через **semantic tokens** — единственный способ, при котором smena темы не требует переписывания компонентов. Primitive остаётся, semantic rebind'ится на другие primitive, component ничего не знает. Для multi-brand / light-dark / high-contrast — один подход: несколько semantic-наборов. Versioning DS — **semver**: patch = bug fix, minor = non-breaking add, major = breaking (renamed token, removed component, API change). Deprecation policy: минимум 6 месяцев warning, migration guide, по возможности automated codemod (jscodeshift для JS, ts-morph для TypeScript). Chromatic visual regression — обязателен для любого DS с публичным использованием. Figma library publishing — через branching + Update to Latest. Variable collections и component versions в Figma поддерживают modes и semantic history.

---

## 1. Зачем theming и versioning — теория

Две большие задачи, которые решает зрелая DS:

1. **Theming** — поддержка одной и той же системы в разных визуальных контекстах: light/dark, multi-brand, high-contrast, WCAG variations, seasonal campaigns, white-label, OEM. Без theming каждый вариант — полная копия компонентов, умножение на ноль maintainability.

2. **Versioning** — поддержка эволюции DS во времени без поломки consumers. Без versioning каждый breaking change = auth tickets из 15 команд, потеря доверия, затяжные migrations. Версионирование — contract между DS и consumers.

**Backend-аналогия:**
- Theming ≈ multi-tenant config (same code, different configs per tenant).
- Versioning ≈ API versioning + deprecation policies + migration tooling.

---

## 2. Theming через semantic tokens: почему это работает

### 2.1 Проблема без semantic слоя

Допустим, компонент использует primitive напрямую:

```tsx
// ❌ плохо
<Button style={{ background: 'color-blue-500' }}>Save</Button>
```

Для dark theme нужно:
- Скопировать компонент (Button.dark.tsx).
- Или обернуть условием `theme === 'dark' ? 'color-blue-400' : 'color-blue-500'`.

Для brand-B:
- Ещё копия.

Для high-contrast:
- Ещё копия.

4 темы × 50 компонентов = 200 файлов.

### 2.2 Решение: semantic layer

```tsx
// ✓ хорошо
<Button style={{ background: 'var(--color-bg-primary)' }}>Save</Button>
```

`--color-bg-primary` — semantic token. В light theme он ссылается на `color-blue-500`, в dark — `color-blue-400`, в brand-B — `color-orange-600`.

Компонент не знает, какая тема. 50 компонентов × 4 темы = 50 файлов + 4 theme config.

### 2.3 Схема

```
┌───────────────────────────────────────────────┐
│ COMPONENTS                                    │
│  Button, Input, Card, ...                     │
│  потребляют ТОЛЬКО semantic tokens            │
└───────────────────────────────────────────────┘
                      │
        var(--color-bg-primary)
                      │
                      ▼
┌───────────────────────────────────────────────┐
│ SEMANTIC (THEMED LAYER)                       │
│  ┌──────────┬──────────┬──────────┬────────┐ │
│  │ Light    │ Dark     │ Brand-B  │ HC     │ │
│  ├──────────┼──────────┼──────────┼────────┤ │
│  │ bg-pri → │ bg-pri → │ bg-pri → │ bg-pri │ │
│  │ blue-500 │ blue-400 │ orange-600│ blue-700│
│  └──────────┴──────────┴──────────┴────────┘ │
└───────────────────────────────────────────────┘
                      │
                      ▼
┌───────────────────────────────────────────────┐
│ PRIMITIVE                                     │
│  color-blue-500, color-blue-400, ...          │
│  color-orange-600, ...                        │
└───────────────────────────────────────────────┘
```

См. [`02_design_tokens.md`](02_design_tokens.md).

---

## 3. Light / Dark mode

### 3.1 Подход через CSS variables

```css
:root {
  --color-bg-primary: #3B82F6;
  --color-bg-surface: #FFFFFF;
  --color-text-primary: #0F172A;
}

[data-theme="dark"] {
  --color-bg-primary: #60A5FA;
  --color-bg-surface: #0F172A;
  --color-text-primary: #F8FAFC;
}
```

Компонент:

```tsx
<div style={{
  background: 'var(--color-bg-surface)',
  color: 'var(--color-text-primary)'
}}>
  ...
</div>
```

Theme switch:

```tsx
document.documentElement.setAttribute('data-theme', 'dark');
```

### 3.2 System vs manual preference

```tsx
// автоматический по OS
const prefersDark = window.matchMedia('(prefers-color-scheme: dark)').matches;

// с override через localStorage
const saved = localStorage.getItem('theme');
const theme = saved ?? (prefersDark ? 'dark' : 'light');

document.documentElement.setAttribute('data-theme', theme);
```

### 3.3 Правила, которые часто нарушают

- **Не инвертировать цвета.** Dark ≠ `invert()`. Dark theme имеет специфичные semantic mappings, не математическое отражение.
- **Изображения / иллюстрации.** Проверять на обоих темах. Photographs обычно ok; flat иллюстрации могут исчезнуть.
- **Тени.** В dark тени едва видны — нужно ярче или outline вместо shadow.
- **Elevation.** В light elevation = тень + white surface. В dark elevation = светлее surface + маленькая подсветка (не тень).
- **Borders.** В dark: часто усиленные, 1px на dark не всегда видно.
- **Brand cues.** Логотипы, brand illustrations могут требовать dark-specific варианта.

### 3.4 Dark palette — не уменьшенный light

Типичная ошибка: `color-bg-surface = #FFFFFF` в light → `#000000` в dark. Получается контраст 21:1 — слишком жёстко. Best practice:

```
Light:
  surface:   #FFFFFF   (pure white)
  elevated:  #FFFFFF + shadow
  text:      #0F172A

Dark:
  surface:   #0F172A   (not pure black)
  elevated:  #1E293B   (lighter than surface)
  text:      #F8FAFC   (not pure white)
```

Material Design использует elevation-based surfaces: surface-1, surface-2, ..., surface-5 — на каждом уровне surface чуть светлее.

---

## 4. High-contrast / a11y themes

Для пользователей с vision impairments — отдельный semantic set:

```css
[data-theme="hc"] {
  --color-text-muted: #334155;  /* slate-700, вместо slate-500 */
  --color-border-default: #0F172A;  /* почти черный, вместо slate-200 */
  --focus-ring-width: 3px;  /* вместо 2px */
}
```

Trigger:

```css
@media (prefers-contrast: more) {
  :root { /* применить hc-значения */ }
}
```

Или explicit setting в app (Settings → Accessibility → High contrast).

WCAG 2.2: контраст текста ≥ 7:1 (AAA) для small text. См. [`../06_accessibility/02_contrast_typography_a11y.md`](../06_accessibility/02_contrast_typography_a11y.md).

---

## 5. Multi-brand theming

### 5.1 Сценарий

Один и тот же продукт под несколькими брендами:
- White-label SaaS (реселлеры).
- Enterprise с субсидиарами.
- Группа продуктов одной компании (Google's Material с YouTube / Gmail / Drive tweaks).
- Seasonal / holiday variants.

### 5.2 Архитектура

```
tokens/
├── primitive/
│   ├── brand-acme.json     (собственная палитра)
│   └── brand-reseller-x.json (своя палитра)
├── semantic/
│   ├── acme-light.json
│   ├── acme-dark.json
│   ├── reseller-x-light.json
│   └── reseller-x-dark.json
└── components/
    └── button.json          (общие, не зависят от бренда)
```

Style Dictionary билдит per-brand bundles:

```
build/
├── acme/
│   ├── light.css
│   └── dark.css
└── reseller-x/
    ├── light.css
    └── dark.css
```

Runtime: app решает, какой bundle загружать (по domain, tenant id, user setting).

### 5.3 Что перетаскиваться между брендами

| Layer | Общий? |
|-------|--------|
| Spacing primitives | ✓ общий |
| Typography sizes / weights | часто общий |
| Radius, shadow, elevation | часто общий |
| Color primitives | per-brand |
| Color semantic | per-brand |
| Components (structure) | ✓ общий |
| Component tokens | через semantic — общий |

Иногда кастомизируется размерность (например, radius — один бренд sharp, другой rounded). В этом случае — отдельные semantic `radius-control`, `radius-container` на уровне бренда.

### 5.4 Не-brand themes

Похожие подходы:
- **Seasonal** (Christmas, Halloween, Black Friday) — временные color swaps через один semantic override.
- **Event / campaign** — promo-theme, как override.
- **Editorial** — theme per раздел сайта (news, sports, lifestyle).

---

## 6. Figma theming: Variable collections и modes

### 6.1 Collections

Collection — группа переменных. Типичный setup:

```
📚 Primitive
   ├── color
   ├── space
   ├── radius
   └── typography

📚 Semantic
   ├── color (modes: light, dark, hc)
   ├── space
   └── typography

📚 Brand (опционально)
   ├── acme (modes: light, dark)
   └── reseller-x (modes: light, dark)
```

### 6.2 Modes в Semantic collection

```
Collection: Semantic / Color

               │ Light     │ Dark      │ HC
─────────────────────────────────────────────────
bg-primary     │ {blue-500}│ {blue-400}│ {blue-700}
bg-surface     │ {white}   │ {slate-900}│ {white}
text-primary   │ {slate-900}│ {slate-50}│ {black}
```

Mode switcher в Figma — dropdown в правой панели, переключает instance.

### 6.3 Per-instance mode override

Inspect-панель позволяет задать mode per-instance (например, предпросмотр компонента в dark на светлой странице).

### 6.4 Publishing

Variables публикуются через Publish → library. Consumers получают update через Update to Latest.

### 6.5 Ограничения

- Typography variables пока не composite (работа идёт).
- Shadows / effects — не variables (через styles).
- Nested aliases — 1 уровень (semantic → primitive, не semantic → semantic).

---

## 7. Semver для DS

### 7.1 Формула

```
MAJOR.MINOR.PATCH

PATCH (1.0.0 → 1.0.1)
  — bug fix без API change
  — non-breaking
  Example:
    - fix focus ring color
    - correct hover state timing
    - a11y announcement fix

MINOR (1.0.0 → 1.1.0)
  — new feature, non-breaking
  — добавление компонента, нового prop с default, нового token
  Example:
    - add Combobox component
    - add `destructive` prop to Button
    - add `color-bg-inverse` token

MAJOR (1.0.0 → 2.0.0)
  — breaking change
  — renamed token, removed component, required prop, changed default
  Example:
    - rename color-text-light → color-text-muted
    - remove Popover v1, replaced by Popover v2
    - Button.variant default changed from "secondary" to "primary"
```

### 7.2 Что breaking, что нет

| Change | Level |
|--------|-------|
| Новый компонент | Minor |
| Новый optional prop с default | Minor |
| Новый token | Minor |
| Изменение default value prop | **Major** |
| Переименование prop | **Major** |
| Удаление компонента | **Major** |
| Удаление variant | **Major** |
| Новое required prop | **Major** |
| Изменение semantic token alias | Minor (если визуально acceptable) |
| Изменение primitive value | Minor или Major (зависит от impact) |
| Переименование token | **Major** |
| Rendering change в компоненте | Minor (если неразрушительно) |
| Smaller padding / изменение size | **Major** (ломает layout у consumers) |
| A11y-фикс, который меняет DOM | Minor (пусть ломает — это должны было быть) |

### 7.3 Release cadence

| Release type | Frequency |
|-------------|-----------|
| Patch | on-demand (hotfix или weekly batch) |
| Minor | 2–4 недели |
| Major | 6–12 месяцев |

Minor чаще — хорошо; consumers получают новые фичи без fear.

Major редко — дорого консьюмерам.

### 7.4 Pre-releases

```
2.0.0-alpha.1
2.0.0-alpha.2
2.0.0-beta.1
2.0.0-rc.1
2.0.0
```

Alpha / beta — для early adopters. RC (release candidate) — final testing.

npm install:
```
npm install @acme/ui@next  # prerelease
npm install @acme/ui       # stable latest
```

---

## 8. Deprecation policy

### 8.1 Правила

1. **Минимум 6 месяцев** между deprecation и removal.
2. **Migration guide** обязателен — без него deprecation invalid.
3. **Codemod** по возможности — automated rewrite consumer code.
4. **Замена должна существовать.** Не депрекатить без alternative.
5. **Warning в runtime / devtime.** `console.warn` в dev build.
6. **Документация помечена** — deprecated label в docs, в IDE (JSDoc `@deprecated`).
7. **Changelog entry** с причиной и migration.

### 8.2 Процесс

```
T=0  announce deprecation
     ├── docs label: "Deprecated, will be removed in v3.0"
     ├── JSDoc @deprecated
     ├── runtime console.warn in dev
     ├── migration guide published
     └── changelog entry

T=1m release minor — deprecated but still works

T=3m поддерживает, watch usage metrics

T=6m release major — removed
     └── codemod as part of migration tool

T=6m+ removed code archived in separate branch/tag
```

### 8.3 Пример deprecation

```tsx
// ❌ deprecated
export function OldButton(props: OldButtonProps) {
  if (process.env.NODE_ENV !== 'production') {
    console.warn(
      '[DS] OldButton is deprecated and will be removed in v3.0. ' +
      'Use Button instead. See https://ds.acme.com/migration/button-v2'
    );
  }
  // old impl
}

/**
 * @deprecated Use `Button` from `@acme/ui`. Will be removed in v3.0.
 *   See https://ds.acme.com/migration/button-v2
 */
export const OldButton;
```

### 8.4 Deprecation в Figma

Figma компонент помечается:
- В имени: `⚠️ Deprecated / Button v1`
- В description: «Use Button v2 instead».
- Перемещается в Archive страницу.
- Через 6 месяцев — удаляется из library.

---

## 9. Migration guides

### 9.1 Структура migration guide

```
# Migrating from Button v1 to Button v2

## Why
Rationale: why v2 exists, what problems v1 had.

## Breaking changes
1. `type` prop renamed to `variant`.
2. `variant="default"` removed; use `variant="secondary"` instead.
3. `size="xs"` removed; use `size="sm"`.

## Non-breaking additions
- New `destructive` prop.
- New `leadingIcon` / `trailingIcon` slots.

## Quick migration (codemod)
npx @acme/codemod button-v2

## Manual migration
| Before                        | After                         |
|-------------------------------|-------------------------------|
| <Button type="primary">...    | <Button variant="primary">... |
| <Button type="default">       | <Button variant="secondary">  |
| <Button size="xs">            | <Button size="sm">            |

## Design migration (Figma)
1. Select old Button instances.
2. "Swap component" → Button v2.
3. Variants map automatically.

## Timeline
- v1 deprecated: 2026-01-15
- v1 removed: 2026-07-15 (6 months)

## Support
Slack #ds-support, GitHub issue tracker.
```

### 9.2 Automated codemods

**jscodeshift** (Facebook) — AST transformer для JS.

```js
// transforms/button-v2.js
export default function transformer(file, api) {
  const j = api.jscodeshift;
  const root = j(file.source);

  // rename <Button type="..."> → <Button variant="...">
  root
    .findJSXElements('Button')
    .forEach(path => {
      path.node.openingElement.attributes.forEach(attr => {
        if (attr.name && attr.name.name === 'type') {
          attr.name.name = 'variant';
        }
      });
    });

  // remove <Button variant="default"> → <Button variant="secondary">
  root
    .findJSXElements('Button')
    .forEach(path => {
      path.node.openingElement.attributes.forEach(attr => {
        if (
          attr.name && attr.name.name === 'variant' &&
          attr.value && attr.value.value === 'default'
        ) {
          attr.value.value = 'secondary';
        }
      });
    });

  return root.toSource();
}
```

Consumer:
```
npx jscodeshift -t button-v2.js src/
```

**ts-morph** — TypeScript-specific, с type info. Более мощный для TS codebase.

**Prettier** — после codemod запустить для нормализации.

### 9.3 Когда codemod НЕ работает

- Dynamic props: `<Button type={typeVar}>` — AST не знает значение.
- Conditional logic: `<Button type={isBig ? 'xl' : 'sm'}>`.
- JSX spread: `<Button {...rest}>`.

Для этих случаев — manual migration. Codemod покрывает 70–85% типичного кода.

---

## 10. Chromatic visual regression

### 10.1 Зачем

Визуальное regression — главная проблема DS: изменение token или компонента молча ломает другие. Chromatic решает:

1. Автоматически делает screenshot каждого Storybook story.
2. Сравнивает с baseline.
3. При PR — показывает diff, требует approval.
4. Если approved, становится новым baseline.

### 10.2 Setup

```bash
npm install --save-dev chromatic
```

```json
// package.json
"scripts": {
  "chromatic": "chromatic --project-token=..."
}
```

GitHub Actions:
```yaml
# .github/workflows/chromatic.yml
on: [push]
jobs:
  chromatic:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: chromaui/action@v1
        with:
          projectToken: ${{ secrets.CHROMATIC_PROJECT_TOKEN }}
```

### 10.3 Workflow

```
1. PR → CI runs Storybook build + Chromatic
2. Chromatic uploads screenshots
3. Compares with baseline
4. If diff: showcased в UI (side-by-side)
5. Reviewer: Accept / Reject
6. Accept: new baseline
7. Reject: PR blocked
```

### 10.4 Coverage

- **Atoms:** 100% stories.
- **Molecules:** все variants + interaction states (hover, focus через play functions).
- **Organisms:** основные.
- **Templates / Pages:** smoke (1–2 примера).

### 10.5 Альтернативы

- **Percy (BrowserStack)** — конкурент Chromatic.
- **Happo** — ещё один competitor.
- **Playwright visual comparison** — self-hosted.

Chromatic доминирует для Storybook-based DS.

### 10.6 Cost

- $149/мес Standard (50k snapshots).
- Enterprise higher.

Для production DS — worth it (предотвращает regressions).

---

## 11. Figma library publishing workflow

### 11.1 Branch workflow (Organization plan)

```
1. Дизайнер создаёт branch от main
2. Вносит изменения в компоненты / variables
3. Request review
4. Reviewer approves
5. Merge в main
6. Auto-publish или manual publish
7. Consumers видят "Update available"
8. Каждый consumer: Update to Latest
```

### 11.2 Non-branch (без Organization)

```
1. Дизайнер работает в main library file
2. После changes → Publish
3. Изменения live для всех consumers
4. Consumers: Update to Latest
```

Riskier — нет review stage.

### 11.3 Что включать в publish

- Components
- Variables
- Styles
- Typography
- Наборы иконок

Каждая publish-операция — changelog entry.

### 11.4 Versioning в Figma

Figma сам хранит version history (неограниченно для Organization). Можно «откатить» library, vnesot changes. Также — Named versions для pinned releases («v2.0 release», «v2.1 hotfix»).

### 11.5 Component versions (2024+)

Figma показывает history для компонента: кто менял, когда. Можно откатить конкретный компонент без rollback всей library.

---

## 12. End-to-end pipeline: token change → production

```
┌──────────────┐
│ Design       │ Figma Variable меняет значение
│ (Figma)      │ color-bg-primary: blue-500 → indigo-500
└──────────────┘
       │ Tokens Studio push
       ▼
┌──────────────┐
│ tokens repo  │ JSON updated
│ (GitHub)     │ PR opened
└──────────────┘
       │ CI runs
       ▼
┌──────────────┐
│ Validation   │ - schema check (DTCG)
│              │ - contrast check
│              │ - reference integrity
└──────────────┘
       │ if pass
       ▼
┌──────────────┐
│ Style Dict   │ build CSS / Swift / XML
└──────────────┘
       │
       ▼
┌──────────────┐
│ npm publish  │ @acme/tokens@1.3.0
└──────────────┘
       │
       ▼
┌──────────────────────────┐
│ Storybook build          │
└──────────────────────────┘
       │
       ▼
┌──────────────────────────┐
│ Chromatic visual diff    │ screenshots of all stories
│                          │ reviewer approves deltas
└──────────────────────────┘
       │ if approved
       ▼
┌──────────────────────────┐
│ Changelog + release note │
└──────────────────────────┘
       │
       ▼
┌──────────────┬──────────────┬──────────────┐
│ Web app      │ iOS app      │ Android app  │
│ bumps npm    │ bumps SPM    │ bumps Maven  │
└──────────────┴──────────────┴──────────────┘
```

---

## 13. Red flags / частые ошибки

1. **Theming через `invert()` или dark-колбасу в CSS.** Не решает elevation, brand, борделя.
2. **Компоненты используют primitive напрямую.** При theming — переписывать компоненты.
3. **Breaking change в minor release.** `1.4.0 → 1.5.0` ломает consumers — доверие потеряно.
4. **Удаление компонента без deprecation.** Hotfix в prod в 3 ночи.
5. **Migration guide отсутствует.** Только changelog запись «Button API changed».
6. **Codemod написан, но не протестирован на real codebase.** Ломает в 40% кейсов.
7. **Chromatic не настроен.** Visual regressions приходят жалобами consumers.
8. **Semver не соблюдается.** `1.0.0 → 1.0.1 → 1.0.2` — а внутри breaking changes.
9. **Dark mode — afterthought.** Построили light, потом «добавили» dark — расходятся.
10. **Нет high-contrast / a11y темы.** WCAG AAA не поддерживается.
11. **Multi-brand через копирование library.** 5 брендов = 5 library files, все расходятся.
12. **Figma publishing без review.** Дизайнер что-то сломал в 23:00 — live для всех.
13. **Versioning только в коде.** Figma library без version — не понятно, какая версия «актуальна».
14. **Deprecation без replacement.** «Удаляем Button v1, используйте что-нибудь».
15. **Runtime theme switch без flash of unstyled content.** Тема переключилась — страница мигнула.
16. **CSS variables в inline styles.** Плохая перформанс; используй class-based.
17. **Token drift: Figma ≠ code.** Дизайнер меняет, дев не знает. Нет single source.
18. **Нет release notes.** Consumers читают code diff, чтобы понять, что поменялось.

---

## 14. Practical workflow: настройка theming и versioning

Для команды 5–15 инженеров:

1. **Token structure.** Primitive + semantic (light + dark). См. [`02_design_tokens.md`](02_design_tokens.md).
2. **Все компоненты на semantic.** Audit существующих, замена hardcoded.
3. **Theme switcher в app.** `data-theme="light" / "dark"` на `<html>`.
4. **Dark palette designed, not generated.** Сесть и нарисовать осмысленный dark.
5. **Figma Variables с modes.** Light / Dark / HC в одном Semantic collection.
6. **GitHub repo с tokens + components.** Monorepo.
7. **Semver release pipeline.** Conventional commits + semantic-release или release-please.
8. **Chromatic setup.** Каждый PR — visual diff.
9. **Changelog автоматический.** Из conventional commits.
10. **Deprecation policy в docs.** 6-month window, template для migration guides.
11. **Codemod repo.** `@acme/codemods` — npm-пакет с jscodeshift transforms.
12. **High-contrast theme.** К концу первого года.
13. **Multi-brand — позже.** Когда появится запрос от бизнеса.
14. **Release cadence.** Minor 2 раза/месяц, major раз в 6 месяцев.

Время: 2–3 месяца senior-дизайнера + senior frontend для полного bootstrap.

---

## 15. Cheat sheet

| Задача | Решение |
|--------|---------|
| Light/dark | Semantic tokens + CSS variables + data-theme attr |
| Multi-brand | Primitive + semantic per brand, Style Dictionary bundles |
| High-contrast | Extra semantic set, prefers-contrast media |
| Theme swap без flicker | data-theme на html, inlined pre-hydration script |
| Bug fix | Patch release (x.y.Z+1) |
| New component | Minor release (x.Y+1.0) |
| Renamed prop | Major (X+1.0.0) + deprecation 6 мес |
| Auto-migration consumer code | jscodeshift codemod |
| Visual regression | Chromatic CI |
| Release notes | Conventional commits → auto-generated |
| Figma library changes | Branch → review → merge → publish |
| Rollback | Figma version history + npm publish previous |

---

## 16. Further reading

- [Semver specification](https://semver.org) — официальная спецификация.
- [Chromatic (visual regression)](https://www.chromatic.com) — visual regression-сервис.
- [Conventional Commits](https://www.conventionalcommits.org) — commit message convention для автoversioning.
- [Release Please (Google)](https://github.com/googleapis/release-please) — автоматический semver release.
- [jscodeshift](https://github.com/facebook/jscodeshift) — AST codemod tool для JS.
- [ts-morph](https://ts-morph.com) — TS-aware codemod.
- [Material Design 3 theming](https://m3.material.io/styles/color/the-color-system/color-roles) — пример theme roles.
- [GitHub Primer — Theming docs](https://primer.style/foundations/color) — реальный public DS.
- [Radix Colors](https://www.radix-ui.com/colors) — theming-ready palettes для dark/light.
- [Figma: Variables and theming](https://help.figma.com/hc/en-us/articles/15339657135383) — Figma docs.
- [Figma blog: Component versioning](https://www.figma.com/blog/component-version-history/) — component versions в Figma.

---

## Cross-references

- [`01_atomic_design.md`](01_atomic_design.md) — что версионировать (atoms / molecules / organisms).
- [`02_design_tokens.md`](02_design_tokens.md) — 3-уровневая структура, semantic слой для theming.
- [`03_component_architecture.md`](03_component_architecture.md) — breaking changes в component API.
- [`04_documentation_governance.md`](04_documentation_governance.md) — maturity статусы, RFC процесс, release notes.
- [`../04_ui_design/02_color_theory.md`](../04_ui_design/02_color_theory.md) — цветовые палитры.
- [`../06_accessibility/02_contrast_typography_a11y.md`](../06_accessibility/02_contrast_typography_a11y.md) — WCAG в высококонтрастных темах.
- [`../07_tools_stack/02_figma_mastery.md`](../07_tools_stack/02_figma_mastery.md) — Figma Variables, modes, branching.
- [`../07_tools_stack/05_handoff_devmode_storybook.md`](../07_tools_stack/05_handoff_devmode_storybook.md) — Storybook + Chromatic pipeline.

---

## Changelog

- **2026-04-20** — создан как часть roadmap. Покрывает theming через semantic tokens (light/dark/hc/multi-brand), semver для DS, deprecation policy, migration guides, codemods (jscodeshift / ts-morph), Chromatic visual regression, Figma library publishing и Variable modes.
