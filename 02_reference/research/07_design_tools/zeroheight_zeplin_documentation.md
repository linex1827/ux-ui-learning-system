# Zeroheight vs Zeplin — design system documentation и handoff на 2026

## TL;DR

**Zeroheight** и **Zeplin** — две разные категории под одним «design tools» зонтиком. **Zeroheight** = DS documentation platform: компоненты, токены, guidelines, accessibility notes, синки с Figma + Storybook + GitHub. **Pricing 2026:** Free (1 editor, unlimited viewers), Starter $59/mo, Growth $399/mo, Enterprise custom. **Zeplin** = handoff structured delivery: каждый screen/flow versioned, commit messages, locked snapshot для разраба. **Pricing 2026:** $12/seat (or per-project flat). Когда какой: **Zeroheight** — когда есть DS, нужны living docs для всей компании; **Zeplin** — когда нужен жёсткий handoff контракт design→dev (особенно с multi-source design в Figma + Sketch + XD). К 2026 Figma Dev Mode + Code Connect отъедает у Zeplin рынок «handoff-only», но Zeroheight остаётся уникальной для DS-документации (Storybook + Figma в одном живом docs).

---

## 1. Категория: документация vs handoff

Эти tools часто путают, потому что оба «вокруг design+dev». Но они решают разные задачи.

### 1.1 Zeroheight = documentation

**Что:** living documentation для design system. Templates, MDX-style editor, embed Figma frames, embed Storybook stories, Markdown sync с GitHub repos.

**Кто использует:** designer пишет «когда использовать Button vs Link», dev читает «accessibility checklist для Modal», PM смотрит «список component variants для product spec», новый член команды onboard'ится через эту документацию.

**Аналогия:** GitBook / Notion / Confluence, но **специально для design system** с живыми синками к источникам правды (Figma, Storybook).

### 1.2 Zeplin = handoff delivery

**Что:** платформа для structured delivery дизайнов разработчикам. Designer публикует screens в Zeplin → screens становятся **версионированными snapshots** → разраб inspect'ит, копирует код, видит what changed.

**Кто использует:** designer pushes finalized screens, dev imploments по этим screens, QA verifies «matches design». Нет «live design» — есть **lock'ed snapshots** с commit messages.

**Аналогия:** Git для дизайна. Каждый «commit» — published version, dev работает по конкретному tag/SHA.

### 1.3 Не альтернативы друг другу

Можно использовать оба:
- **Zeplin** для daily handoff (designer → dev по экранам)
- **Zeroheight** для DS docs (компоненты + tokens + guidelines)

Но обычно команды выбирают одно из:
- Figma Dev Mode + Storybook + Notion (popular setup 2026)
- Figma Dev Mode + Storybook + **Zeroheight** (для serious DS)
- **Zeplin** + Storybook + Notion (когда design в multiple tools или нужен жёсткий handoff)

---

## 2. Zeroheight — deep dive

### 2.1 Что внутри

**Pages & sections:**
- WYSIWYG editor (no-code) с компонентами: Markdown, headings, callouts, tables
- Templates: Color, Typography, Spacing, Component, Pattern, Page, Foundation
- AI-assisted writing (draft, polish, ensure consistency)

**Live integrations:**
- **Figma** — embed frames, sync components/variables/styles. Update в Figma → propagates в Zeroheight автоматом
- **Storybook** — embed stories, code, controls. Sync через CI command, обновляется на каждый Storybook deploy
- **GitHub** — sync Markdown из README files, code blocks live
- **Other integrations:** Abstract, Adobe XD, Sketch, Lottie, CodeSandbox

**AI-features (2026 additions):**
- **Build with AI** — генерит full page из prompt'а («document Button component с variants и accessibility»)
- **AI actions inline** — polish writing, ensure consistency tone across contributors
- **Connect к Claude / VS Code / Cursor** через MCP-like integrations (планируется expand в 2026)

**Analytics:**
- In-app analytics (page views, search queries, top components)
- Google Analytics + Hotjar integration для глубже

**Governance:**
- In-line commenting (review process для pages)
- **Reviewer seats** для extended review (даже без edit access)
- **Releases** — published versions of styleguide
- SSO, password protection, trusted IP ranges

### 2.2 Pricing 2026

| План | Цена | Editors | Особенности |
|------|------|---------|-------------|
| **Free** | $0 | 1 | Unlimited viewers, unlimited styleguides, basic features |
| **Starter** | $59/mo (annual: $588/yr) | 1+ | Custom domain, advanced templates |
| **Growth (Team)** | $399/mo | More users | Analytics, Releases, advanced governance |
| **Enterprise** | Custom | Unlimited | SSO, audit logs, dedicated support |

Pricing model: per-editor seats. Viewers всегда unlimited.

<!-- CONFIDENCE: HIGH — pricing проверен на 2026-04, актуальный план в zeroheight.com/pricing -->

### 2.3 Sample workflow

**Setup для DS-команды:**

```
Day 1:
- Signup на zeroheight (Free → upgrade когда нужно)
- Connect Figma file (DS library)
- Connect Storybook deployment URL
- Создать структуру: Foundations (colors, typography, spacing) + Components + Patterns + Guidelines

Day 2:
- На каждый component:
  - Embed Figma frame (visual + interactive)
  - Embed Storybook story (real component)
  - Написать "когда использовать" / "когда не использовать"
  - Add accessibility notes
  - Add code snippets (sync с GitHub README или manual)

Day 3:
- Setup CI: Storybook publish → trigger Zeroheight sync
- Invite team как viewers
- Custom domain (Starter+): docs.yourorg.com
```

**Daily workflow:**
- Designer обновил component в Figma → publish library
- Zeroheight автоматом обновляет embedded frames
- Dev опубликовал новую Storybook version → CI триггерит Zeroheight sync
- Документация всегда «свежая» без manual updates

### 2.4 Сильные стороны

- **Living docs** — без manual updates через Figma + Storybook syncs
- **Template-driven** — single tone across сотен страниц
- **Analytics** — видишь что используется vs игнорируется
- **Search** — лучший в категории, понимает component names + alias
- **AI-assisted** — для DS-команды без full-time писателя

### 2.5 Слабые стороны

- **Pricing** — Growth $399/mo для small DS-team чувствителен (5 editor seats и нужно платить за каждого)
- **Lock-in** — content в Zeroheight cloud, экспорт ограничен
- **Не для general docs** — это специфично DS, не engineering wiki

### 2.6 Когда брать Zeroheight

- Серьёзный DS, scale > 30 components
- Команда дизайнеров + dev'ов > 10 человек
- Хочется analytics на adoption DS
- Бюджет $400+ /mo на DS-tooling
- Не Notion / не Confluence для DS, нужен tool со специализацией

---

## 3. Zeplin — deep dive

### 3.1 Что внутри

**Handoff core:**
- **Inspect element** — click на любой layer → measurements, colors, font, spacing
- **Code formats** — CSS, SCSS, Less, Stylus, iOS Swift, Android XML/Compose, React Native
- **Asset export** — auto-generated assets (1x, 2x, 3x для retina, SVG, PDF)
- **Style guides** — auto-generated из проекта (colors, typography styles)

**Version control:**
- **Screen-level versions** — каждый screen имеет history
- **Commit messages** — designer пишет «changed CTA copy» при upload
- **Diff view** — side-by-side сравнение versions
- **Rollback** — вернуться к старой версии

**Flow management:**
- **Connectors** между screens
- **Labels & shapes** для journey mapping
- **Interactive flows** — клик на screen в flow → переход
- **Version flow** — flow тоже versioned

**Multi-source:**
- Import из **Figma**, **Sketch**, **Adobe XD**
- Один Zeplin project может содержать screens из разных tools

**AI Design Review (2026):**
- Catches off-system colors (не из tokens)
- Spacing inconsistencies (8/16 vs 12/14)
- Typos в текстах
- Accessibility issues (color contrast, touch target sizes)
- Designer fix'ит до handoff'а dev'у

**Recent (2026):**
- Refreshed color palette UI
- Figma variables support
- Coming soon: автоматический styleguide setup из Figma library

### 3.2 Pricing 2026

| План | Цена | Тип |
|------|------|-----|
| **Free** | $0 | Limited features, до 1 проекта |
| **Personal** | $6/seat/mo | Базовый handoff |
| **Team** | $12/seat/mo | Standard для команд, version control |
| **Organization** | Custom | SSO, advanced governance |
| **Project-based pricing** | Flat fee per pack | 1, 3, 6, 9, 12 projects packs (unlimited users внутри) |

**Project-based** уникальная фича Zeplin: одна fixed цена за project pack, безлимитные seats внутри. Полезно для **agency** workflow (много clients, мало members).

<!-- CONFIDENCE: MEDIUM — детали pricing меняются, проверь zeplin.io/pricing -->

### 3.3 Sample workflow

**Designer:**
1. В Figma финализировал screens для feature
2. Открыл Zeplin plugin в Figma → Export selected
3. Pushed в Zeplin project → version 1.0
4. Написал commit message: «Initial designs for Settings → Notifications»
5. Marked screens «Ready for development»

**Developer:**
1. Открыл Zeplin (web app или desktop)
2. Видит «New screens added» notification
3. Click на screen → inspect mode
4. Click на element → properties panel: `padding: 16px; color: #3B82F6; font: 14px Inter Medium`
5. Code section показывает SCSS/Swift/Kotlin snippet
6. Импортит assets (icons, images) кнопкой Download
7. Реализует, marks as «Implemented»

**Designer-update mid-development:**
1. Изменил padding на одном screen
2. Re-pushed → version 1.1 с message «Adjusted spacing per UR feedback»
3. Dev получает notification «Screen updated»
4. Dev открывает diff: visual side-by-side + measurement diff
5. Dev обновляет code

### 3.4 Сильные стороны

- **Жёсткий handoff контракт** — version 1.0 фиксирован, dev не путается «что меняется live»
- **Multi-source** — Figma + Sketch + XD в одном Zeplin (если у компании mix design tools)
- **Project pricing** — для agencies / consultants выгоднее
- **AI Design Review** — catches issues до handoff (Zeroheight такого нет)
- **Flow management** — лучше чем в Figma для complex multi-step journeys

### 3.5 Слабые стороны

- **Не living docs** — это handoff, не documentation. Для DS docs всё равно нужен Notion/Zeroheight
- **Дополнительный tool в стеке** — designer работает в Figma + ещё в Zeplin → context switching
- **Push-based** — designer должен помнить «push новую версию», в Figma changes автоматом видны
- **Меньше команд используют** — Figma Dev Mode съел рынок «just handoff» в 2024-2025

### 3.6 Когда брать Zeplin

- Multi-source design (Figma + Sketch у legacy + XD у external partner)
- Жёсткое разделение «design freeze → dev sprint» (агентства, fixed-bid contracts)
- Team где dev'ы не любят Figma и хотят dedicated tool
- Project-based work (consulting/agency) — flat fee model выгоднее

---

## 4. Сравнительная матрица: Zeroheight vs Zeplin vs альтернативы

### 4.1 Категория «handoff»

| Tool | Cost/seat | Lock snapshots | Multi-source | AI features |
|------|-----------|----------------|--------------|-------------|
| **Figma Dev Mode** | $25/mo | Soft (Ready for dev marker) | Только Figma | Code suggestions + MCP |
| **Zeplin Team** | $12/mo | Hard (versioned) | Figma + Sketch + XD | AI Design Review |
| **Avocode** (legacy) | $15/mo | Yes | Sketch + XD + PSD | None |
| **InVision** (deprecated 2024) | n/a | n/a | n/a | n/a |

### 4.2 Категория «DS documentation»

| Tool | Cost | Figma sync | Storybook sync | AI |
|------|------|-----------|----------------|-----|
| **Zeroheight Free** | $0 | ✓ | ✓ | basic |
| **Zeroheight Starter** | $59/mo | ✓ | ✓ | + AI editor |
| **Zeroheight Growth** | $399/mo | ✓ | ✓ + analytics | + Build with AI |
| **Notion** | $10/user/mo | embed (limited) | embed (limited) | Notion AI ($10 add-on) |
| **GitBook** | $0–8/user/mo | embed | embed | basic |
| **Storybook MDX docs** | Free | через embed | native | none |
| **Confluence** | $5–10/user/mo | macro | macro | Atlassian Intelligence |

### 4.3 Combined use-cases

| Сценарий | Стек 2026 |
|----------|------------|
| **Solo developer / small project** | Figma Dev Mode + Storybook (free MDX docs) |
| **5-person startup, building MVP** | Figma Dev Mode + Storybook + Notion |
| **30-person company, DS = product** | Figma Dev Mode + Storybook + Zeroheight Starter |
| **100+ company, multi-product DS** | Figma Dev Mode + Storybook + Zeroheight Growth/Ent |
| **Agency, multi-client work** | Figma + Zeplin (project pack) + per-project Notion |
| **Enterprise, mixed design tools (legacy)** | Zeplin + Storybook + Confluence/Zeroheight |

---

## 5. Integration patterns

### 5.1 Zeroheight + Figma + Storybook (popular 2026)

```
Source of truth для visual:    Figma library (components, tokens via Variables)
Source of truth для code:      Storybook (live components, real props)
Documentation hub:              Zeroheight
                                ├── embed Figma frames (live design source)
                                ├── embed Storybook stories (live code)
                                ├── written guidelines (when/why/how)
                                ├── accessibility notes
                                └── changelog / releases

Flow:
  1. Designer updates Figma → publishes library
  2. Zeroheight auto-pulls update
  3. Dev updates code in repo → Storybook on CI rebuilds
  4. Zeroheight syncs Storybook stories
  5. PM/QA/new joiner reads docs in Zeroheight — always current
```

### 5.2 Zeplin + Figma + Storybook

```
Daily handoff:                  Figma → Zeplin (designer pushes versioned screens)
DS components docs:             Storybook
Living docs:                    Notion / Confluence (manual upkeep)

Flow:
  1. Designer finalizes screen in Figma
  2. Push to Zeplin (version + commit message)
  3. Dev opens Zeplin, inspects, copies code, builds
  4. PR includes Storybook story for new component
  5. Notion page maintained manually for guidelines
```

### 5.3 Hybrid: Zeplin + Zeroheight

```
Zeplin  → daily screen handoff (project work)
Zeroheight → DS components, tokens, guidelines (system level)

Когда оправдано:
- Big company, separated «product team» (Zeplin) и «DS team» (Zeroheight)
- DS = standalone product поставляемый в multiple product teams
- Pricing $12 + $399 = $411/mo минимум для small org
```

---

## 6. Decision tree: какой tool взять

```
START
  │
  ├─ Нужна DS-документация (компоненты, tokens, guidelines)?
  │   ├─ Маленькая команда (<10), без бюджета?
  │   │   └─ Storybook MDX + Notion (free / $10/user)
  │   ├─ Команда 10-30, серьёзный DS?
  │   │   └─ Zeroheight Starter + Storybook + Figma
  │   └─ Big company, multi-product DS?
  │       └─ Zeroheight Growth/Ent + Storybook + Figma
  │
  ├─ Нужен handoff design → dev?
  │   ├─ Figma-only design source?
  │   │   └─ Figma Dev Mode (default 2026, $25/seat)
  │   ├─ Multi-source (Figma + Sketch + XD)?
  │   │   └─ Zeplin Team ($12/seat)
  │   ├─ Agency, project-based contracts?
  │   │   └─ Zeplin (project packs, unlimited seats внутри)
  │   └─ Жёсткий контракт design freeze → dev sprint?
  │       └─ Zeplin Team
  │
  └─ И то и другое?
      ├─ Бюджет позволяет (>$400/mo)?
      │   └─ Figma Dev Mode + Zeroheight + Storybook
      └─ Tight бюджет?
          └─ Figma Dev Mode + Storybook + Notion + manual DS-page
END
```

---

## 7. Practice: setup за 1 день

### 7.1 Сценарий A: Zeroheight для DS docs

```bash
# Day 1 - 4 часа
1. Signup zeroheight.com (Free start)
2. Connect Figma (paste file URL → install plugin → authorize)
3. Connect Storybook (paste deployment URL)
4. Create site structure:
   /Foundations
     /Color
     /Typography
     /Spacing
     /Iconography
   /Components
     /Button
     /Input
     /Card
     /Modal
   /Patterns
     /Forms
     /Empty states
   /Guidelines
     /Accessibility
     /Voice & tone

5. Для каждой страницы:
   - Embed Figma frame
   - Embed Storybook story
   - Add «When to use» (3-5 bullets)
   - Add «Don't use when» (3-5 bullets)
   - Add accessibility notes (WCAG checklist)

6. Custom domain (если Starter): docs.yourorg.com
```

### 7.2 Сценарий B: Zeplin для handoff

```bash
# Day 1 - 2 часа
1. Signup zeplin.io (Free start)
2. Install Figma plugin (Zeplin)
3. Designer:
   - В Figma открыть Zeplin plugin
   - Select screens
   - Export to Zeplin project
   - Add commit message
4. Dev:
   - Install Zeplin desktop app
   - Login, open project
   - Click screen → Inspect mode
   - Set preferred code format (CSS/Swift/Kotlin)
5. Setup notification:
   - Slack integration (Settings → Integrations)
   - PR на каждое updated screen
```

---

## 8. Migration patterns

### 8.1 От Notion → Zeroheight

**Когда:** DS вырос >30 components, Notion docs устаревают, manual sync болезненен.

**Шаги:**
1. Audit current Notion DS pages — что используется, что устарело
2. Map к Zeroheight templates (Color, Typography, Component)
3. Bulk import через Markdown (Notion export → Zeroheight import)
4. Заменить static screenshots на Figma embeds + Storybook embeds
5. Setup CI auto-sync
6. Decommission Notion DS section (но оставить engineering wiki)

### 8.2 От Zeplin → Figma Dev Mode

**Когда:** компания консолидируется на Figma, Zeplin становится duplicate cost.

**Шаги:**
1. Переехать всё design в Figma (если есть Sketch/XD остатки)
2. Обучить dev'ов Figma Dev Mode (training сессии)
3. Setup Code Connect для главных components
4. Установить Figma MCP для AI workflow
5. Параллельный run 1 sprint (Zeplin + Dev Mode)
6. Decommission Zeplin

### 8.3 От Zeplin → Zeroheight

**Wrong move обычно** — это разные категории. Zeplin = handoff, Zeroheight = docs. Заменить Zeplin на Zeroheight = потерять handoff functionality.

**Правильно:** Zeplin → Figma Dev Mode (handoff), отдельно Zeroheight для docs.

---

## 9. Red flags и анти-паттерны

1. **Использовать Zeroheight как replacement для Storybook** — нет, Zeroheight embeds Storybook. Сначала Storybook, потом Zeroheight как layer над ним.
2. **Zeplin без commit messages** — теряешь весь смысл version control. Дисциплина: каждый push с описанием.
3. **Zeroheight без auto-sync** — manual updates быстро забываются, docs устаревают за месяц. Setup CI integration сразу.
4. **Платить за Zeroheight Growth ($399/mo) когда хватает Starter ($59)** — анализ нужен ли analytics + advanced governance. Часто нет.
5. **Использовать Zeplin когда design только в Figma** — Figma Dev Mode дешевле и интегрирован. Zeplin smysl только при multi-source или жёстком handoff контракте.
6. **DS docs в Confluence** — works, но search хуже, embeds Figma/Storybook ограничены, разработчики не открывают. Zeroheight специализированнее.
7. **Не setup-ить permissions** — Zeroheight + Zeplin оба позволяют public-by-default styleguides. Включи password / SSO для чувствительной информации.
8. **Игнорировать AI Design Review в Zeplin** — catches off-system colors, spacing issues. Включай для всех projects.
9. **Не tracking adoption** — без Zeroheight analytics не знаешь какие компоненты используются. DS без adoption metric — guesswork.
10. **Документация без owner'а** — Zeroheight pages can rot. Каждой странице нужен owner + review schedule (quarterly).

---

## Further reading

### Zeroheight
- [Zeroheight official site](https://zeroheight.com/) — overview
- [Zeroheight pricing](https://zeroheight.com/pricing/) — actual plans
- [Documentation features](https://zeroheight.com/documentation/) — что внутри
- [Zeroheight + Figma integration](https://help.figma.com/hc/en-us/articles/360039829314-Zeroheight-and-Figma) — официальная docs
- [Zeroheight + Storybook integration](https://zeroheight.com/blog/zeroheight-storybook-integration/) — setup guide
- [Zeroheight integrations hub](https://zeroheight.com/integrations/) — all integrations
- [Zeroheight review 2026 (UIGuides)](https://www.uxblueprints.com/tools/zeroheight-review) — практический анализ
- [What's new in Zeroheight](https://zeroheight.com/whats-new/) — release notes

### Zeplin
- [Zeplin official site](https://zeplin.io/) — overview
- [Zeplin pricing](https://zeplin.io/pricing/) — plans
- [Zeplin version control](https://zeplin.io/features/version-control/) — feature deep-dive
- [Zeplin vs Figma Dev Mode (LogRocket)](https://blog.logrocket.com/ux-design/zeplin-design-handoff-figma-dev-mode/) — comparison
- [Why Zeplin alternative to Dev Mode](https://zeplin.io/why-zeplin/dev-mode-alternative/) — Zeplin's pitch
- [Design Handoff 101 (Zeplin Gazette)](https://blog.zeplin.io/design-delivery/design-handoff-101-how-to-handoff-designs-to-developers/) — handoff методология
- [Best Design Handoff Tools 2026](https://figmatoazure.com/blogs/best-design-handoff-tools-comparison) — ландшафт

## Cross-references

- `../07_design_tools/figma_dev_mode_deep.md` — Figma Dev Mode = main alternative to Zeplin для handoff
- `../07_design_tools/storybook_chromatic_workflow.md` — Storybook embed source для Zeroheight docs
- `../05_design_systems/documentation_governance.md` — DS documentation strategy в целом
- `../05_design_systems/component_architecture.md` — что документируется в этих tools

## Changelog

- 2026-05-03 — создан
