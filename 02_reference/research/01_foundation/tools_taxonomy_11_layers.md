# Tools Taxonomy — 11 слоёв инструментов UX/UI (концептуальная карта)

> Дата: 2026-05-03. Универсальная таксономия от L-1 (Foundation) до L10 (AI Acceleration). **Концепты, не инструменты.** Конкретные продукты и цены — в [`ux_ui_tools_landscape_2026.md`](ux_ui_tools_landscape_2026.md).

## TL;DR

1. UX/UI-стек 2026 — это **11 слоёв**, организованных от фундамента (правила, без которых stack производит slop) до AI-ускорения (cross-cutting через все остальные).
2. Каждый слой решает **отдельный класс задач**, требует **отдельных навыков** и осваивается на **разных уровнях seniority**. Junior владеет L-1, L0, L1, L2; Middle добавляет L3, L4, L7; Senior — L5, L6, L8, L9; Lead — L10 как force-multiplier.
3. Слои **композируются**, не заменяют друг друга. Figma (L2) без HIG/Material/WCAG (L-1) = beautiful slop. AI (L10) без grounding на DS infra (L5) = generic UI.
4. **L-1 Foundation Rules** — самый важный слой. Без HIG, Material, NN/g heuristics, WCAG, Baymard — любой инструмент производит средний-по-индустрии результат, а не решает реальные user problems.
5. Концепты слоёв **timeless**. Конкретные tools меняются (Sketch → Figma, Specify → Tokens Studio, Galileo → Stitch). Слои сохраняются.

---

## 1. Карта 11 слоёв

```
L10  AI Acceleration       cross-cutting (через все слои)               ← Lead/Senior
─────────────────────────────────────────────────────────────────────
L9   Accessibility         a11y testing + compliance + audits          ← Senior+
L8   Analytics + Exp       product analytics, session replay, A/B      ← Senior+
L7   UX Research           interviews, usability testing, surveys      ← Middle+
L6   Handoff + Dev Collab  designer ↔ developer pipeline               ← Senior+
L5   DS Infrastructure     tokens, Storybook, governance, versioning   ← Senior+
L4   Motion                animations, micro-interactions, transitions ← Middle+
L3   Prototyping           interactive prototypes, conditional logic   ← Middle+
L2   Design Canvas         primary visual design surface (Figma)       ← все
L1   Whiteboard            ideation, brainstorm, IA mapping            ← все
L0   Reference / Inspo     pattern libraries, screenshot collections   ← все
─────────────────────────────────────────────────────────────────────
L-1  Foundation Rules      HIG, Material, NN/g, Baymard, WCAG, ARIA    ← все, всегда
```

**Логика порядка:**
- L-1 — **под** всем (правила, на которые опираешься во всех слоях)
- L0–L2 — **базовый stack** для junior (можно работать без L3+)
- L3–L4 — **specialized output** (motion, advanced prototyping)
- L5–L6 — **infrastructure** (для команды, не для одного дизайнера)
- L7–L9 — **valdiation** (как user реально использует, как accessible)
- L10 — **cross-cutting**, ускоряет каждый из L0–L9

---

## 2. Layer L-1 — Foundation Rules

### 2.1 Что это

Не инструменты, а **правила**, на которых держится весь stack. Senior+ designers ссылаются на них в crit'ах, RFC, portfolio interviews, при защите решений перед PM.

### 2.2 Категории правил

| Категория | Что покрывает |
|-----------|---------------|
| **Platform guidelines** | iOS / iPadOS / macOS (Apple HIG), Android / Wear OS / Auto (Material 3), Windows (Fluent 2), TV / Watch / VisionOS |
| **Heuristics** | NN/g 10 Usability Heuristics, Tognazzini's First Principles, Shneiderman's 8 Golden Rules |
| **Behavior research** | Baymard (200K+ часов research, 788 guidelines), NN/g research, Cooper Personas |
| **Accessibility standards** | WCAG 2.1 / 2.2 / 3.0 (W3C), ARIA APG, Section 508, EN 301 549 |
| **Visual baselines** | Refactoring UI, Material Design Foundations, Apple Typography |
| **Inclusive design** | Microsoft Inclusive Design Toolkit, Inclusive Components (Heydon Pickering) |

### 2.3 Когда осваивается

**Все, всегда.** Junior начинает с NN/g 10 heuristics + WCAG 2.1 AA basics. Middle добавляет Apple HIG / Material 3 / Baymard. Senior читает WCAG SC напрямую и спорит про APCA vs WCAG 2.x contrast formula.

### 2.4 Принципы

1. **Foundation > tools.** Знание HIG спасает от плохого Figma-файла. Незнание — никакой Figma не спасёт.
2. **Cite source при защите решений.** «По NN/g heuristic 7 Recognition over Recall» weight'ит больше, чем «мне кажется так лучше».
3. **WCAG — это спецификация, не guideline.** Читается как RFC. Каждый SC — testable assertion.
4. **Baymard для e-commerce / travel — обязательное чтение.** 200K+ часов research дают базу, которую самим не накопить.

---

## 3. Layer L0 — Reference / Inspiration

### 3.1 Что это

Pattern libraries, screenshot collections, awwwards-каталоги. Источник готовых решений для **starting point**, не для копирования.

### 3.2 Категории

| Категория | Назначение |
|-----------|-----------|
| **App pattern libraries** | Mobile + web реальные продукты (Mobbin, Refero, Nicelydone) |
| **Flow recordings** | Видео реальных user flows (Page Flows, Userflow.com) |
| **Award sites** | Top-tier visual design (Awwwards, Land-book, Lapa Ninja) |
| **Component galleries** | UI components в isolation (UI Garage, Designspiration) |
| **SaaS-specific** | SaaS pricing, dashboards, onboarding (SaaSFrame, Page Flows) |

### 3.3 Когда осваивается

**Все, всегда.** Junior использует для inspiration; Senior — для validation («такой паттерн уже устарел; в 2026 индустрия движется к X»).

### 3.4 Принципы

1. **Reference ≠ копирование.** Твой контекст ≠ контекст референса.
2. **Look at flows, not screens.** Один screen в isolation не учит ничему. Series screens (flow) учит.
3. **Patterns > visuals.** Инспирируйся структурой, не цветами. Цвета — твоей brand.
4. **Recent matters.** Mobbin app filter «last 30 days» > «всё время» (стандарты сдвигаются).

---

## 4. Layer L1 — Whiteboard

### 4.1 Что это

Surface для **early thinking, ideation, brainstorm, IA mapping, journey mapping**. До высокой fidelity. Команды + sticky notes + arrows.

### 4.2 Категории

| Категория | Сценарий |
|-----------|----------|
| **Synchronous workshops** | Discovery sprint, design sprint, kick-off |
| **Async ideation** | Distributed team brainstorm, feedback loop |
| **IA / sitemaps** | Information architecture, site structure |
| **Journey mapping** | User journey, service blueprint |
| **Diagramming** | Flowcharts, system diagrams, swimlanes |

### 4.3 Когда осваивается

**Все, всегда.** Whiteboard — первый шаг любого нового feature/product. Junior учится participating; Senior facilitates.

### 4.4 Принципы

1. **Low fidelity, fast iteration.** Sticky notes + arrows > Figma frames на этом этапе.
2. **Time-boxed.** Workshop без time-box → endless ideation, нет вывода.
3. **Capture decisions, not всё.** В Notion/Confluence идут решения, не все sticky notes.
4. **Async > sync для distributed.** Workshop в Zoom — exhausting; async board с deadline — лучше.

---

## 5. Layer L2 — Design Canvas

### 5.1 Что это

Primary visual design surface. Где живут screens, components, design system, prototypes. **Figma de-facto стандарт 2026** (>90% market share среди новых проектов).

### 5.2 Категории

| Категория | Назначение |
|-----------|-----------|
| **Vector design tools** | Figma, Sketch (legacy), Penpot (OSS) |
| **High-fidelity mockups** | Screen design, marketing visuals |
| **Component libraries** | Atomic / molecular / organism components |
| **Variants + props** | Variant matrix, configurable instances |
| **Auto-layout** | Responsive design в Figma |

### 5.3 Когда осваивается

**Все, всегда.** Junior — basic shapes, frames, components. Middle — variants, auto-layout, properties. Senior — interactive components, component API design, library architecture.

### 5.4 Принципы

1. **Components > duplicate frames.** Каждое повторение → component.
2. **Auto-layout по умолчанию.** Static frames — для прототипов, не production design.
3. **Variables > styles.** Variables (с modes) > Color/Text styles для современного workflow.
4. **Naming convention.** `Button/Primary/Default` > `Button copy 47`.

---

## 6. Layer L3 — Prototyping

### 6.1 Что это

Интерактивные прототипы с conditional logic, transitions, state changes. Над L2 (canvas) — добавляет behavior.

### 6.2 Категории

| Категория | Сценарий |
|-----------|----------|
| **Click-through prototypes** | User testing, stakeholder demos |
| **Interactive prototypes с logic** | Conditional flows, variables, state |
| **Native motion prototypes** | iOS / Android-feel prototypes |
| **Code-based prototypes** | React-based (Framer), pixel-perfect production-feel |
| **AI-generated prototypes** | Claude Design, v0, Bolt — generative |

### 6.3 Когда осваивается

**Middle+.** Junior делает basic click-through в Figma. Middle — conditional logic, variables. Senior — ProtoPie / Origami Studio для native-feel, Framer для production-ready.

### 6.4 Принципы

1. **Fidelity matches purpose.** User testing — low-fi достаточно. Stakeholder demo — high-fi.
2. **Не overload prototype.** 5 happy path screens > 50 edge cases.
3. **Test on real device.** Mobile prototype в браузере ≠ mobile prototype на телефоне.
4. **Document interactions.** Prototype без spec — миф.

---

## 7. Layer L4 — Motion

### 7.1 Что это

Animations, micro-interactions, transitions. Над L3 (interactive prototypes) — добавляет **time as design dimension**.

### 7.2 Категории

| Категория | Назначение |
|-----------|-----------|
| **UI motion (in-app)** | Page transitions, modal open/close, button feedback |
| **Micro-interactions** | Hover states, loading spinners, success checks |
| **Marketing motion** | Hero animations, scroll-driven storytelling |
| **Data viz motion** | Chart transitions, progressive reveal |
| **Branded motion** | Custom motion language для DS |

### 7.3 Когда осваивается

**Middle+.** Junior — Figma Smart Animate basics. Middle — Lottie + After Effects. Senior — Rive (interactive runtime), GSAP, Framer Motion в коде. Lead — motion language для DS.

### 7.4 Принципы

1. **Motion has function, не decoration.** Каждая анимация отвечает на вопрос: куда idёт фокус, что произошло, что дальше.
2. **Duration < 400ms для UI motion.** Иначе — feels slow.
3. **Easing matters.** Linear = robotic. Spring / cubic-bezier — natural.
4. **Reduce motion accessible.** `prefers-reduced-motion` — обязательно.

---

## 8. Layer L5 — Design System Infrastructure

### 8.1 Что это

Tokens, Storybook, component governance, versioning, multi-platform sync. **Infrastructure для команды**, не для одного дизайнера.

### 8.2 Категории

| Категория | Назначение |
|-----------|-----------|
| **Token authoring** | Tokens Studio, Figma Variables, JSON tokens |
| **Token transformation** | Style Dictionary (CSS/iOS/Android), Theo (legacy) |
| **Component docs** | Storybook (de-facto), Histoire, Ladle |
| **Visual regression** | Chromatic, Percy, Loki |
| **DS portals** | zeroheight, Supernova, Backlight (RIP 2025), Knapsack |
| **Token specs** | W3C DTCG format, Tokens Studio JSON |
| **Versioning** | SemVer для DS releases, changesets |

### 8.3 Когда осваивается

**Senior+.** Junior использует existing DS. Middle contributes new components. Senior проектирует token architecture, Code Connect mapping, governance process. Lead designs DS-as-product.

### 8.4 Принципы

1. **Tokens — это API contract** между designers и developers. См. [`design_engineer_mental_model.md`](design_engineer_mental_model.md).
2. **3-tier token architecture.** Primitive (`color-blue-500`) → Semantic (`color-action-primary`) → Component (`button-bg-primary`).
3. **Storybook = single source of truth.** Если компонент не в Storybook — он не существует.
4. **SemVer для DS.** Major = breaking; minor = additive; patch = bugfix.
5. **DS — это product.** Roadmap, contributors, releases, deprecation policy.

---

## 9. Layer L6 — Handoff & Dev Collaboration

### 9.1 Что это

Pipeline designer ↔ developer. **Не Figma-screen-→-CSS**, а structured context exchange.

### 9.2 Категории

| Категория | Сценарий |
|-----------|----------|
| **Design specs** | Dev Mode (Figma), Zeplin (legacy) |
| **Component-aware handoff** | Code Connect — map Figma component → React/Vue/SwiftUI |
| **Design-to-code generators** | Builder.io, Anima, Locofy, Fronty |
| **MCP for design** | Figma Dev Mode MCP Server (GA Q1 2026) |
| **Async review** | Figma comments, Slack integration, Loom walkthroughs |

### 9.3 Когда осваивается

**Senior+.** Junior получает spec, implements. Middle uses Code Connect mapping. Senior проектирует handoff process для team. Lead defines designer ↔ engineer contract (tokens, component API, MCP integration).

### 9.4 Принципы

1. **Context > pixels.** Tokens + components + relationships > screenshot.
2. **MCP > screenshots.** AI-IDE с MCP context генерит lower-drift код, чем со screenshots.
3. **Designer present at handoff review.** Implementation теряет nuance без designer'a.
4. **Iterative handoff, не waterfall.** «Designed → handed-off → done» миф; реально — несколько iterations.

---

## 10. Layer L7 — UX Research

### 10.1 Что это

Methods + tools для **understanding users** до/во время/после дизайна.

### 10.2 Категории

| Категория | Метод |
|-----------|-------|
| **Generative research** | User interviews, contextual inquiry, diary studies |
| **Evaluative research** | Usability testing (moderated/unmoderated) |
| **Quantitative** | Surveys, card sorting, tree testing |
| **Continuous discovery** | Customer interviews on cadence |
| **Research repositories** | Dovetail, EnjoyHQ, Notably |

### 10.3 Когда осваивается

**Middle+.** Junior participates in research. Middle conducts usability tests, interviews. Senior проектирует research strategy, picks methods для context. Lead embeds research culture в team.

### 10.4 Принципы

1. **Research before design, не after.** Validation — слишком поздно для structural changes.
2. **5 users достаточно** для usability testing (Nielsen's research, 1993). Не 50.
3. **Triangulate methods.** Interviews + analytics + usability testing > один метод.
4. **Research — это process, не event.** Continuous discovery > sporadic studies.

---

## 11. Layer L8 — Analytics & Experimentation

### 11.1 Что это

Quantitative observation real users + A/B testing variants.

### 11.2 Категории

| Категория | Tool type |
|-----------|-----------|
| **Product analytics** | Event tracking, funnels, retention (Amplitude, Mixpanel, PostHog) |
| **Session replay** | Watch real user sessions (Hotjar, Microsoft Clarity, FullStory) |
| **Heatmaps** | Click / scroll / move heatmaps |
| **A/B testing** | Variant testing (Optimizely, Statsig, GrowthBook OSS) |
| **Feature flags** | Gradual rollout, kill switches (LaunchDarkly, Unleash) |

### 11.3 Когда осваивается

**Senior+.** Junior reads dashboards. Middle defines events, builds funnels. Senior проектирует measurement strategy, runs A/B tests. Lead integrates analytics в product strategy.

### 11.4 Принципы

1. **Analytics ≠ research.** Quant tells «что», qual tells «почему». Both нужны.
2. **Define events с deliberation.** Каждый event — это maintenance debt.
3. **A/B testing requires statistical literacy.** Stop early, peeking, multiple comparisons — типичные ошибки.
4. **Session replay — for qualitative insight.** Не для surveillance.

---

## 12. Layer L9 — Accessibility

### 12.1 Что это

Tools и process для **WCAG / EAA / ADA compliance**, inclusive design, screen reader support.

### 12.2 Категории

| Категория | Tool type |
|-----------|-----------|
| **Design-time a11y** | Stark (Figma plugin), Able (Figma), A11y Annotation Kit |
| **Browser-based testing** | axe DevTools, WAVE, Lighthouse, Polypane |
| **CI/CD a11y** | Pa11y, axe-core npm, Lighthouse CI |
| **Manual testing** | Screen readers (VoiceOver, TalkBack, NVDA, JAWS), keyboard testing |
| **Audits + remediation** | Deque, Level Access, Tenon |

### 12.3 Когда осваивается

**Senior+ обязательно.** Middle ловит obvious contrast issues. Senior проектирует accessible patterns from scratch, runs manual screen reader testing. Lead embeds a11y в DS, training, hiring criteria.

### 12.4 Принципы

1. **Shift-left.** A11y check в design (Stark), не post-release.
2. **Automated + manual.** Axe ловит ~30%; остальное — manual screen reader + keyboard.
3. **Real users with disabilities** — best validation. Hire / partner с accessible communities.
4. **Compliance ≠ accessibility.** WCAG pass не значит usable. Нужны real-user testing.

---

## 13. Layer L10 — AI Acceleration

### 13.1 Что это

**Cross-cutting слой.** AI-инструменты, ускоряющие каждый из L0–L9. Не отдельный stage, а **multiplier** для существующих.

### 13.2 Где AI применяется

| Слой | AI use case |
|------|-------------|
| **L0 Reference** | AI search «find similar patterns» (Refero MCP, Mobbin AI) |
| **L1 Whiteboard** | AI brainstorm, IA generation (FigJam AI, Miro AI) |
| **L2 Canvas** | AI generation в Figma (Make Kits, Stitch, Claude Design) |
| **L3 Prototyping** | Generative prototypes (v0, Lovable, Bolt) |
| **L4 Motion** | AI-assisted animation (Rive AI, Kittl AI) |
| **L5 DS Infra** | Auto-token extraction (Tokens Studio AI, Specify AI) |
| **L6 Handoff** | MCP-aware code generation (Claude Code, Cursor) |
| **L7 Research** | Synthesize interviews (Dovetail AI, Notably) |
| **L8 Analytics** | Anomaly detection, AI-generated cohorts (Amplitude AI, Mixpanel AI) |
| **L9 Accessibility** | Auto alt-text, contrast suggestions (Stark AI, Adept) |

### 13.3 Когда осваивается

**Senior+ для эффективного использования.** Junior использует AI для simple generation. Middle integrates AI в daily workflow. Senior проектирует AI-pipeline (см. [`ai_design_4_layer_model.md`](ai_design_4_layer_model.md)). Lead — designs AI-assisted DS, governance, prompts library.

### 13.4 Принципы

1. **AI — multiplier, не replacement.** Без foundation L-1 + DS L5 — AI генерит slop.
2. **Grounding > prompt engineering.** Хорошо настроенный MCP / Code Connect > 100 prompt iterations.
3. **AI закрывает 70–75% работы.** Последние 25% — taste, edge cases, a11y nuance — руками.
4. **Skill investment > tool selection.** Кастомный prompt + DS-aware skill > 10 generic-генераторов.

---

## 14. Композиция слоёв (как они работают вместе)

### 14.1 Базовый workflow (без AI)

```
L-1 (HIG, NN/g, WCAG, Baymard)
       │ guides decisions
       ▼
L0 (Mobbin reference) → L1 (FigJam IA) → L2 (Figma design)
                                              │
                              ┌───────────────┼───────────────┐
                              ▼               ▼               ▼
                         L3 (proto)      L4 (motion)    L5 (DS infra)
                              │               │               │
                              └───────┬───────┴───────────────┘
                                      ▼
                             L6 (Dev handoff)
                                      │
                              ┌───────┼───────┐
                              ▼       ▼       ▼
                         L7 (UX     L8 (PM    L9 (a11y
                          research)  analytics) audit)
```

### 14.2 AI-augmented workflow (L10 cross-cutting)

```
L10 AI Acceleration
       │ multiplies каждый layer 1.5–3x
       ▼
[L0 → L1 → L2 → L3 → L4 → L5 → L6 → L7 → L8 → L9]
       │
       └ если L-1 weak — AI генерит slop
       └ если L5 weak — AI без grounding → generic UI
       └ если L9 weak — AI скрывает a11y issues
```

### 14.3 Минимальный продуктивный stack

**Junior:** L-1 + L0 + L1 + L2 + L3 (basic). 5 слоёв.
**Middle:** + L4, L7, L9 basics. 8 слоёв.
**Senior:** + L5, L6, L8, L9 deep. 11 слоёв (все).
**Lead:** все + L10 как force-multiplier для team.

---

## 15. Слои × Seniority матрица

| Слой | Junior | Middle | Senior | Lead |
|------|--------|--------|--------|------|
| **L-1 Foundation** | ~ basic | ✓ | ✓ | ✓ |
| **L0 Reference** | ✓ | ✓ | ✓ | ✓ |
| **L1 Whiteboard** | ✓ | ✓ | ✓ facilitate | ✓ design workshops |
| **L2 Canvas** | ✓ basic | ✓ variants/auto-layout | ✓ component API | ✓ library architecture |
| **L3 Prototyping** | ~ click-through | ✓ conditional logic | ✓ ProtoPie/Origami | ✓ pattern library |
| **L4 Motion** | — | ~ Smart Animate | ✓ Rive/GSAP | ✓ motion language |
| **L5 DS Infra** | — | ~ contributes | ✓ token architecture | ✓ DS-as-product |
| **L6 Handoff** | ~ receives spec | ✓ Code Connect | ✓ MCP setup | ✓ designer/engineer contract |
| **L7 UX Research** | ~ participates | ✓ usability tests | ✓ research strategy | ✓ research culture |
| **L8 Analytics** | — | ~ reads dashboards | ✓ A/B testing | ✓ measurement strategy |
| **L9 Accessibility** | ~ contrast basics | ✓ Stark + axe | ✓ manual screen reader | ✓ DS a11y embedded |
| **L10 AI** | ~ basic generation | ✓ daily workflow | ✓ pipeline design | ✓ org AI strategy |

Легенда: `✓` обязательно, `~` желательно, `—` не ожидается.

---

## 16. Red flags общей таксономии

- **Skip L-1.** Без foundation любой stack производит mediocre output.
- **Tool sprawl.** 20+ инструментов в стеке = constant context switching, нет integration.
- **AI без grounding (L10 без L5).** Generative-only workflow → generic UI.
- **L9 last.** A11y «после» — переделка, lawsuits, technical debt.
- **L5 для junior team.** DS infrastructure требует team maturity. У 2-человеческого стартапа — скорее всего не нужно ещё.
- **L7 + L8 разделены.** UX research и product analytics часто живут в разных tools / teams → нет triangulation.
- **L6 как «Figma → CSS».** Современный handoff — это **structured context** (MCP), не screenshot exchange.

---

## 17. Эволюция слоёв (что было / что будет)

### 17.1 Что было до 2024

- **L-1**: было только NN/g + Material/HIG. WCAG считался «опциональным».
- **L0**: только Dribbble + Behance.
- **L2**: Sketch (mac-only) был стандартом.
- **L5**: token concept ещё не был mainstream. Sass variables.
- **L6**: Zeplin для handoff. Без MCP.
- **L9**: a11y был «фича», не requirement.
- **L10**: не существовал.

### 17.2 Что меняется в 2026

- **L-1**: WCAG 3.0 в драфте. EAA enforcement enables compliance focus.
- **L0**: AI-native references (Refero MCP).
- **L2**: Figma продолжает доминировать; Penpot OSS challenger.
- **L5**: DTCG format становится стандартом. Auto-token extraction.
- **L6**: MCP для design — главный сдвиг.
- **L7**: AI synthesis interviews (Dovetail AI).
- **L9**: APCA contrast вместо WCAG 2.x.
- **L10**: Claude Design / Figma Make / v0 — production-grade.

### 17.3 Что ожидается к 2028

- **L5**: tokens включают motion / sound / haptics (multi-modal DS).
- **L6**: MCP стандарт, screenshots устарели.
- **L9**: WCAG 3.0 GA, scoring system заменит binary pass/fail.
- **L10**: AI-first design tools (вместо AI-augmented).

---

## Further reading

- [About Face: The Essentials of Interaction Design](https://www.cooper.com/about-face) — Alan Cooper, классика на L-1
- [Design Systems Handbook](https://www.designbetter.co/design-systems-handbook) — InVision, основы L5
- [Atomic Design](https://atomicdesign.bradfrost.com/) — Brad Frost, концептуальная база L2 + L5
- [Smashing Magazine — Design Systems](https://www.smashingmagazine.com/category/design-systems/) — current best practices L5 + L6
- [Nielsen Norman Group — All Articles](https://www.nngroup.com/articles/) — L-1 foundation + L7 research
- [Inclusive Components](https://inclusive-components.design/) — Heydon Pickering, L9 a11y patterns
- [W3C Design Tokens Community Group](https://www.w3.org/community/design-tokens/) — L5 + L6 specs

## Cross-references
- [`ai_design_4_layer_model.md`](ai_design_4_layer_model.md) — AI-фокус (Ideation/Grounding/Handoff/QA), пересекается с L10
- [`design_engineer_mental_model.md`](design_engineer_mental_model.md) — DE как роль, охватывающая L2/L5/L6/L10
- [`ux_ui_tools_landscape_2026.md`](ux_ui_tools_landscape_2026.md) — конкретные tools и цены к этой таксономии
- [`UI_UX_AI_TOOLS_2026_RESEARCH.md`](UI_UX_AI_TOOLS_2026_RESEARCH.md) — master research, AI focus
- [`../05_design_systems/atomic_design.md`](../05_design_systems/atomic_design.md) — L2 + L5 deep-dive
- [`../05_design_systems/design_tokens.md`](../05_design_systems/design_tokens.md) — L5 token architecture
- [`../11_practice_workflow/production_workflow_deep_dive_2026.md`](../11_practice_workflow/production_workflow_deep_dive_2026.md) — как слои связываются на practice

## Changelog
- 2026-05-03 — создан
