# Bolt.new + Lovable — full-stack AI app builders

> Источник: research, май 2026.

## TL;DR

Два главных конкурента v0 в категории **«prompt → running app»**, но фокус не на компонентах, а на полноценном MVP за минуты. **Bolt.new** (StackBlitz, окт 2024) — браузерный WebContainer с full Node.js runtime, любой stack без setup. **Lovable** (фев 2024, Стокгольм) — AI app builder с встроенным Supabase backend, **$400M ARR за фев 2026** (один из самых быстрых SaaS-стартапов в истории). Оба $25/mo Pro tier. Bolt → токены, Lovable → credits. Bolt сильнее для devs «дай мне полный stack, но в браузере», Lovable — для founders «ship MVP с auth + DB + payments сегодня».

---

## 1. Что это

### Bolt.new — браузерный full-stack IDE

**Кто стоит**: [StackBlitz](https://stackblitz.com/) (создатели WebContainer technology — реальный Node.js runtime в браузере).

**Концепция**: ты не пишешь код — ты пишешь промпт. Bolt запускает Node.js сервер, npm install, dev server — всё в одной вкладке Chrome. Без локального setup.

**Stack — гибкий, но в рамках WebContainer**:
- **Frontend**: React, Next.js, Vue, Svelte, Astro, vanilla JS
- **Backend**: Express, Hono, Fastify, Next.js API routes
- **DB**: Supabase, Neon, Postgres (через external connection)
- **Auth**: Clerk, Supabase Auth, Auth.js
- **Payments**: Stripe (через SDK)

**Ограничение**: WebContainer **не запускает native binaries** — нет C/C++ extensions, ограниченный Python (нет pip), нет Rust компиляции.

### Lovable — AI app builder с встроенным backend

**Кто стоит**: [Lovable](https://lovable.dev/) (Стокгольм, fmr GPT Engineer). CEO Anton Osika.

**Концепция**: Lovable знает один стек — **React + Tailwind + shadcn + Supabase**. Этим жертвует гибкостью, но даёт **встроенную auth**, **DB schema из промпта**, **realtime sync**, **deploy в один клик**.

**Stack (зашитый)**:
- React + Vite (или Next.js)
- Tailwind + shadcn/ui
- **Supabase** для auth + Postgres + storage + realtime + edge functions
- Custom domains через Lovable hosting
- GitHub sync двусторонний (Lovable ↔ репо)

### Кратко: Bolt vs Lovable

| Параметр | **Bolt.new** | **Lovable** |
|----------|--------------|-------------|
| **Запуск** | окт 2024 | фев 2024 |
| **Создатель** | StackBlitz | GPT Engineer (Стокгольм) |
| **Stack** | Любой через WebContainer | React+Supabase (зашит) |
| **Sweet spot** | Devs хотят гибкость | Founders хотят MVP с DB+auth |
| **ARR (2026)** | ~$40M (фев 2026) | **$400M** (фев 2026) |
| **Funding** | Часть StackBlitz funding | Series B $330M, $6.6B valuation |
| **Headcount** | ~50 (StackBlitz total) | **146** (всё) |

---

## 2. Setup / install

### Bolt.new

```
https://bolt.new/
```

- Sign up через GitHub
- Free tier — 1M tokens/mo, 300K daily limit
- **Self-hostable fork**: [`stackblitz/bolt.new`](https://github.com/stackblitz/bolt.new) (Apache 2.0) и [`stackblitz-labs/bolt.diy`](https://github.com/stackblitz-labs/bolt.diy) — community version с поддержкой OpenAI / Anthropic / locally-running models.

```bash
# Self-host (опционально)
git clone https://github.com/stackblitz/bolt.new
cd bolt.new
npm install
# Add OPENAI_API_KEY or ANTHROPIC_API_KEY to .env
npm run dev
```

### Lovable

```
https://lovable.dev/
```

- Sign up через Google
- Free tier — 5 daily credits (max 30/mo)
- **GitHub Sync**: connect repo → двусторонняя sync (Lovable ↔ GitHub)
- **Supabase project**: создаётся автоматически при первом app

### Импорт существующего кода
- **Bolt**: paste GitHub URL → forks repo в браузер
- **Lovable**: connect GitHub repo → Lovable читает код, продолжает работу

---

## 3. Pricing / business model

### Bolt.new tiers (май 2026)

| Tier | Цена | Tokens | Особенное |
|------|------|--------|-----------|
| **Free** | $0 | 1M tokens/mo, 300K daily | Public + private projects, Bolt branding |
| **Pro** | $25/mo | 10M tokens/mo, no daily limit | No branding, custom domains, 100MB uploads, AI image edit, **token rollover** |
| **Pro 50** | $50/mo | 26M tokens | Те же фичи + больше |
| **Pro 100** | $100/mo | 55M tokens | -//- |
| **Teams** | По запросу | Shared pool | Multi-user, central billing |

**Token model**: каждое AI-взаимодействие тратит переменное число токенов (зависит от размера проекта + сложности промпта). Большой existing проект = дороже даже простой edit.

### Lovable tiers (май 2026)

| Tier | Цена | Credits | Особенное |
|------|------|---------|-----------|
| **Free** | $0 | 5/day, max 30/mo | Public projects only, 5 lovable.app subdomains |
| **Pro** | $25/mo | 100/mo + 5/day (max 150) | Custom domains, **shared с unlimited users**, no badge, credit rollover |
| **Teams** | $30/mo (shared) | Pooled | Multi-tenant, RBAC |
| **Enterprise** | Custom | Unlimited tier | SSO, dedicated support, on-prem option |

**Credit model**: 1 interaction = 1 credit, **независимо от complexity**. Это даёт предсказуемость стоимости (важно для бюджетирования команды).

### Сравнение моделей биллинга

| Аспект | Bolt (tokens) | Lovable (credits) |
|--------|---------------|-------------------|
| **Предсказуемость** | Низкая (variable) | Высокая (1=1) |
| **Команда** | Per-seat обычно | **Shared pool** (3–6× дешевле) |
| **Большой проект** | Дороже (больше context) | Та же стоимость per-action |
| **Free tier полезность** | Хорошо для proofs | Жёстко ограничен |

### Бизнес-метрики (фев 2026)

**Lovable** — рекордный рост:
- $100M ARR за 8 месяцев
- $200M ARR через 4 месяца после $100M
- $300M (янв 2026) → $400M (фев 2026) — **$100M добавили за один месяц**
- $2.77M ARR/employee (Anton Osika: «pacing 5 months ahead of projections»)
- Series B: $330M @ $6.6B valuation (CapitalG + Menlo Anthology, дек 2025)

**Bolt.new**:
- $40M ARR в первые 6 месяцев после launch
- StackBlitz total ARR не разглашается отдельно

### Где деньги
- **Lovable**: founders + smb — «MVP за выходные» сегмент
- **Bolt**: middle ground — devs которые хотят браузерный playground без локального setup

---

## 4. Workflow practical

### Bolt.new — типовой цикл

```
1. Prompt → описать app в одной фразе
2. Wait ~30s — Bolt создаёт structure, npm install, dev server start
3. Live preview справа, code слева, terminal внизу
4. Edit через chat ИЛИ напрямую в редакторе
5. Each turn = новый снапшот (git-like history)
6. Deploy → Netlify / Vercel / GitHub
```

### Bolt prompting best practices

**Stack decision явно**:
> «Stack: Next.js 15 + TypeScript + Tailwind + shadcn. **WebContainer constraint**: avoid native deps. Persistence: Supabase external connection.»

**Persistence**:
- In-memory (data исчезает при reload)
- Browser-local (localStorage / IndexedDB)
- External API (Supabase, Neon)

→ **выбирай явно** в промпте.

**Auth**:
- Email + password
- Magic link
- Social (Google/GitHub)
- None (для v1)

→ pin в первом сообщении.

**Длина промпта**:
- 1-line prompt = generic AI-slop output
- **3–5 предложений** с stack + ключевыми фичами + edge cases = pro-level output

### Lovable — типовой цикл

```
1. Prompt → описать app
2. Lovable генерит React + Supabase schema
3. Live preview, можно открыть Supabase dashboard и видеть таблицы
4. Edits через chat ИЛИ visual edit mode (point-and-click)
5. Deploy = автоматически после каждого commit
6. Connect GitHub → код синкается
```

### Lovable's killer feature: visual edit mode

С 2025 — **point-and-click edit**:
- Кликаешь на элемент в preview
- Контекстное меню: «Make text bigger», «Change color to», «Move to right»
- Lovable правит код напрямую без промпта

→ ускоряет fine-tuning после первой генерации.

### Bolt's killer feature: any-stack flexibility

В одной сессии:
```
Prompt 1: «Vue 3 + Pinia app for todo list with localStorage»
Prompt 2: «Now switch to Svelte + Skeleton UI»  → Bolt rebuilds
```

→ для exploration, prototyping разных стеков.

### Daily workflow patterns

**Solo founder (Lovable)**:
1. Утром: prompt new feature → ~5–10 credits
2. Iterate visually: 5–15 credits на полировку
3. Lovable auto-deploy → share URL клиенту/инвестору
4. GitHub commit → backup

**Dev (Bolt)**:
1. Кидать в Bolt разные «what-if»: «как будет выглядеть с Astro?»
2. Forkнуть нужную версию в свой репо
3. Скачать `.zip` → продолжить локально

---

## 5. Сравнение с альтернативами

| Параметр | **Bolt.new** | **Lovable** | **v0** | **Replit Agent** | **Cursor + Claude** |
|----------|--------------|-------------|--------|------------------|---------------------|
| **Stack** | Любой (WebContainer) | React+Supabase | React+Next+Tailwind | Любой | Любой (локально) |
| **Backend** | External | **Built-in Supabase** | Vercel + connectors | Replit DB / external | Любой |
| **Цена входа** | $0 → $25 | $0 → $25 | $0 → $20 | $20 → $35 | $0 (Cursor pro $20) |
| **Где запускается** | Браузер | Браузер + хостинг | Браузер + Vercel | Replit cloud | Локально |
| **Visual edit** | Нет | **Да** | Нет | Нет | Нет |
| **Credit model** | Tokens (variable) | Credits (1=1) | Tokens | Hybrid | Subscription |
| **Open source fork** | bolt.diy (community) | Нет | Нет | Нет | — |

### Когда что брать

**Bolt.new**, если:
- Хочешь **попробовать стек** который у тебя не настроен локально (Astro / Svelte / Hono)
- Делаешь **демо для клиента** в браузере без install
- Нужна **браузерная sandbox** для voice / camera / WebRTC экспериментов

**Lovable**, если:
- **Founder**, не dev — нужен MVP с auth + DB + payments **сегодня**
- Команда нуждается в **визуальной правке** (designer + dev на одном проекте)
- Нужно **shared billing** для команды (1 plan, unlimited users)

**v0**, если:
- Уже на Vercel + React стеке
- Нужен **production-quality React**, не MVP-mock
- Хочешь shadcn-консистентность

**Cursor + Claude Code**, если:
- Большой existing проект, не green-field
- Нужен полный контроль над стеком, deployment, infra
- Готов платить за **квалификацию** (т.е. ты dev, а не founder)

---

## 6. Output examples / quality

### Bolt.new — типичный output

**Prompt**: `Build a Pomodoro timer SaaS with email/password auth, Supabase backend, Stripe subscription ($5/mo for unlimited timers, free = 3/day). Stack: Next.js 15 + Tailwind + shadcn.`

**Что получишь** (за ~2 минуты):
- Full Next.js 15 структура (`app/`, `components/`, `lib/`)
- `lib/supabase.ts` с client setup (нужно paste env vars)
- Auth flow: `/login`, `/signup`, `/(dashboard)/page.tsx`
- Pomodoro UI: timer, history, settings
- Stripe webhook handler в `app/api/webhook/route.ts`
- README с шагами setup

**Quality**:
- Работает локально сразу (npm install + dev)
- `.env.example` с нужными ключами
- shadcn компоненты на местах
- **Caveats**: edge cases (offline, tab reload во время таймера) — нужно явно просить
- Stripe код — рабочий, но без production hardening (rate limit, idempotency)

### Lovable — типичный output

**Prompt**: `Hostel-booking marketplace. Owners can list properties, travelers book. Auth via Google. Payments via Stripe. Reviews after stay.`

**Что получишь**:
- React app с роутами: `/`, `/properties`, `/properties/:id`, `/dashboard/owner`, `/dashboard/traveler`
- **Supabase schema автоматически создан**:
  - `users` (через Supabase Auth)
  - `properties` (owner_id, title, description, price, photos)
  - `bookings` (property_id, traveler_id, dates, status)
  - `reviews` (booking_id, rating, text)
  - **RLS policies** (owners только свои properties, etc.)
- Google OAuth настроен
- Stripe Checkout integration
- Live URL на `*.lovable.app` сразу

**Quality**:
- **Полностью рабочий MVP** за 5–10 минут
- Supabase RLS правильные (Lovable знает best practices)
- UI: качественный, но **generic Lovable look** (Inter, тёплые серые, скруглённые углы)
- **Caveats**: business logic edge cases (overbooking, refunds) — нужны отдельные промпты
- **a11y**: средний — лучше v0/Bolt с shadcn, хуже claude-design-skill output

### Bolt vs Lovable — quality compare

| Аспект | Bolt | Lovable |
|--------|------|---------|
| **Скорость до running app** | 1–3 мин | 30s – 2 мин |
| **DB schema качество** | Сам пишешь / Bolt мокает | **Auto + RLS**, production-grade |
| **Auth setup** | Manual (если не явно сказать) | **Built-in** flow |
| **UI consistency** | Вариируется | **Lovable house-style** |
| **Production-readiness** | Зависит от промпта | Высокая для CRUD |
| **Кастомизация UI** | Полная | Через visual edit или промпты |

### Cтандартные failure modes
- **Бесконечная регенерация**: если промпт неконкретный, обе платформы регенерят похожий код
- **Token/credit бёрн**: complex iteration на большом проекте — десятки $$ за час
- **Lock-in**: Lovable + Supabase, Bolt + WebContainer-friendly stack — миграция требует ручного refactor

---

## 7. Limitations

### Bolt.new

**Технические**:
- WebContainer **не запускает native binaries** (nothing requiring C/C++)
- Python: ограниченный (без pip), не для production
- Не подходит для **heavy ML inference** в браузере
- Большие проекты (100+ файлов) — медленный AI-context

**Процессные**:
- **Token billing непредсказуем** — простой edit на большом проекте может стоить дорого
- Free tier 1M tokens — хватает на 5–15 простых проектов
- Нет visual edit mode
- Нет встроенного backend (нужно подключать external)

### Lovable

**Технические**:
- **Stack-lock**: только React + Supabase. Не для Vue / Svelte / native mobile.
- Хостинг **Lovable-managed** (можно export, но workflow заточен)
- Кастомный backend (не Supabase) — болезненно
- Realtime/edge functions — через Supabase only

**Процессные**:
- **Generic Lovable look** для дефолтных дизайнов
- Edge cases и сложная business logic (бронирование с overlap detection, refunds) — отдельные prompt cycles
- a11y — приходится явно тестировать после генерации
- **Vendor lock**: миграция с Supabase = новая backend архитектура

### Общие
- **«AI-slop look»** без явных aesthetic constraints (см. п.4)
- **Edge state coverage**: error / empty / loading / offline — лень AI генерить без явного запроса
- **Microcopy**: дефолтные «Click here», «Submit», «Welcome» — не production
- **Security hardening**: rate limit, idempotency, audit log — не делается автоматически

---

## 8. Travel/housing app use cases

Контекст: проект backend-dev → designer часто использует travel/housing данные.

### A. Hostel-booking MVP (Lovable идеален)

**Prompt**:
```
Hostel-booking marketplace for budget travelers (<$50/night).
- Owner role: list hostel (name, location, price/night, photos via upload, amenities checklist)
- Traveler role: search by city + dates, see results, book → Stripe Checkout, rate after stay
- Auth: Google OAuth + email
- Reviews appear only after stay date
- Stripe Connect for owner payouts (mock if too complex)
- Mobile-first responsive

Aesthetic: warm editorial. Terracotta primary, cream bg, serif headlines.
```

**Что Lovable выдаст за ~3 минуты**:
- Supabase schema (`hostels`, `bookings`, `reviews`, RLS)
- React app с auth flow
- Stripe Checkout integration
- Live URL → можно сразу показать инвестору

**Что doder вручную**:
- Реальные фотки → загрузить
- Микро-копи → переписать с дефолтных
- Edge: overbooking detection (отдельный промпт)

### B. Travel-itinerary planner (Bolt.new гибче)

**Зачем Bolt**: хочешь **попробовать разные подходы**:
- Astro с view transitions
- Next.js с server components
- Sveltekit для скорости
- Native iOS-like web app с Capacitor

В Bolt — переключаешь стек в одной сессии, выбираешь best.

**Prompt**:
```
Trip itinerary planner. User adds places (city, dates, hotel, attractions). 
Drag-drop to reorder days. Map view (Mapbox). Export as PDF.
Stack: Next.js 15 + TypeScript + Tailwind + Mapbox GL JS.
Persistence: localStorage (no backend для v1).
```

### C. Property listing CMS для owner (v0 для UI, не Bolt/Lovable)

Для **production-grade UI** existing app — v0 даст более чистые компоненты. Bolt/Lovable перетянут «своим вкусом».

### D. Realtime check-in dashboard (Lovable + Supabase realtime)

**Use case**: hostel-owner смотрит check-ins/check-outs за день.

**Lovable advantage**: Supabase realtime подписки **встроены**. Один prompt:
> «Add realtime subscription: when booking status changes to 'checked-in', flash the row in dashboard»

→ Lovable правит и client, и Supabase channels. Bolt бы сделал manual setup.

### Не использовать для
- **Travel-content сайт** с тяжёлой графикой / video — Webflow / Framer
- **Native mobile** (Maps SDK, GPS background) — нужен Swift / Kotlin
- **B2B internal tool** с тяжёлой бизнес-логикой — better Cursor + Claude Code в существующем repo

---

## Further reading

- [Bolt.new](https://bolt.new/) — продукт
- [Bolt.new Pricing](https://bolt.new/pricing)
- [stackblitz/bolt.new GitHub](https://github.com/stackblitz/bolt.new) — open source
- [stackblitz-labs/bolt.diy](https://github.com/stackblitz-labs/bolt.diy) — community fork
- [Bolt.new Prompting Guide (SurePrompts)](https://sureprompts.com/blog/bolt-new-prompting-guide)
- [Lovable](https://lovable.dev/) — продукт
- [Lovable Pricing](https://lovable.dev/pricing)
- [Lovable raises $330M Series B](https://lovable.dev/blog/series-b)
- [Lovable hits $400M ARR (Bloomberg)](https://www.bloomberg.com/news/articles/2026-03-12/vibe-coding-startup-lovable-hits-400-million-recurring-revenue)
- [Lovable revenue/funding (Sacra)](https://sacra.com/c/lovable/)
- [Lovable adds $100M revenue last month (TechCrunch)](https://techcrunch.com/2026/03/11/lovable-says-it-added-100m-in-revenue-last-month-alone-with-just-146-employees/)
- [Bolt vs Lovable comparison (NoCode MBA)](https://www.nocode.mba/articles/bolt-vs-lovable)
- [V0 vs Bolt vs Lovable (NxCode)](https://www.nxcode.io/resources/news/v0-vs-bolt-vs-lovable-ai-app-builder-comparison-2025)
- [How bolt.new works (PostHog newsletter)](https://newsletter.posthog.com/p/from-0-to-40m-arr-inside-the-tech)

## Cross-references

- [`v0_vercel_react_ui.md`](v0_vercel_react_ui.md) — основной конкурент в категории
- [`design_prompts_library_2026.md`](design_prompts_library_2026.md) — промпты для full-stack apps
- [`claude_design_skills_extended.md`](claude_design_skills_extended.md) — frontend-design skill против AI-slop
- [`notion_prototype_playground_workflow.md`](notion_prototype_playground_workflow.md) — альтернатива: Claude Code + локальный Next.js
- [`figma_ai_suite.md`](figma_ai_suite.md) — Figma Make как design-side альтернатива

## Changelog

- 2026-05-03 — создан. Контекст: Lovable достиг $400M ARR (фев 2026), Bolt $40M ARR — категория «full-stack AI app builder» закрепилась как отдельная от «AI UI generator» (v0).
