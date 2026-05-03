# Portfolio for Design Engineer (backend → DE transition)

## TL;DR

Backend-dev с 10 лет опыта собирает Design Engineer портфолио иначе, чем junior-designer. **Production code на public URL > Figma mockups.** GitHub-присутствие (libraries, demos, repo для самого сайта) — твоё конкурентное преимущество перед обычными designers, которые не пишут код. Reference-портфолио в 2026: [brianlovin.com](https://brianlovin.com) (Notion, ex-GitHub), [paco.me](https://paco.me) (Linear, ex-Vercel), [rauno.me](https://rauno.me) (Vercel Staff DE), [emilkowal.ski](https://emilkowal.ski) (Linear, ex-Vercel). Все — **Next.js + Vercel**, GitHub публичный, репозиторий сайта open-source. Минимум: 3-4 case study + 2-3 живых демо (interactive component на public URL) + личный сайт собранный руками. Не Read.cv (он для product designers), а **own domain + Next.js + GitHub link на каждый проект**.

---

## 1. Почему backend-dev'у нужен другой портфолио, чем junior-designer

Hiring manager Vercel/Linear/Stripe видит твой CV: «10 лет Go/Python/TS». Первая мысль — *«может ли он реально проектировать UI или просто пишет API?»*. Доказательство нужно за 30 секунд скана сайта.

**Конкурентные преимущества (использовать!):**
- Уже умеешь deploy, CI/CD, performance, accessibility (на code-уровне)
- Понимаешь системы → design systems как код близки тебе
- Можешь показать **production-grade сайт** (не Webflow, не Framer)
- Можешь built **own components** (свой `<Button>`, свой modal, своя tooltip-библиотека)

**Уязвимости (закрыть!):**
- Visual taste — не доказан (CV не показывает «красивое»)
- Typography craft — backend-CV не свидетельствует
- Interaction polish — нужно физическое доказательство
- Process artifacts — вряд ли есть Figma-файлы из прошлого

**Стратегия:** портфолио = **доказательство закрытия уязвимостей через код-преимущества**. Не «вот мои Figma-mockups» (нет 5 лет наработок), а «вот живой сайт где каждая деталь моя».

---

## 2. Reference-портфолио: что копировать у топов

### 2.1 Brian Lovin — [brianlovin.com](https://brianlovin.com)

Staff Product Designer @ Notion (ранее GitHub Mobile 4 года, ex-Spectrum founder, ex-Facebook payments).

**Stack:** Next.js 15 + Tailwind + Supabase + Framer Motion, deploy Vercel.

**Что взять:**
- Сайт — **open-source на GitHub** ([github.com/brianlovin/briOS](https://github.com/brianlovin/briOS)) — это сама по себе case study
- Sidebar-навигация как у настоящего product (не landing page) — показывает product-mindset
- Personal blog + bookmarks + reading list — content-driven, не статичная визитка
- Changelog раздел ([changelog.brianlovin.com](https://changelog.brianlovin.com)) — версионирование сайта как продукта

**Lesson:** для backend-dev — это формат, который показывает «я могу построить и поддерживать продукт от и до». Идеален для тебя.

### 2.2 Paco Coursey — [paco.me](https://paco.me)

Design Engineer @ Linear (ex-Vercel, начал интерном). Цитата: *«Design is ideas, waiting for Code to bring it to life.»*

**Что взять:**
- Минималистичный home page с **списком проектов** (не case studies — компонентов, экспериментов, тулзов)
- Каждый проект ссылка: либо живой URL, либо GitHub repo, либо blog post
- Очень мало текста — **работа говорит сама**

**Lesson:** ты пишешь меньше «я сделал», больше показываешь живой результат. Подходит engineer-mindset.

### 2.3 Rauno Freiberg — [rauno.me](https://rauno.me) + [devouringdetails.com](https://devouringdetails.com)

Staff Design Engineer @ Vercel (ex-Browser Company, designed Arc browser). Цитата: *«Build, build, build.»*

**Что взять:**
- [devouringdetails.com](https://devouringdetails.com) — отдельный сайт-эссеистика с интерактивными UI-разборами
- Каждое демо — `<iframe>` с реальным компонентом, не gif/video
- Заголовок «Devouring Details» — **позиционирование** (его niche — крафт)

**Lesson:** заведи отдельный «micro-blog» с интерактивными постами про UI. Это покажет: (а) ты пишешь код, (б) ты разбираешь детали, (в) ты публикуешься.

### 2.4 Emil Kowalski — [emilkowal.ski](https://emilkowal.ski)

Design Engineer @ Linear (ex-Vercel). Создатель **Sonner** (toast lib для React) и **Vaul** (drawer lib).

**Что взять:**
- Главная: **3 проекта** (Sonner, Vaul, Animations on the Web course) + 14+ статей — больше ничего
- Курс «[Animations on the Web](https://animations.dev)» — собственный продукт, монетизация
- GitHub Sponsors кнопка — open-source как часть identity

**Lesson:** **build один open-source компонент** который реально нужен community. Это твой mega-signal. Backend-dev может: rate-limiter UI, log-viewer component, latency-visualizer — что-то на стыке твоих доменов.

---

## 3. Стек: почему Next.js + Vercel — правильный выбор

Все 4 reference-сайта на **Next.js + Vercel**. Это не случайность.

**Почему именно этот стек:**
1. **Vercel hires DEs** — твой сайт на их платформе = ты «свой» с момента contact
2. **Next.js — стандарт индустрии** в 2026 (App Router, RSC, Server Actions)
3. **Free hosting** + custom domain ~$15/год
4. **Edge functions, image optimization, analytics built-in** — performance-баллы автоматом
5. **Showcasing Vercel features** = «я знаю экосистему»

**Альтернативы и trade-off'ы:**

| Стек | Когда выбрать | Когда НЕ выбрать |
|------|---------------|------------------|
| Next.js + Vercel | По умолчанию для DE | — |
| Astro + Cloudflare | Content-heavy сайт, минимум JS | Если target — Vercel hire |
| Remix + Fly.io | Backend-style data flows | Меньше DE-сообщество |
| SvelteKit + Vercel | Хочешь стоять out (не React) | Меньше jobs в DE-нише |
| Framer / Webflow | НЕ для DE-портфолио | DE-роль = код. Disqualifying. |
| Read.cv | Product designer, не DE | Нет ownership, нет code showcase |

**Вердикт:** для backend → DE — **Next.js 15 (App Router) + TypeScript + Tailwind + Framer Motion + Vercel**. Других вариантов реально нет.

---

## 4. Структура DE-портфолио (template)

```
yourname.com/
├── /                         ← Hero + список 3-5 проектов + 1-2 строки кто ты
├── /about                    ← Background + transition story (10 yrs backend → DE)
├── /work/[project-slug]      ← Case studies (3-4)
│   ├── api-dashboard/        ← Project 1: dashboard для своего бывшего pet-project
│   ├── component-library/    ← Project 2: open-source DS components
│   └── case-study-3/
├── /writing                  ← Blog: technical posts, UI breakdowns
├── /demos                    ← Interactive playgrounds (как rauno.me)
├── /uses                     ← Stack / setup (community-pattern)
├── /now                      ← Что делаешь сейчас (https://nownownow.com)
└── /resume.pdf               ← Скачиваемый CV
```

**Минимум для launch:** `/`, `/about`, 3 case studies, контактный email. Остальное — добавлять итеративно.

---

## 5. Что показывать, когда у тебя 10 лет backend на CV

### 5.1 Case studies — не «UX redesign for FAANG», а реальное

Не делай fake-cases типа «redesigned Twitter». Hiring managers видят такие пачки. Делай **то, где у тебя есть unfair advantage**:

**Идеи case studies для backend → DE:**

1. **Internal tool, который ты переделал.** Пример: «Я работал в backend-команде, наш log-viewer был ужасен. За 2 недели я сделал новый интерфейс на Next.js, теперь юзают 40 инженеров.» — показывает product-thinking.

2. **Open-source компонент с реальными usage-метриками.** Пример: Sonner у Emil — 12k+ stars, used by Linear/Vercel. Твой компонент не должен быть таким, но 100+ stars + 5 production-deploys — strong.

3. **Personal product/SaaS.** Pet-project с публичным URL, реальной auth, реальной БД. Можно показать: design decisions, что менял после feedback, как итерировал. Хороший пример — собственный analytics-tool, productivity-app, niche-SaaS.

4. **Migration / redesign existing product.** «Я перепроектировал админку нашего внутреннего сервиса. Before/after скриншоты + скрин нового UI.» Backend-mindset позволяет показать: «вот что было плохо технически, вот как редизайн это починил».

5. **Component library / design system.** Если ты построил DS для своей компании в виде кода — это **готовый case study уровня Senior**. Tailwind preset + 20 компонентов = ты Senior DE по resume.

### 5.2 Что НЕ работает

- ❌ Figma-mockups без implementation — «я перерисовал Stripe checkout» без code = красная флажок
- ❌ Marketing landing pages «я бы редизайнил Notion» — saturated, никто не верит
- ❌ Mobile-приложение в Figma если у тебя нет iOS/Android опыта — слабо
- ❌ Crypto / web3 unless ты actually работал в этом

### 5.3 Что показывать ВМЕСТО

| Слабая попытка | Сильная замена |
|----------------|----------------|
| «Redesign of Twitter» | Свой open-source toast/modal компонент с usage |
| Figma mockups мобильного банкинга | Production-deployed dashboard для реального data |
| Generic landing-page redesign | Migration legacy admin → modern UI с before/after |
| Concept «design system» в Figma | Tailwind preset + Storybook + npm publish |
| «Дизайн e-commerce» | Real Vercel-deployed pet-project с auth + DB |

---

## 6. Case study format для DE (отличается от UX)

Стандартный UX case study (problem → research → wireframes → final) **не подходит DE**. DE case study фокусируется на **craft + technical decisions + implementation**.

### Template DE case study

```markdown
# Project: Component Library X

## Context (1 abzac)
Что строил, для кого, зачем. БЕЗ выдуманных personas.

## Technical decisions (3-5 пунктов)
- Why React vs Vue — кратко
- Why Radix as primitives — что дало
- Why CSS variables vs CSS-in-JS — performance trade-off
- Why no-bundler vs bundle — DX trade-off

## Design decisions (3-5 пунктов)
- Color palette: 60-30-10, hex values, why
- Typography: stack, modular scale (1.250)
- Motion: timing curves, durations, ease functions
- Density: 4px base grid, why

## Live demo
<iframe src="..."> или ссылка на deployed example

## Code snippets (3-4 блока)
Самые интересные парты — animation logic, accessibility hook, edge-case

## What I learned (1 параграф)
Honest reflection — что не получилось, что итерировал

## Tech stack
- Next.js 15
- TypeScript
- Tailwind 4
- Framer Motion 12
- Radix UI
- Vercel

## Links
- Live: vercel-app.vercel.app
- Repo: github.com/you/project
- npm: npmjs.com/package/x
```

**Длина:** 600-1200 слов на case study. Меньше — слишком shallow, больше — никто не дочитает.

---

## 7. Bootstrap: 4-week план

Если у тебя **нет** портфолио сейчас — вот реалистичный план:

### Week 1: foundation
- Купи domain (`yourname.com` ~$15/год)
- `npx create-next-app@latest` + Tailwind + TypeScript
- Deploy на Vercel в первый день (даже placeholder)
- Setup GitHub repo, public
- Найди 3 reference-сайта, screenshot их структуру

### Week 2: content base
- Hero + about page + 1 case study skeleton
- Завести `/writing` с 1-2 техническими постами
- Подключить плавную navigation (View Transitions API)
- Dark mode (`prefers-color-scheme` + Tailwind)
- Deploy после каждого commit (auto via Vercel)

### Week 3: case study mining
- 3 case studies (internal tool / OSS comp / pet-project)
- Каждый — live deploy + GitHub link + 600-1200 слов
- Скриншоты в WebP, < 200KB каждый
- Lighthouse 95+ обязательно

### Week 4: polish + launch
- Custom OG images (Next.js `opengraph-image.tsx`)
- Sitemap, RSS, robots.txt
- Plausible / Vercel Analytics
- 2 peer review (друг-designer + друг-engineer)
- Submit на [Read.cv](https://read.cv) profile (как cross-link), [designengineer.fyi](https://designengineer.fyi), Twitter announcement

**Итого: 1 месяц при ~10 часах в неделю = launchable портфолио.**

---

## 8. GitHub-присутствие как часть портфолио

Backend-dev'у с 10 лет опыта — GitHub скорее всего **уже впечатляющий**, но скорее backend-stuff. Нужно сделать его **DE-friendly**:

### 8.1 Pin'ned repos (топ профиля) — заменить

```
До                                После
─────────────────────────────────  ─────────────────────────────────
github.com/me/go-microservice     github.com/me/your-portfolio (Next.js)
github.com/me/python-cli-tool     github.com/me/component-x (OSS UI lib)
github.com/me/k8s-operator        github.com/me/pet-project-saas
github.com/me/aws-helper          github.com/me/animations-playground
github.com/me/sql-migrations      github.com/me/figma-plugin (если есть)
github.com/me/dotfiles            github.com/me/dotfiles (оставить)
```

Backend-projects не убирать вовсе — они доказывают seniority. Просто **переподнять верх** UI/DE-related.

### 8.2 README.md как visual portfolio

Главный repo — твой портфолио-сайт — должен иметь README.md с:
- Скриншот home page (большой)
- Tech stack badges (Next.js, TS, Tailwind)
- Live demo link
- License

### 8.3 Open-source contributions

Если ты contribute в [Radix UI](https://github.com/radix-ui), [shadcn/ui](https://github.com/shadcn-ui/ui), [Framer Motion](https://github.com/framer/motion), [Sonner](https://github.com/emilkowalski/sonner) — даже 1 PR =  **mega-signal**. Hiring manager Vercel/Linear проверят твой GitHub в первые 5 минут.

---

## 9. Read.cv vs own site vs hybrid

Backend-dev может ошибиться, выбрав Read.cv как primary. Это не работает для DE.

### 9.1 Read.cv

- Сделан для **product designers** (visual case studies)
- Нет showcase кода
- Нет ownership (контент привязан к платформе)
- НЕТ кастомного дизайна (плохо для DE — тебе нужно показать craft)

**Verdict:** Read.cv = **secondary** или skip. Можно сделать profile как cross-link, но не primary.

### 9.2 Own site (Next.js + Vercel)

- **Primary** для DE
- Showcase code + design + product-thinking
- Ownership, портативность
- SEO, custom domain

### 9.3 Hybrid pattern (recommended)

```
Primary:    yourname.com (Next.js + Vercel)
Secondary:  github.com/yourname (pin'ned repos = visual)
Tertiary:   read.cv/yourname (one-page summary + link to main)
Quaternary: linkedin.com/in/yourname (recruiters)
```

Каждый указывает на main. Main — single source of truth.

---

## 10. Performance & accessibility — твой unfair advantage

Большинство designers НЕ умеют делать сайт с Lighthouse 95+. Ты — backend-dev — умеешь. **Используй это как differentiator.**

### Targets для портфолио:
- LCP < 1.5s
- CLS < 0.05
- INP < 200ms
- Lighthouse Performance: 95+
- Lighthouse Accessibility: 100
- Lighthouse SEO: 100
- Bundle size: < 100KB initial JS

### Accessibility wins (показать в case study):
- Keyboard navigation работает везде
- Focus rings visible (не disabled)
- Color contrast WCAG AAA
- `prefers-reduced-motion` respected
- Screen reader проверен (VoiceOver mac)
- Skip-to-content link

**В about-странице упомяни эти метрики.** Это immediate signal: «этот человек думает как product engineer».

---

## 11. Контент-стратегия: writing как DE-signal

Reference-DE'и **много пишут**: Rauno (devouringdetails), Emil (14+ постов), Brian (постоянный blog). Writing — proof что:
- Ты глубоко мыслишь о UI
- Ты можешь объяснить
- Ты публично участвуешь в community

### Темы для backend → DE writing:
1. **«Building X as a backend dev»** — твой transition опыт
2. **«How I built [component]»** — technical breakdown OSS-проекта
3. **«Lessons from migrating legacy admin to Next.js»** — case study формата blog
4. **«Animation timing curves, explained for engineers»** — bridging design ↔ code
5. **«Why I switched stacks for my portfolio»** — DE thought process

**Ритм:** 1 пост / 2 недели = 25-30 постов в год. После 10-15 — у тебя authority в нише.

**Платформа:** в `/writing` на твоём сайте (МDx + Next.js). НЕ Medium, НЕ Substack — own everything.

---

## 12. Anti-patterns (red flags для DE)

1. **Сайт не на коде** (Webflow, Framer, Squarespace) — disqualifying для DE-роли
2. **Нет GitHub link** на сайте — где код?
3. **Нет live demo** в case studies — только скриншоты = слабо
4. **Lighthouse < 80** — designer не умеет performance? Для DE это immediate fail
5. **«Designed for FAANG» fake-projects** — все в индустрии видели одинаковые Twitter-redesigns
6. **Шрифты не загружены** (FOUT/FOIT не fix) — basics
7. **Image не optimized** (PNG > 1MB) — basics
8. **Mobile broken** — designer не проверил mobile = огромный red flag
9. **Animations performance plохой** (junky scroll) — DE-disqualifier
10. **Нет dark mode** — менее critical, но 2026-стандарт у DE-сайтов
11. **Auto-playing video с sound** — UX-disqualifier
12. **Read.cv-only без own site** — для DE-роли not enough
13. **Слишком много case studies (8+)** — paralysis. Лучше 3-4 deep
14. **Outdated stack** (Create React App, jQuery) — signal что не следишь за индустрией

---

## 13. Конкретный template (forkable)

Если хочешь **starting point** — вот open-source стартеры для DE-портфолио 2026:

1. **[github.com/leerob/site](https://github.com/leerob/site)** — Lee Robinson (VP Vercel) — Next.js 15 + MDX + Drizzle + Postgres. Production-grade.
2. **[github.com/brianlovin/briOS](https://github.com/brianlovin/briOS)** — Brian Lovin — sidebar navigation, blog, bookmarks, full-stack
3. **[github.com/shadcn-ui/taxonomy](https://github.com/shadcn-ui/taxonomy)** — shadcn — App Router pattern showcase
4. **[github.com/timlrx/tailwind-nextjs-starter-blog](https://github.com/timlrx/tailwind-nextjs-starter-blog)** — content-focused, lightweight
5. **[github.com/withastro/astro/tree/main/examples/portfolio](https://github.com/withastro/astro/tree/main/examples/portfolio)** — Astro alternative

**Workflow:** clone → strip → adapt 2-3 дня → начни заполнять контентом. Не пиши с нуля unless хочешь именно этот процесс показать (тоже валидно).

---

## 14. Чеклист перед launch

- [ ] Custom domain (`yourname.com`)
- [ ] HTTPS automatic (Vercel default)
- [ ] Lighthouse 95+ Performance, 100 A11y/SEO
- [ ] Mobile checked на real device
- [ ] Dark mode toggle (или auto)
- [ ] OG image для каждой страницы
- [ ] 3-4 case studies с live demo + GitHub link
- [ ] About page с transition story (backend → DE)
- [ ] Email contact visible (mailto:)
- [ ] GitHub pin'ned repos обновлены
- [ ] LinkedIn → точка на сайт
- [ ] Read.cv profile (cross-link)
- [ ] Twitter/X bio → точка на сайт
- [ ] CV.pdf скачиваемый
- [ ] Plausible / Vercel Analytics
- [ ] Sitemap.xml, robots.txt, RSS
- [ ] Repository portfolio-сайта public на GitHub
- [ ] README.md с скриншотом + stack badges
- [ ] 2 peer reviews (designer + engineer)
- [ ] Lighthouse re-check после launch

---

## 15. Further reading

- [Brian Lovin — briOS GitHub repo](https://github.com/brianlovin/briOS) — full-stack personal site reference
- [Paco Coursey — paco.me](https://paco.me) — Linear DE portfolio
- [Rauno Freiberg — rauno.me](https://rauno.me) + [devouringdetails.com](https://devouringdetails.com) — Vercel Staff DE
- [Emil Kowalski — emilkowal.ski](https://emilkowal.ski) — Linear DE, Sonner/Vaul author
- [Lee Robinson — leerob.io](https://leerob.io) — Vercel VP, full-stack DE site
- [Vercel Design Engineering blog](https://vercel.com/blog/design-engineering-at-vercel) — what they hire for
- [designengineer.fyi](https://designengineer.fyi) — curated DE portfolio examples
- [shadcn — taxonomy.lol](https://taxonomy.lol) — Next.js 15 patterns for DE
- [Bestfolios — DE filter](https://bestfolios.com) — curated portfolios
- [Read.cv — featured profiles](https://read.cv) — design community signal
- [Pageflows](https://pageflows.com) — UX flows reference
- [Mobbin](https://mobbin.com) — UI patterns library, paid

---

## Cross-references

- [`portfolio_structure.md`](portfolio_structure.md) — общая структура портфолио (для product designer и DE)
- [`case_study_writing.md`](case_study_writing.md) — case study форматы и storytelling
- [`interview_for_backend_to_designer.md`](interview_for_backend_to_designer.md) — как защищать портфолио в интервью
- [`design_engineer_career_path.md`](design_engineer_career_path.md) — DE как роль и карьерная траектория
- [`../11_practice_workflow/linear_design_culture.md`](../11_practice_workflow/linear_design_culture.md) — что Linear ценит в DE (когда создан)
- [`../11_practice_workflow/stripe_design_engineering.md`](../11_practice_workflow/stripe_design_engineering.md) — Stripe DE workflow (когда создан)
- [`../01_foundation/design_engineer_mental_model.md`](../01_foundation/design_engineer_mental_model.md) — DE mindset (когда создан)

---

## Changelog

- **2026-05-03** — создан. Backend-dev → DE специфика: Next.js + Vercel stack как default, Brian Lovin / Paco Coursey / Rauno Freiberg / Emil Kowalski reference-портфолио, GitHub presence, OSS contributions, performance/a11y как unfair advantage, 4-week bootstrap план.
