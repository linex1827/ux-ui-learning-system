# v0 by Vercel — AI генерация React + Tailwind + shadcn/ui

> Источник: research, май 2026.

## TL;DR

v0 (с янв 2026 — `v0.app`) — продукт Vercel: prompt → production React + Next.js + Tailwind + shadcn/ui. 6M+ developers, 80K+ teams. Ranked $42M ARR (industry estimate, не официально). Февральский 2026 апдейт превратил из «toy для UI-моков» в полноценную dev-среду: Git panel, VS Code-style editor, sandbox runtime, database integrations (Snowflake, AWS), token-based pricing вместо credits. Tiers: Free $0 → Premium $20 → Team $30/seat → Business $100/seat → Enterprise. Sweet spot: ускорить «как должно выглядеть» в production-коде без боли в Storybook/Figma. Backend-аналог: GraphQL Codegen для UI.

---

## 1. Что это

### Концепция
Веб-IDE поверх **proprietary v0 моделей** (Mini / Pro / Max), fine-tuned под React-генерацию. Пишешь текстом → получаешь рабочий компонент / страницу / multi-page app с навигацией.

**Output stack (зашит):**
- **React** + **Next.js App Router**
- **Tailwind CSS** (классы, не CSS-modules)
- **shadcn/ui** (Radix-based primitives + customizable)
- **TypeScript** (по умолчанию)
- **Lucide icons**

Это не «прототипировщик» в смысле Figma. Это код-генератор, заточенный под deploy.

### История и rebrand

| Дата | Event |
|------|-------|
| Окт 2023 | v0.dev launch (только UI, no chat) |
| 2024 | Multi-turn chat, image-to-UI |
| Янв 2026 | Rebrand → **v0.app**, full-stack apps, multi-page generation |
| Фев 2026 | Token-based billing, Git panel, sandbox runtime, database integrations, agentic workflows |

### Что именно генерирует
- **Single component**: «Build a pricing card with hover state» → готовый `.tsx`
- **Multi-page app**: «Project management tool with dashboard, task list, settings page» → Next.js app с routing, shared layouts, navigation
- **From screenshot/Figma**: загрузил скрин или Figma URL → восстанавливает разметку
- **Iteration**: «make it more compact», «add dark mode» — без regen с нуля

### Backend-аналог
v0 ≈ **GraphQL Codegen + Storybook + Vercel deploy**, но через NL prompt. Inputs: prompt (или ref-image). Outputs: `.tsx` files + preview URL.

В terms бэкенд-стека: представь что `gqlgen` принимает не `.graphql` schema, а текст — и генерит React-страницы вместо Go resolvers.

---

## 2. Setup / install

### Веб-доступ (default)
```
https://v0.app/
```
Sign up через GitHub / Google / email. Free tier — $5 credits/mo.

### CLI (для интеграции с локальным репо)

```bash
npm install -g v0-cli
v0 login
v0 init                 # создаст конфиг в текущем проекте
v0 generate "compact pricing card with annual toggle"
```

### Figma import
Premium+ tier → paste Figma frame URL в чат → v0 импортирует layout → генерит React. **Caveat**: качество зависит от Auto Layout + components. Свободные frames конвертируются хуже.

### Deploy

Из v0 чата: **Deploy** → Vercel project (1 click). Получаешь preview URL за ~30s.

```bash
# Если хочешь export в свой репо:
v0 export <chat-id> --output ./components/
```

### Tokens billing (с фев 2026)
Каждая генерация = переменное число tokens (зависит от модели + complexity). На Premium plan $20 → видимый счётчик в UI. **Mini** (~10× дешевле) для итераций, **Max** для финальных версий.

---

## 3. Pricing / business model

### Tiers (май 2026)

| Tier | Цена | Ключевое |
|------|------|----------|
| **Free** | $0 | $5 credits/mo, public projects, v0 branding |
| **Premium** | $20/mo | $20 credits, **Figma imports**, **v0 API access**, higher upload limits |
| **Team** | $30/user/mo | Shared credits, centralized billing, collaboration |
| **Business** | $100/user/mo | Same $30 credits **+ no AI training on your data**, SSO начало |
| **Enterprise** | Custom | SSO mandatory, priority compute, dedicated support, on-prem option |

### Где деньги
- **>50% revenue** идёт от Teams + Enterprise (а не индивидуальных Premium) — данные по февралю 2026
- **$42M ARR** estimate (Sacra/SaaStr) — Vercel не разглашает официально
- Vercel в целом: $340M ARR (фев 2026), +240% YoY
- Vercel CEO Guillermo Rauch публично сигналит IPO readiness (апр 2026)

### Token costs (orientation)
- **Mini**: дешёвая модель, для итераций «move button right», edits
- **Pro**: default
- **Max**: сложная генерация с нуля (multi-page app)

Один single-component prompt на Pro ≈ $0.02–0.10 в credits. Multi-page app ≈ $0.50–2.00.

---

## 4. Workflow practical

### Базовый цикл

```
1. Prompt    →  2. Preview   →  3. Iterate    →  4. Deploy
   (текст)      (live URL)      (chat edits)    (1-click)
```

### Anti-patterns промптов
**Плохо:**
> «Сделай красивую landing page»

→ generic «AI-look»: фиолетовые градиенты, glass-morphism везде, Inter шрифт, дефолтные shadcn-карточки.

**Хорошо** (TC-EBC framework):

> **Task**: Landing page для travel-app для backpackers (бюджет <$50/день).
> **Context**: целевая аудитория 22-32, mobile-first 80% traffic, EN+RU.
> **Elements**: hero с поиском (city + dates), 3 USP cards, social proof (reviews), pricing, FAQ, footer.
> **Behavior**: search → suggestions dropdown → click → results page (mocked).
> **Constraints**: warm palette (terracotta + cream, не purple gradient), serif хедлайны (Source Serif), max 2 screens scroll, без stock photos — только icons.

→ конкретный, кастомный output без AI-slop.

### Code Mode UI (2026 update)

С фев 2026 появился **Code Mode** — VS Code-like editor встроен в v0. Изменения:
- Edit code напрямую (не только через chat)
- Multi-file view с tree
- Search & replace по проекту
- Git panel (см. ниже)

### Git workflow

| Action | Где |
|--------|-----|
| **Branch creation** | Git panel UI или CLI |
| **PR generation** | Из чата: «Open PR with these changes» |
| **CI status** | View checks → ссылки на Vercel checks |
| **Merge** | Не из v0; через GitHub UI |

### Database integrations

С фев 2026 — **native connectors**:
- **Snowflake**: query результаты → виды компоненты
- **AWS** (RDS, DynamoDB)
- **Supabase, Neon** (через стандартные connection strings)
- **Postgres**: через env variable

Workflow: подключаешь DB → v0 видит schema → генерит CRUD UI напрямую с типами.

### Sandbox runtime
**Full Node.js** в браузере — серверные routes (Next.js Server Actions, API routes) работают сразу без deploy. Это ключ к «ship → iterate» циклу: live preview не «mock», а реальный сервер.

---

## 5. Сравнение с альтернативами

| Параметр | **v0** | **Bolt.new** | **Lovable** | **Claude Design** |
|----------|--------|--------------|-------------|-------------------|
| **Stack** | React+Next.js+Tailwind+shadcn (зашит) | Любой через WebContainers | React+Tailwind+Supabase | HTML/React, gen-AI variant |
| **Output** | Production React | Full-stack app | Full-stack app | Прототип / mockup |
| **Deploy** | Vercel (1-click) | Netlify/StackBlitz | Built-in hosting | Export → deploy elsewhere |
| **Backend** | Через Vercel infra + connectors | В WebContainer (без native deps) | Built-in Supabase | Нет |
| **Цена входа** | $0 → $20 | $0 → $25 | $0 → $25 | Pro $20 (общий Claude) |
| **DB integration** | Snowflake/AWS native | Через JS-clients | Supabase native | Нет |
| **Git integration** | Native (Git panel) | GitHub commit | GitHub commit | Через handoff в Claude Code |
| **Strength** | Кодовая чистота, shadcn quality | App в браузере без setup | Быстрый MVP с DB | Critique, audit, ideation |
| **Weakness** | Dictate stack | WebContainer ограничения | Vendor lock на Supabase | Нет deploy, нет DB |

### Когда брать v0
- Делаешь **production React** для существующего Next.js проекта
- Нужен **shadcn/ui** consistency
- Хочешь **Vercel deploy** (уже там хостишь)
- Готов жить с навязанным stack

### Когда НЕ брать
- Не React-проект (Vue/Svelte/native mobile)
- Не Tailwind команда (CSS-in-JS, vanilla CSS)
- Нужна сложная backend-логика (Lovable + Supabase лучше для MVP)

---

## 6. Output examples / quality

### Single component
**Prompt**: `Compact pricing card, 3 tiers, monthly/annual toggle, recommended badge, dark mode support`

Output (упрощённо):
```tsx
'use client'
import { useState } from 'react'
import { Button } from '@/components/ui/button'
import { Card } from '@/components/ui/card'
import { Switch } from '@/components/ui/switch'

const tiers = [
  { name: 'Free', monthly: 0, annual: 0, features: ['Up to 3 projects', 'Community support'] },
  { name: 'Pro', monthly: 20, annual: 16, recommended: true, features: ['Unlimited projects', 'Priority support', 'Custom domains'] },
  { name: 'Team', monthly: 30, annual: 24, features: ['Everything in Pro', '5 seats', 'Shared library'] },
]

export function PricingCard() {
  const [annual, setAnnual] = useState(false)
  return (
    <div className="space-y-6">
      <div className="flex items-center justify-center gap-3">
        <span>Monthly</span>
        <Switch checked={annual} onCheckedChange={setAnnual} />
        <span>Annual <span className="text-emerald-600">−20%</span></span>
      </div>
      <div className="grid grid-cols-3 gap-4">
        {tiers.map(t => (
          <Card key={t.name} className={t.recommended ? 'border-primary' : ''}>
            {t.recommended && <span className="badge">Recommended</span>}
            <h3>{t.name}</h3>
            <p className="text-3xl">${annual ? t.annual : t.monthly}<span className="text-sm">/mo</span></p>
            <ul>{t.features.map(f => <li key={f}>{f}</li>)}</ul>
            <Button className="w-full">Choose</Button>
          </Card>
        ))}
      </div>
    </div>
  )
}
```

**Quality assessment:**
- a11y: shadcn primitives → ARIA правильный из коробки
- responsive: `grid-cols-3` ломается на mobile → нужно явно сказать «mobile-first»
- types: TS включён, но tier shape не вынесен в interface — мелкое улучшение вручную

### Multi-page app
**Prompt**: `SaaS dashboard for a travel-booking platform: bookings list, customer details, analytics, settings`

Получишь:
- `app/(dashboard)/layout.tsx` с sidebar
- `app/(dashboard)/bookings/page.tsx` с table + filters
- `app/(dashboard)/customers/[id]/page.tsx` dynamic route
- `app/(dashboard)/analytics/page.tsx` с charts (`recharts` import)
- Shared `Sidebar`, `Topbar` components

**Качество**: рабочий код, но:
- Mocked data inline → надо самому подключить fetch
- Нет error/loading states (нужно явно просить)
- Charts работают, но customization нужен повторный prompt

### Известная проблема: «AI slop look»
Без явного aesthetic direction в промпте — v0 (как и все) скатывается в:
- Inter / system-ui
- Фиолетовые/индиго gradients
- `rounded-lg shadow-md` везде
- Generic emoji icons

**Лекарство**: либо использовать [frontend-design](claude_design_skills_extended.md) skill, либо вручную в промпте задавать family («terminal-core», «warm editorial»).

---

## 7. Limitations

### Технические
- **Stack lock-in**: только React+Next+Tailwind+shadcn. Не подойдёт для Vue/Svelte/Astro/native projects.
- **shadcn-only primitives**: если у тебя есть своя UI library — v0 будет генерить shadcn, а ты будешь конвертировать.
- **No code-splitting hints**: large multi-page apps — генерит monorepo, оптимизацию делаешь сам.
- **WebContainer ограничения** (для sandbox): нет native binaries, ограниченный Python.

### Бизнес-/процессные
- **Vendor lock на Vercel** для deploy (можно export, но workflow заточен под Vercel)
- **Token-billing непредсказуемость**: сложный prompt может сжечь $1+ за раз
- **Free tier очень узкий**: $5 credits = ~5–10 простых генераций или 1 сложный multi-page

### Качественные
- **Generic look по дефолту** (см. п.6)
- **Edge states** (error/empty/loading) — ленивая генерация без явного запроса
- **Микро-копи**: дефолтные строки типа «Lorem ipsum», «Click here» — не production-ready
- **a11y глубже базового ARIA**: focus order, screen reader announcements — нужно явно тестировать

### Сравнение с Bolt/Lovable
- **v0 < Bolt** для full-stack-логики и не-React stacks
- **v0 < Lovable** для backend-в-комплекте (Supabase auth, DB schema)
- **v0 > оба** для качества React-кода, shadcn-уровня и интеграции в существующие Next.js проекты

---

## 8. Travel/housing app use cases

Контекст: проект backend-dev → designer часто на travel/housing данных (см. `01_plan/LEARNING_PATH.md`). Где v0 даёт максимум:

### A. Search-first landing page
**Promptable** за 5 минут:
```
Travel landing for budget backpackers (<$50/day). Hero: city search + dates + travelers. 
Below: 3 cards (Hostels / Couchsurfing / Camping). Social proof carousel (5 reviews). 
Aesthetic: warm editorial — terracotta primary, cream bg, serif headlines (Source Serif Pro).
Mobile-first.
```

### B. Booking dashboard
**Use case**: внутренняя админка для hostel-owner.
```
Dashboard for a hostel owner: 
- Sidebar: Bookings / Calendar / Reviews / Pricing / Settings
- Today's check-ins/check-outs widget
- Occupancy chart (last 30d)
- Recent reviews with rating
- Quick "block dates" action

Stack: Next.js + Tailwind + shadcn + recharts. Connect to Supabase (mocked). 
Dense info layout, data-dense pro aesthetic.
```

### C. Listing details page (Airbnb-style)
**Caveat**: image-heavy → v0 mock даст placeholders. Реальные фотки + lazy load делаешь сам.

```
Property listing page:
- Hero: 5-photo gallery (use placeholder),  title, location, rating
- Tabs: Overview / Amenities / Reviews / Map
- Sidebar (sticky desktop, modal mobile): price/night, dates picker, guests dropdown, "Reserve" button
- Below: host info card, similar listings carousel
```

### D. Real example
v0 community имеет [Realtime Flight Booking template](https://v0.app/chat/realtime-flight-booking-b83hmaqPoPi) — flight search + booking + dashboard, можно forkнуть как референс.

### Не использовать v0 для
- **Маркетинговый сайт** с тяжёлой графикой (motion, video) — лучше Webflow/Framer
- **Native mobile** (iOS/Android) — v0 не делает SwiftUI/Compose
- **Интеграция с готовой DS** в Figma — v0 не «прочитает» твой токен-набор без ручной адаптации

---

## Further reading

- [v0.app](https://v0.app/) — продукт
- [v0 Pricing](https://v0.app/pricing) — официальные тарифы
- [Updated v0 pricing (Vercel blog)](https://vercel.com/blog/updated-v0-pricing) — почему перешли на токены
- [Introducing the new v0 (Vercel blog)](https://vercel.com/blog/introducing-the-new-v0) — multi-page apps, Git panel
- [v0 Complete Guide 2026 (NxCode)](https://www.nxcode.io/resources/news/v0-by-vercel-complete-guide-2026)
- [v0 vs Bolt vs Lovable comparison](https://www.nxcode.io/resources/news/v0-vs-bolt-vs-lovable-ai-app-builder-comparison-2025)
- [Vercel CEO IPO readiness signal (TechCrunch)](https://techcrunch.com/2026/04/13/vercel-ceo-guillermo-rauch-signals-ipo-readiness-as-ai-agents-fuel-revenue-surge/)
- [SaaStr v0 review](https://www.saastr.com/saastr-ai-app-of-the-week-v0-by-vercel-the-vibe-coding-tool-that-4-million-people-use-to-ship-real-software-not-just-demos/)
- [shadcn/ui docs](https://ui.shadcn.com/) — фундамент v0 output

## Cross-references

- [`bolt_new_lovable.md`](bolt_new_lovable.md) — основные альтернативы
- [`design_prompts_library_2026.md`](design_prompts_library_2026.md) — TC-EBC и шаблоны для v0
- [`claude_design_skills_extended.md`](claude_design_skills_extended.md) — frontend-design skill против AI-slop
- [`figma_ai_suite.md`](figma_ai_suite.md) — Figma Make как альтернатива
- [`../01_foundation/ux_ui_tools_landscape_2026.md`](../01_foundation/ux_ui_tools_landscape_2026.md) — место v0 в общей карте

## Changelog

- 2026-05-03 — создан. Контекст: v0 после фев 2026 апдейта стал full-stack платформой; релевантно для backend-dev'а который уже работает с React/Next.
