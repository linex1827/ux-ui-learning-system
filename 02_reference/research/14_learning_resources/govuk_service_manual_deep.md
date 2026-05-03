# 06 — GOV.UK Service Manual Deep Dive

## TL;DR

GOV.UK Service Manual ([gov.uk/service-manual](https://www.gov.uk/service-manual)) — один из лучших публичных knowledge base'ов по service design в мире. Создан Government Digital Service (GDS, основан 2011), поддерживается с 2014. **14 service standard points** — обязательны для всех UK gov digital services перед запуском (assessment), но универсально применимы к любому private product. Ценность для backend-dev'а: чёткая методология «как строить сервис от user need до launch» с практичной accessibility-first философией. В private products бери: точки 1 (user needs research), 2 (whole problem), 4 (simplicity), 5 (accessibility), 8 (iterate frequently). Бесплатно, open source (MIT-стиль), Crown Copyright. Bookmark + читать по разделу в неделю.

---

## 1. Что такое GOV.UK Service Manual

**История.** В 2011 британское правительство создало GDS как реакцию на провалы дорогих гос-IT проектов (NHS National Programme for IT, £12.7B потери). Цель — переделать государственные digital services с user-needs-first подходом. Первый принцип: «start with user needs, not government needs». В 2014 — публичный launch Service Manual + Service Standard.

**Что внутри:**
- **Service Manual** — practitioner guide: как строить, тестировать, запускать сервис
- **Service Standard** — 14 mandatory points для passing assessment перед public launch
- **Design System** ([design-system.service.gov.uk](https://design-system.service.gov.uk)) — components + patterns + styles (отдельно от manual, но связано)
- **Government Design Principles** — высокоуровневые 10 принципов («Start with user needs», «Do less», «Design with data» и т.д.)

**Backend-параллель:** Service Manual ≈ AWS Well-Architected Framework для гос-сервисов. Не «как нарисовать кнопку» — а «как построить сервис от 0 до production».

**Open knowledge.** Контент под Open Government Licence v3.0 — можно цитировать, копировать, адаптировать в commercial products с attribution. Источники кода — GitHub `alphagov/*`.

---

## 2. Структура Service Manual

8 топ-level секций ([gov.uk/service-manual](https://www.gov.uk/service-manual)):

| Секция | URL | Что внутри |
|--------|-----|------------|
| **Service Standard & Assessments** | `/service-manual/service-standard` | 14 points + assessment process |
| **Agile Delivery** | `/service-manual/agile-delivery` | Agile принципы, governance, tools, ceremonies |
| **Design** | `/service-manual/design` | Design patterns, прототипирование, design training |
| **User Research** | `/service-manual/user-research` | Planning, methods, recruiting, analysis, ethics |
| **Helping Users (Accessibility)** | `/service-manual/helping-people-to-use-your-service` | A11y standards, assisted digital, WCAG compliance |
| **Technology** | `/service-manual/technology` | Stack selection, security, integration, hosting |
| **The Team** | `/service-manual/the-team` | Roles, structure, recruitment, multi-disciplinary teams |
| **Measuring Success** | `/service-manual/measuring-success` | KPIs, performance reporting, analytics |

**Объём:** ~250+ страниц (article-equivalent), глубина варьируется от high-level overview до step-by-step howto. Для middle-level чтения — **6-8 часов** на ключевые разделы.

---

## 3. 14 Service Standard Points (полный разбор)

Каждый sevice проходит **3 assessments** перед запуском: alpha (после discovery), beta (после private beta), live (перед public launch). Без passing assessment сервис не идёт live на gov.uk.

| # | Point | Что значит на практике | Backend-параллель |
|---|-------|-----------------------|-------------------|
| 1 | **Understand users and their needs** | Минимум 6 weeks discovery с реальными пользователями (not stakeholders) | Requirements gathering, но empirical, не declarative |
| 2 | **Solve a whole problem for users** | End-to-end journey, не один экран. Включи offline и cross-channel | Full system design, не endpoint-level |
| 3 | **Provide a joined up experience across all channels** | Phone + post + digital + face-to-face — consistency | Omnichannel architecture |
| 4 | **Make the service simple to use** | Simpler than alternative (paper form, phone). Plain English. | API ergonomics, sensible defaults |
| 5 | **Make sure everyone can use the service** | WCAG 2.2 AA минимум, assisted digital для не-internet users | Accessibility = constraint, not feature |
| 6 | **Have a multidisciplinary team** | Designer + researcher + developer + content + delivery + product. Все full-time. | Cross-functional team, not project committee |
| 7 | **Use agile ways of working** | Iterative, не waterfall. Discovery → Alpha → Beta → Live. | Continuous delivery, не big-bang release |
| 8 | **Iterate and improve frequently** | Releases минимум weekly. Performance data → improvements. | CI/CD, observability-driven dev |
| 9 | **Create a secure service which protects users' privacy** | Data minimisation, GDPR compliance, security review | Security as design constraint |
| 10 | **Define what success looks like and publish performance data** | Public dashboard ([gov.uk/performance](https://www.gov.uk/performance)) с KPIs | SLOs publicly visible |
| 11 | **Choose the right tools and technology** | No vendor lock-in. Justify proprietary над open. | Buy vs build decision rigour |
| 12 | **Make new source code open** | Default — open source on GitHub `alphagov/*` | OSS by default |
| 13 | **Use and contribute to open standards, common components and patterns** | Use GOV.UK Design System, contribute back patterns | DRY на уровне government |
| 14 | **Operate a reliable service** | 24/7 SRE, incident response, runbooks | Production reliability engineering |

**URL pattern:** `/service-manual/service-standard/point-N-{slug}` — каждый point имеет dedicated guide.

**Important:** points применяются к **transactional services** (apply for X, register Y, pay Z). Static info pages, internal tools — exempt от full assessment, но guidance применима.

---

## 4. Design Patterns в Service Manual

В разделе Design (`/service-manual/design/design-patterns`) — practical patterns. Не просто «как выглядит», а «когда использовать + accessibility considerations + content guidelines». Топ-используемые:

### Forms patterns
- **Ask users for personal information** — name, address, DOB, phone — каждый с accessibility-tested input
- **One thing per page** — фундаментальный gov.uk-паттерн: каждый question на отдельной странице. Reduces cognitive load + позволяет tracking drop-off per step.
- **Question protocols** — формат definition: что спросить, как, почему, optional/required reasoning
- **Confirmation pages** — после submit + reference number + next steps

### Account & login
- **Sign in / Sign out** flows
- **Email and password** — patterns for accounts
- **Verify identity** — government identity standards

### Navigation
- **Breadcrumbs** — hierarchical context
- **Step-by-step navigation** — for complex services
- **Phase banners** — alpha/beta/live indicators (transparency о готовности сервиса)

**Где взять:** [design-system.service.gov.uk/patterns](https://design-system.service.gov.uk/patterns) — отдельный сайт от Service Manual, но интегрирован.

---

## 5. Content guidelines — почему важно

**Content design** в gov.uk — отдельная discipline. Не «как написать кнопку», а «как формулировать всё public-facing вообще». Принципы:

1. **Plain English** — Reading age 9 (Hemingway grade 4-5). Не legalese, не jargon.
2. **Active voice** — "We will send you" not "You will be sent"
3. **Front-loaded sentences** — main info first, details after
4. **Specifics over abstractions** — "21 days" not "soon"
5. **Frontloaded calls-to-action** — verbs first ("Apply for…" not "Click here to apply")

Полный style guide: [gov.uk/guidance/style-guide](https://www.gov.uk/guidance/style-guide) — A-Z от accessibility до youth justice. **6000+ слов** content rules.

**Backend-параллель:** API documentation conventions, но extreme. Read это перед microcopy на любом public product.

---

## 6. Accessibility-first approach

GOV.UK достиг WCAG 2.2 AA compliance на всём `*.gov.uk` к 2020. Подход:

### Что обязательно
- WCAG 2.2 AA для всех public services (UK Public Sector Bodies Accessibility Regulations 2018)
- Assisted Digital — alternative non-digital channel для users без internet/skills
- Accessibility statement на каждом сервисе (template provided)

### Тестирование
- **Screen reader testing** обязательно: NVDA, JAWS, VoiceOver
- **Keyboard-only navigation** — no mouse traps
- **Cognitive load testing** — observed sessions с users у которых dyslexia, anxiety, learning disabilities
- **Real device testing** — old Android, slow connections

### Ресурсы
- [Accessibility section в Service Manual](https://www.gov.uk/service-manual/helping-people-to-use-your-service)
- [Understanding WCAG 2.2](https://www.gov.uk/service-manual/helping-people-to-use-your-service/understanding-wcag) — practical interpretation
- GDS Accessibility blog — regular case studies of fixes

**Что брать в private:** template accessibility statement + assisted digital concept (не для всех users digital). См. roadmap `../06_accessibility/`.

---

## 7. Что брать в private products

**Применимо для travel/housing/SaaS:**

1. **Discovery phase** (point 1+2) — 4-6 weeks user research перед building. Если skip'нул — переделаешь 80% UI после launch. Backend параллель: requirements engineering.

2. **One thing per page pattern** — для booking flows, onboarding, sign-up. Конверсия растёт vs multi-field forms на 10-15% (case studies на gov.uk blog).

3. **Phase banners** — "Beta — please give feedback" badge. В private products — для new features. Снижает negative reviews при rough edges, captures feedback.

4. **Plain English style** — apply ко всему UI text. Microcopy review до dev'а.

5. **Service Standard ⊂ private acceptance criteria** — adapt 14 points в internal launch checklist. Особенно points 5 (a11y), 8 (iterate), 14 (reliability).

6. **Public performance data** — public KPI dashboard повышает team accountability + customer trust. См. [gov.uk/performance](https://www.gov.uk/performance) как inspiration.

**Что НЕ брать дословно:**
- Crown branding (только UK gov)
- Specific identity/age verification flows (UK-specific GDS Verify, ныне GOV.UK One Login)
- Phase assessments process (private не нужен formal gate, но идея iterative discovery — да)

---

## 8. Comparison с другими service design подходами

| Approach | Origin | Strength | Weakness vs GOV.UK |
|----------|--------|----------|--------------------|
| **GOV.UK Service Manual** | UK GDS, 2014 | Public, free, accessibility-first, battle-tested на millions of users | Bureaucratic flavour, gov-focused |
| **Service Design Doing** (book, 2018) | Stickdorn et al. | Universal framework, multi-channel | Theoretical, no public knowledge base |
| **IDEO Design Thinking** | IDEO, 1991+ | Empathy-centred, well-known | Vague, less rigorous testing |
| **18F Methods** | US gov, 2014+ ([methods.18f.gov](https://methods.18f.gov)) | Similar to GOV.UK, US flavour | Smaller scope, less mature |
| **NSW Design Standards** | NSW Australia gov ([designsystem.nsw.gov.au](https://www.designsystem.nsw.gov.au)) | GOV.UK-inspired, modern | Smaller community |
| **Singapore GovTech** | Singapore, 2017+ | Tech-forward, AI integrated | Less open documentation |

**Conclusion:** GOV.UK — наиболее **comprehensive + free + battle-tested** public knowledge base. Для middle-level — best starting point.

---

## 9. Reading order — за неделю покрыть основу

**Day 1 (1.5h):** [Government Design Principles](https://www.gov.uk/guidance/government-design-principles) (10 principles) + Service Standard overview.

**Day 2 (2h):** Все 14 Service Standard points, по 5-10 минут на каждый. Bookmark самые применимые.

**Day 3 (1.5h):** User Research section — methods, recruiting, ethics.

**Day 4 (1.5h):** Design section — design patterns + prototyping guide.

**Day 5 (1h):** Content design — style guide + plain English.

**Day 6 (1.5h):** Accessibility section deep-dive.

**Day 7 (1h):** Browse Design System ([design-system.service.gov.uk](https://design-system.service.gov.uk)) — components + patterns.

**Total:** ~10 часов на high-quality intake. После этого можешь применять paterns к любому product без переоткрытия колеса.

---

## 10. Red flags при использовании

- **«Скопирую gov.uk Design System в коммерческий B2B»** — крутой ресурс, но aesthetics deliberately conservative (gov context). Для consumer продукта будет восприниматься как «boring». Заимствуй patterns + a11y, не visual style.
- **«Применю все 14 points к 2-week MVP»** — overkill. Bare minimum для MVP: points 1 (user needs), 4 (simple), 5 (basic a11y), 8 (iterate). Остальные — at scale.
- **«One thing per page для всех forms»** — для simple forms (login, search) — overhead. Pattern shines на 5+ field forms, complex eligibility checks, multi-step wizards.
- **«Service Manual = single source of truth»** — gov context имеет specifics (legal, accessibility regs). Always sanity-check vs твой industry context.
- **«Скопирую style guide дословно»** — Plain English правила универсальны, но lexicon (HMRC, NHS, council tax) — UK-specific. Адаптируй voice & tone к domain.

---

## 11. Further reading

- [GOV.UK Service Manual](https://www.gov.uk/service-manual) — основной ресурс
- [Service Standard 14 points](https://www.gov.uk/service-manual/service-standard) — обязательная база
- [GOV.UK Design System](https://design-system.service.gov.uk/) — components + patterns
- [Government Design Principles](https://www.gov.uk/guidance/government-design-principles) — 10 принципов GDS
- [GOV.UK Style Guide](https://www.gov.uk/guidance/style-guide) — plain English A-Z
- [GDS Blog](https://gds.blog.gov.uk/) — case studies, постоянно обновляется
- [Inside GOV.UK blog](https://insidegovuk.blog.gov.uk/) — design deep-dives
- [18F Methods](https://methods.18f.gov/) — US gov sibling resource
- [Service Design Doing](https://www.thisisservicedesigndoing.com/) — Stickdorn et al., 2018, ISBN 978-1491927182
- [Good Services](https://good.services/) — Lou Downe (ex-GDS), 2020, ISBN 978-9063695439

---

## Cross-references
- `../06_accessibility/` — WCAG 2.2 deep-dive, GOV.UK подход practical
- `../03_ux_design/` — IA, flows, patterns где применять gov.uk one-thing-per-page
- `../02_ux_research/` — discovery phase, user needs research methodology
- `./platform_guidelines_apple_material.md` — comparison: gov vs platform guidelines

## Changelog
- 2026-05-03 — создан
