# 07 — Onboarding & User Success: первый опыт и активация

## TL;DR

Onboarding — не «туториал в начале», а целая система: pre-signup expectation setting → signup flow → first-run experience (FRE) → progressive onboarding (по мере освоения) → ongoing nudges. Цель — довести пользователя до **aha-moment** (когда он понимает ценность) и **activation** (когда он сделал key action). Long upfront tutorial — главный антипаттерн, конвертит хуже чем пустой dashboard. Лучший onboarding — empty state'ы как onboarding, contextual tooltips at point of need, demo data, templates. Coachmarks / product tours (Appcues, Pendo, Userflow) — для ongoing feature discovery, не для onboarding. Activation metric (DAU/PMF) measures success.

---

## 1. Что такое onboarding и почему «туториал в начале» — антипаттерн

Onboarding — процесс превращения нового пользователя в активного, успешного пользователя продукта. Это **не модальное окно с tour'ом** — это последовательность touchpoints от первого контакта до habit formation.

```
┌──────────────────────────────────────────────────────────┐
│ ONBOARDING ЭТАПЫ                                          │
│                                                            │
│ 1. PRE-SIGNUP        Marketing → expectation setting       │
│                                                            │
│ 2. SIGNUP            Account creation flow                 │
│                                                            │
│ 3. FIRST-RUN (FRE)   Первое впечатление от продукта       │
│                                                            │
│ 4. ACTIVATION        Достижение aha-moment                 │
│                                                            │
│ 5. PROGRESSIVE       Learning advanced features over time  │
│                                                            │
│ 6. HABIT             Возвращается без триггера             │
│                                                            │
│ 7. EXPANSION         Использует больше / приглашает других │
└──────────────────────────────────────────────────────────┘
```

**Почему long upfront tutorial плохо:**
- Пользователь хочет попробовать, не учиться
- Информация без контекста забывается за минуту (90% по Ebbinghaus forgetting curve)
- Пропуск tutorial = пользователь чувствует «всё, теперь сам»
- Не учитывает что пользователи разной expertise
- Создаёт «театральное» впечатление продукта

**Что вместо:**
- Bring user **to value as fast as possible**
- Учи **at point of need** (contextual)
- Используй **empty states** как onboarding moments
- **Templates / demo data** — сразу видно что возможно
- **Progressive disclosure** — показывай advanced когда basics освоены

---

## 2. Activation metric и aha-moment

**Activation metric** — действие, которое сильно коррелирует с retention. Конкретный, measurable, observable. Каждый продукт имеет свою.

**Examples:**

| Продукт | Activation metric (примерно) |
|---------|-------------------------------|
| Slack | Team отправил 2000 сообщений |
| Facebook | Друзей >7 за 10 дней |
| Twitter | Подписался на 30+ accounts |
| Dropbox | Загрузил 1+ файл в shared folder |
| Notion | Создал 5+ pages |
| Figma | Создал документ + invited collaborator |
| Airbnb | Забронировал |
| Linear | Команда создала 25+ issues |

**Aha-moment** — момент когда пользователь субъективно понимает ценность продукта. Часто **предшествует** activation metric.

**Examples aha:**
- Slack — увидел real-time message от коллеги, ответил, получил instant reply
- Notion — увидел как pages вложены и связаны
- Linear — закрыл issue и увидел auto-update в Slack/email
- Figma — увидел что коллега двигает курсор в real-time

**Связь:** дизайн onboarding ведёт к aha → продолжающее использование ведёт к activation.

**Как найти activation metric для своего продукта:**
1. Cohort analysis: что отличает retained users от churned на week 1, 2, 4
2. Survey активных пользователей: «когда вы поняли, что это для вас?»
3. Funnel analysis: где основные drop-offs в первые сессии
4. A/B test: ускорение пути к hypothesised activation → improved retention?

---

## 3. Signup flow

Самая дорогая транзакция в продукте. Каждое поле = % потерянных пользователей.

```
┌──────────────────────────────────────────────────────────┐
│ ОПТИМАЛЬНЫЙ SIGNUP                                         │
│                                                            │
│ 1. Минимум полей                                           │
│    Email + password ИЛИ social login                       │
│    Всё остальное — после первого value                    │
│                                                            │
│ 2. Social login options                                    │
│    Google, Apple, GitHub, Microsoft (по контексту)         │
│    Снижает trial friction на 30–50%                       │
│                                                            │
│ 3. Magic link option (passwordless)                        │
│    Notion, Slack, Linear используют                       │
│    Убирает password friction                              │
│                                                            │
│ 4. Email verification — defer if possible                  │
│    Allow access immediately, verify softly                │
│    OR — verify только перед critical actions               │
│                                                            │
│ 5. Profile completion — postpone                           │
│    Имя/фото/команда — после первого value                  │
│    Optional fields в empty state'ах позже                  │
└──────────────────────────────────────────────────────────┘
```

**Anti-patterns в signup:**
- Email + password + name + company + role + how heard + use case = 6 fields = 50% drop
- Mandatory phone number для free trial
- CC required для free trial без необходимости
- Captcha agressive (особенно reCAPTCHA on every attempt)
- Email verification gating всё (пользователь ещё не получил email — уходит)

**Two paradigms signup:**

**A. Frictionless** (B2C, productivity tools, content)
- Email + password OR social
- Сразу в продукт
- Verify softly
- Examples: Notion, Linear, Figma

**B. Qualified** (B2B SaaS, enterprise, high-touch)
- Email + company + role
- Demo / sales call request
- Trial request approval
- Examples: Salesforce, Workday, Datadog

Выбирай по value-per-user economics. B2C — frictionless. B2B с high ACV — qualified.

См. также [`05_forms_inputs.md`](05_forms_inputs.md) для form best practices.

---

## 4. First-run experience (FRE)

FRE — что видит пользователь сразу после signup. Это **не туториал** — это первое use of product.

**Components FRE:**

```
┌──────────────────────────────────────────────────────────┐
│ FRE BLUEPRINT                                              │
│                                                            │
│ 1. Welcome (опционально, очень коротко)                    │
│    1 экран max, skipable                                   │
│    Re-state ценность                                       │
│                                                            │
│ 2. Personalization (опционально)                          │
│    1–3 questions для customization                         │
│    Use case, role, team size                               │
│    Influence default templates                             │
│                                                            │
│ 3. Sample / demo content                                   │
│    Pre-populated workspace                                │
│    Templates                                              │
│    Sample data to explore                                  │
│                                                            │
│ 4. First task suggestion                                   │
│    Inline или contextual nudge                            │
│    «Try [single action]» — singular focus                  │
│                                                            │
│ 5. Empty state at first use                                │
│    Not really empty — guide to action                     │
└──────────────────────────────────────────────────────────┘
```

### FRE patterns

**1. Empty workspace + guide**
- User лендится в pure empty workspace
- Visible CTA(s) + helpful text
- Examples: Linear (create first issue), Notion (create first page)
- Pro: clean, не overwhelming
- Con: может выглядеть пусто, нет «продукт уже работает» feeling

**2. Pre-populated demo workspace**
- User видит sample data (Sample Project, Sample Customers)
- Может explore, edit, delete
- Examples: Figma (FigJam onboarding template), Linear sample project
- Pro: immediate value perception
- Con: user может confused что real vs demo

**3. Setup wizard**
- 3–5 step setup для personalization
- «What's your team size?» «What's your role?»
- Examples: Slack workspace setup, Notion templates picker
- Pro: customized experience
- Con: friction если too long

**4. Templates gallery**
- User выбирает template для start
- Examples: Notion templates, Figma community
- Pro: shows possibility, head start
- Con: choice paralysis

**5. Interactive tutorial**
- User делает small interactive task в guided way
- Examples: Linear's «type / for commands», Notion's example page
- Pro: learning by doing
- Con: легко переусердствовать

**Best:** combine 2-3. Welcome (skip) → personalization (2 questions) → pre-populated workspace + first task suggestion.

---

## 5. Progressive onboarding

Пользователь не должен учить весь продукт сразу. **Progressive disclosure** = вводи концепции по мере того как они становятся relevant.

**Принцип:** показывай feature только когда пользователь готов его использовать.

**Examples:**

| Trigger | Disclose |
|---------|----------|
| Created 5+ items | Mention bulk actions, filtering |
| Used feature X 3+ times | Suggest related advanced feature Y |
| Has 2+ team members | Introduce collaboration features |
| Hit free tier limit | Explain upgrade benefits |
| Reached threshold of complexity | Suggest folders, tags, organization |
| Used product 7 days | Suggest mobile app, integrations |

**Implementation:**
- Inline tips after action («By the way, you can also...»)
- Empty state of advanced section («When you have X, this will show Y»)
- Contextual hints (`?` icon с popover)
- Periodic email nudges с specific tip
- Notification center inside product

**Tools:** Appcues, Pendo, Userflow, Intercom Product Tours, Chameleon — automate tip delivery based on user behavior.

---

## 6. Empty states as onboarding

**Самый недоиспользуемый onboarding tool.** Каждый empty state = возможность учить.

```
┌──────────────────────────────────────────────────────────┐
│ EMPTY STATE как ONBOARDING MOMENT                          │
│                                                            │
│   ┌────────────────────────────────┐                      │
│   │     [Illustration / icon]       │                      │
│   │                                 │                      │
│   │     Heading: что это            │                      │
│   │     Body: зачем нужно           │                      │
│   │     [Primary CTA]               │                      │
│   │     [Try with template]         │                      │
│   │     [Watch 30s tutorial] ↪      │                      │
│   └────────────────────────────────┘                      │
└──────────────────────────────────────────────────────────┘
```

**Examples хороших empty states:**
- **Linear** «No issues yet» с обязательным CTA + keyboard shortcut hint
- **Notion** «Get started with a template» — direct path
- **Stripe** «Connect your bank» — clear next step с screenshots
- **GitHub** «Create your first repository» с template suggestions
- **Spotify** «Liked songs will appear here» с suggestion how to like

См. подробнее [`06_empty_error_loading_states.md`](06_empty_error_loading_states.md) §3.1.

---

## 7. Tooltips, coachmarks, product tours

Эти три патерна часто путают, но играют разные роли.

```
┌──────────────────────────────────────────────────────────┐
│ THREE GUIDED PATTERNS                                      │
│                                                            │
│ TOOLTIP                                                    │
│   • Triggered by hover / focus                             │
│   • Краткое supplementary info                             │
│   • Persistent (доступен в любой момент)                   │
│   • Не блокирует UI                                        │
│                                                            │
│ COACHMARK / CALLOUT                                        │
│   • Triggered by event (first visit, new feature)          │
│   • Указывает на specific UI element                       │
│   • Dismissible, обычно not recurring                      │
│   • Single actionable message                              │
│                                                            │
│ PRODUCT TOUR                                               │
│   • Sequential coachmarks, multiple steps                  │
│   • «Take the tour» CTA                                    │
│   • Skippable, exit at any point                           │
│   • Usually for new feature reveal                         │
└──────────────────────────────────────────────────────────┘
```

### Coachmarks best practices

- Single message per coachmark (не stacked instructions)
- Anchored к specific element (с visual pointer)
- Dismiss mechanism (X, Esc, click outside)
- Don't repeat — once shown, mark as seen
- Trigger smart (after relevant action, не at random)
- A11y: accessible to screen reader, keyboard

**Anti-patterns coachmarks:**
- 5 coachmarks at once on first visit (overwhelming)
- Coachmark blocking the very element it explains
- No way to dismiss (forced read)
- Re-appearing on every visit
- Coachmark с длинным текстом (>2 lines)

### Product tours

**Когда полезны:**
- Major redesign / new product launch
- Power features для existing power users
- After upgrade to higher tier (показать new capabilities)

**Когда вредны:**
- First-run для new user (overwhelming)
- For self-explanatory UI
- Когда user explicitly skipped previous tour

**Best practices:**
- ≤5 steps
- Skip / exit prominent
- Each step одно core message
- Resume ability (can restart from settings)
- Don't auto-trigger after dismissed

### Tools для tours

| Tool | Сильные стороны | Цена |
|------|-----------------|------|
| **Appcues** | Most mature, A/B test, segmentation | $250+/мес |
| **Pendo** | Combines tours + analytics | $500+/мес enterprise |
| **Userflow** | Designer-friendly, no-code | $200+/мес |
| **Intercom Product Tours** | Bundled with messaging | $100+/мес |
| **Chameleon** | UI-focused, themeable | $279+/мес |
| **Userpilot** | Mid-market alt | $300+/мес |
| **In-house** | Custom, no recurring cost | Dev time |

Для startup'а часто in-house проще; для scaling — Appcues / Userflow.

---

## 8. Onboarding для разных user segments

Не все пользователи одинаковы. Сегментируй и адаптируй onboarding.

**Сегментация на signup:**

| Question | Drives | Variation |
|----------|--------|-----------|
| Role (Designer/Dev/PM/CEO) | Default templates, tour focus | Different sample workspace |
| Company size | Features highlighted | Solo: hide team features; Enterprise: highlight admin |
| Use case | Sample data | Marketing project vs Engineering bug tracker |
| Expertise (новичок vs опытный) | Tour density | Скрыть для опытных |
| Migration source | Templates | Прибыл из Trello → Trello-style template |

**Implementation:** простая form 1–3 questions сразу после signup → conditional onboarding flow.

**Antipattern:** Universal onboarding для всех — теряет relevant conversation для каждого сегмента.

---

## 9. Activation metrics tracking

Без метрик не оптимизируешь.

**Базовая funnel analytics:**

```
Visited landing page                  100%
   │
   ▼
Started signup                        40%
   │
   ▼
Completed signup                      30%
   │
   ▼
Verified email                        25%
   │
   ▼
First session (>1 min)                20%
   │
   ▼
First key action                      15%
   │
   ▼
Activated (hit activation metric)     8%
   │
   ▼
Day 7 return                          5%
   │
   ▼
Day 30 return                         3%
```

**Метрики per step:**
- View → start rate
- Step completion rate
- Time per step
- Drop-off causes (errors, abandonment)

**Tools:**
- Mixpanel / Amplitude (event tracking, funnels)
- PostHog (open-source, includes session replay)
- Heap (auto-capture)
- Google Analytics 4 (basic funnels)

**Cohort analysis** — split users by signup week / source / segment and compare retention curves.

**Activation experiments:**
- A/B test: shorter signup vs longer
- A/B test: demo data vs empty start
- A/B test: tour on vs off
- A/B test: required onboarding step vs optional

См. также [`../02_ux_research/`](../02_ux_research/) для overall research methods.

---

## 10. Re-engagement и winback

Onboarding не заканчивается на activation. Если user dropped off:

**Re-engagement signals:**
- 7 days без активности → email с tip
- 30 days без активности → personal email с offer
- Cancelled subscription → exit survey + special offer
- Used product 1 раз и не вернулся → «Did you have trouble with...» email

**Winback campaigns:**
- Personalized («We saw you tried X, here's how to make it work»)
- Time-limited offer (discount, extra month)
- Not aggressive (3 max emails в campaign)
- Easy unsubscribe

**Tools:** Customer.io, Iterable, Braze для marketing automation. Inside product — Intercom, Pylon.

---

## 11. Onboarding для mobile vs web

Различия:

| Aspect | Web | Mobile |
|--------|-----|--------|
| First visit context | Less commitment | App download = более committed |
| Permission asks | Few | Notifications, location, contacts |
| Signup friction | Email + password ok | Apple/Google login предпочтительно |
| Tutorial | Empty states preferred | Carousel-style intro common |
| Notifications | Browser limited | Push есть, ask wisely |
| Updates | Auto на refresh | Update flow при new version |

**Mobile-specific onboarding:**
- **Permission requests** — не все upfront, contextual («Allow notifications когда X»)
- **Welcome carousel** — 2–3 slides max, skipable
- **Push notification ask** — после первого value, не immediately
- **Onboarding videos** — short (15–30s), inline, без блокировки
- **Mobile gestures** — first-time tip («Swipe to delete»)

---

## 12. Paywall UX

Если продукт freemium / trial → paywall — часть onboarding.

**Paywall типы:**

| Type | Когда |
|------|-------|
| **Hard paywall** | Newspapers, premium services |
| **Metered paywall** | After N free uses (NYT, Medium) |
| **Feature-gated** | Free features vs Pro features |
| **Soft paywall** | Show prompt but allow continue |
| **Reverse trial** | Full access N days → degrade to free |

**Best practices paywall:**
- **Show value first** — не paywall на signup
- **Plain pricing** — no «contact us» если возможно
- **Comparison table** — features per tier
- **Annual vs monthly** — обычно annual save 20%
- **Trust signals** — «cancel anytime», secure payment, money-back
- **Friction-free upgrade** — saved CC, one-click
- **Don't gate forever** — let user back to free if cancel

**Anti-patterns paywall:**
- Pop-up paywall на каждое действие
- Hidden pricing
- «Free trial» с required CC + auto-renewal без warning
- Disabled buttons без объяснения «why» (только показать paywall)
- Aggressive «Upgrade now!» каждые 5 минут

**Apple/Google constraints:**
- iOS — Apple IAP required для digital goods, 15–30% commission
- Android — flexibility больше с recent Play policy changes
- External payment links allowed in some categories (DMA in EU)

---

## 13. Personalization & smart defaults

Лучший onboarding — где product «знает» что пользователь хочет.

**Smart defaults sources:**
- **Signup form data** — role, use case, company size
- **OAuth provider** — name, email, avatar, company (LinkedIn / Google)
- **Browser locale** — language, timezone, currency
- **Geolocation** — country, region
- **Referrer** — что искали в Google → персонализация landing
- **Marketing campaign** — UTM params → tailor experience
- **Behavior on landing** — what they clicked → infer interest

**Application:**
- Pre-fill profile fields (name from OAuth)
- Suggest templates by role
- Show relevant integrations (если PM — show Jira)
- Default workspace name (`{First Name}'s workspace`)
- Currency / timezone selector pre-filled

**Принцип:** «не спрашивай то, что можешь узнать сам».

---

## 14. Onboarding patterns: real-world references

**Linear** — minimal onboarding, demo project, keyboard shortcut hints inline.
**Notion** — templates gallery, sample workspace, contextual help.
**Figma** — community templates, Figjam onboarding (interactive playground).
**Slack** — workspace setup wizard + invite teammates as core step.
**Stripe** — segmented onboarding by use case (Payments vs Connect vs Billing).
**Airtable** — sample base + template gallery.
**Spotify** — pre-populated playlists by signup answers.
**Duolingo** — gamified onboarding with immediate first-lesson.
**Tesla** (in-car UI) — touch-based discovery без tutorial.

Изучай Page Flows и Mobbin для реальных onboarding flows live products.

---

## 15. Анти-паттерны onboarding

1. **15-step upfront tutorial** — drop-off >50% к шагу 5.
2. **Required CC for «free» trial** без объяснения.
3. **Forced email verification** до доступа в продукт.
4. **Onboarding нельзя skip** — фрустрация power users.
5. **«Aha» через сложную setup** — отложит pleasure пользователя.
6. **5 product tour coachmarks одновременно** — overwhelming.
7. **Tour reappearing на каждом visit** даже если seen.
8. **Empty state без CTA** в первом use.
9. **«Welcome!»** popup без content (просто decoration).
10. **Activation metric не определена** — не знаешь optimize что.
11. **Tutorial без real product interaction** (демо-режим где ничего не делает).
12. **Universal onboarding для всех segments** — не personal.
13. **Permission asks all upfront** (notifications, location) на mobile.
14. **«Confetti» на каждое small action** — обесценивает реальные achievements.
15. **Upsell на signup screen** — пугает trial users.
16. **Long video intro** на autoplay — пользователь skip'ает или закрывает.
17. **Mandatory profile fill** до использования.
18. **Не trackable funnel** — невозможно понять где drop-off.
19. **Generic copy «Welcome to [Product]!»** без context value.
20. **Аnnoying timer / countdown** в paywall.
21. **Аutomated emails 3 раза в первый день** — спам.
22. **Onboarding optimized for marketing screenshots**, не для real users.

---

## 16. Onboarding workshop / audit

Каждый quarter audit:

**Process (3 часа):**
1. Walk through signup → first session своего продукта свежими глазами (или коллеги)
2. Time stamp каждый friction point
3. Map current funnel + drop-off rates
4. List 5 biggest drops + hypothesised причины
5. Hypothesis → experiment list
6. A/B test prioritization

**Walk-through вопросы:**
- Что надо было думать на каждом шаге?
- Где задумался / устал / запутался?
- Что лишнее?
- Где первый раз почувствовал value?
- Что осталось неясным?

---

## 17. Tools для onboarding

| Категория | Tool |
|-----------|------|
| Tours / coachmarks | Appcues, Pendo, Userflow, Chameleon, Userpilot |
| In-app messaging | Intercom, Pylon, Drift |
| Email automation | Customer.io, Iterable, Mailchimp, Loops, Resend |
| Analytics | Mixpanel, Amplitude, PostHog, Heap |
| Session replay | Hotjar, FullStory, LogRocket |
| Survey | Typeform, Tally, Sprig |
| A/B test | LaunchDarkly, Statsig, GrowthBook, Optimizely |
| Customer feedback | Canny, Productboard, Pendo Feedback |

См. также [`../07_tools_stack/04_research_tools.md`](../07_tools_stack/04_research_tools.md).

---

## 18. Принципы хорошего onboarding (summary)

1. **Time to value** — minimize. Aim for <2 minutes.
2. **Show, don't tell** — let user do, не watch.
3. **Progressive disclosure** — не учи всё сразу.
4. **Personalize** — different segments → different paths.
5. **Empty states are onboarding** — invest в них.
6. **Skippable** — power users должны иметь exit.
7. **Trackable** — measure activation funnel.
8. **Iterate** — A/B test continuously.
9. **Respect attention** — каждый prompt has cost.
10. **Aha-moment first** — defer everything else.
11. **Smart defaults** — don't ask what you can infer.
12. **Multi-touch** — onboarding is series, not one moment.

---

## 19. Further reading

- **NN/g:** «Application Onboarding» — [https://www.nngroup.com/articles/application-onboarding/](https://www.nngroup.com/articles/application-onboarding/)
- **NN/g:** «Onboarding Tutorials vs Contextual Help» — [https://www.nngroup.com/articles/onboarding-tutorials-vs-contextual-help/](https://www.nngroup.com/articles/onboarding-tutorials-vs-contextual-help/)
- **NN/g:** «Top 10 UX Mistakes in App Onboarding» — [https://www.nngroup.com/articles/mobile-app-onboarding/](https://www.nngroup.com/articles/mobile-app-onboarding/)
- **Smashing:** «Designing Better Mobile Onboarding Experiences» — [https://www.smashingmagazine.com/2017/02/designing-better-mobile-onboarding/](https://www.smashingmagazine.com/2017/02/designing-better-mobile-onboarding/)
- **Reforge:** «The Forgotten Half of Onboarding» (Casey Winters) — search Reforge content
- **Andrew Chen:** «How to find your magic / aha moment» — [https://andrewchen.com/](https://andrewchen.com/)
- **Useronboard.com** — teardown known products' onboarding — [https://www.useronboard.com/](https://www.useronboard.com/)
- **Page Flows** — recorded real onboarding flows — [https://pageflows.com/](https://pageflows.com/)
- **Mobbin Onboarding** — mobile onboarding examples — [https://mobbin.com/](https://mobbin.com/)
- **Appcues blog** — practical guides — [https://www.appcues.com/blog](https://www.appcues.com/blog)
- **Книга:** Samuel Hulick — «The Elements of User Onboarding» — [https://www.useronboard.com/training/](https://www.useronboard.com/training/)
- **Книга:** Wes Bush — «Product-Led Growth» — onboarding в context PLG
- **Lenny's Newsletter:** archive on activation, onboarding metrics — [https://www.lennysnewsletter.com/](https://www.lennysnewsletter.com/)

---

## 20. Cross-references

- [`02_user_flows.md`](02_user_flows.md) — onboarding как specialized flow
- [`03_wireframing_prototyping.md`](03_wireframing_prototyping.md) — prototype onboarding for usability test
- [`04_interaction_patterns.md`](04_interaction_patterns.md) — tooltips, coachmarks, modals
- [`05_forms_inputs.md`](05_forms_inputs.md) — signup form best practices
- [`06_empty_error_loading_states.md`](06_empty_error_loading_states.md) — empty states as onboarding
- [`../02_ux_research/03_personas_jtbd.md`](../02_ux_research/03_personas_jtbd.md) — JTBD для segmentation
- [`../02_ux_research/05_usability_testing.md`](../02_ux_research/05_usability_testing.md) — testing onboarding flows
- [`../07_tools_stack/04_research_tools.md`](../07_tools_stack/04_research_tools.md) — tools for analytics, surveys
- [`../09_workflow/04_stakeholder_communication.md`](../09_workflow/04_stakeholder_communication.md) — onboarding metrics для PM/leadership

---

## Changelog

- **2026-04-20** — создан как часть roadmap. Структура: 7 этапов onboarding, activation metrics + aha-moment, signup flow (frictionless vs qualified), FRE patterns, progressive onboarding, empty states as onboarding, tooltips/coachmarks/tours, segmentation, analytics + funnels, mobile vs web, paywall UX, personalization + smart defaults, real-world references, антипаттерны, workshop format, инструменты.
