# Accessibility Testing Tools — Stark, axe DevTools, WAVE, Lighthouse

> Дата: 2026-05-03. Hands-on guide по 4 главным a11y testing tools, которые покрывают design + dev + CI/CD pipeline. Pricing snapshot май 2026.

## TL;DR

1. **4 основных tools** покрывают весь pipeline:
   - **Stark** — design-time (Figma plugin) + browser testing
   - **axe DevTools** — browser extension + CI/CD integration
   - **WAVE** — visual a11y eval (browser overlay)
   - **Lighthouse** — Chrome DevTools, perf+a11y combined
2. **Какой когда использовать:** Stark при дизайне, axe DevTools для dev work + CI/CD, WAVE для quick visual check, Lighthouse для overall audit (perf + a11y + SEO + best practices).
3. **Coverage:** automated tools ловят **~30–40%** WCAG violations. Остальное — manual screen reader + keyboard testing (см. [`screen_readers_voiceover_talkback_nvda.md`](screen_readers_voiceover_talkback_nvda.md)).
4. **Pricing 2026:**
   - Stark: free + Pro $15/мес + Business $30/editor/мес
   - axe DevTools: free + Pro $45/seat/мес + Enterprise $1.2K–$2.5K/seat/year
   - WAVE: free (BSD-licensed)
   - Lighthouse: free (built into Chrome)
5. **Integration в design + dev workflow:** Stark в Figma → axe DevTools при dev → axe-core в CI → Lighthouse / WAVE для validation. Каждый tool — отдельный stage, не replacement.

---

## 1. Stark — design-time accessibility

### 1.1 Что это

**Stark** = accessibility testing suite, начавшаяся как Figma plugin (2017) и сейчас expanded в browser extensions, native apps, web tool. Покрывает **design-time** a11y — самая важная shift-left investment.

**Customer base:** 40,000+ designers/devs/PM из 28,000+ companies (Microsoft, Google, IBM, Shopify, Spotify, Airbnb).

### 1.2 Features (Figma plugin)

| Feature | What it does |
|---------|--------------|
| **Contrast Checker** | WCAG 2.1 AA / AAA contrast validation, real-time on selection |
| **Vision Simulator** | Simulates color blindness types (protanopia, deuteranopia, tritanopia, achromatopsia) |
| **Focus Order** | Annotate + visualize tab order на designs |
| **Alt-Text Annotations** | Document alt text intent для engineers |
| **Touch Target** | Validate ≥44x44 (Apple) или ≥24x24 (WCAG 2.2 AA) |
| **Landmarks** | Annotate semantic landmarks (header, main, nav, etc.) |
| **Typography** | Font size, line-height, line-length checks |
| **Color Suggestions** | Auto-suggest accessible color alternatives |

### 1.3 Pricing 2026

| Tier | Price | Features |
|------|-------|----------|
| **Free** | $0 | Basic contrast checking + color blindness simulator. Up to 5 projects. |
| **Pro** (individual) | $15/мес | Unlimited projects, automated reports, alt-text suggestions, focus order |
| **Business** (team) | $30/editor/мес | Collaboration, shared projects, team reporting, SSO, priority support |
| **Enterprise** | Custom | Volume discounts, dedicated support, security reviews |

(Earlier 2023 pricing: $12/мес Pro. Updated to $15 in 2024.)

### 1.4 Workflow integration

```
Designer creates frame in Figma
  ↓
Stark plugin opens — checks contrast on selection
  ↓
If contrast < 4.5:1 → Stark suggests accessible color
  ↓
Designer applies suggestion or overrides (with reason)
  ↓
Designer annotates focus order via Stark
  ↓
Designer annotates alt-text intent для each image
  ↓
Engineer opens Dev Mode → sees Stark annotations + alt-text spec
```

### 1.5 Stark в browser (Web Checker)

Beyond Figma — Stark Web Checker (browser extension):
- Live contrast checking on any website
- Vision simulator на live sites
- Inspect ARIA + semantic HTML

**Когда использовать browser side:** quick check на staging environment перед release.

### 1.6 Strengths / weaknesses

**Strengths:**
- Best Figma a11y plugin (de-facto standard)
- Vision simulator unique among Figma plugins
- Shift-left — catches issues при design, не при dev
- Annotations transfer в Dev Mode

**Weaknesses:**
- Pro tier required для most workflows
- Browser side weaker than dedicated browser tools (axe, WAVE)
- Alt-text suggestions sometimes generic
- Doesn't replace manual screen reader testing

### 1.7 Когда НЕ использовать

- Только web (no Figma) → use axe / WAVE instead
- Need CI/CD integration → use axe-core / Pa11y
- Big team budget concerns → free tier limited

---

## 2. axe DevTools — dev + CI/CD a11y

### 2.1 Что это

**axe DevTools** by **Deque Systems** = industry-leading a11y testing для developers. Built on **axe-core** (open-source rules engine, MIT license). Самый широкий ecosystem coverage.

**Stats:** ~70% of all automated a11y testing уses axe-core под капотом (включая Lighthouse, Storybook a11y addon, Cypress, Playwright integrations).

### 2.2 Features

#### axe DevTools (browser extension) — Free tier

- **Automated scan** — finds 30–40% WCAG issues on page
- **Best practices checks** — beyond WCAG SC
- **Color contrast** — Dom-aware, accounts for overlays
- **Reports export** — JSON / CSV / HTML
- **Browser support** — Chrome, Firefox, Edge

#### axe DevTools Pro (browser extension)

- **Intelligent Guided Tests (IGTs)** — semi-automated tests for things automation can't fully cover (e.g., heading hierarchy logic)
- **Component-level testing** — test isolated components, not full pages
- **User-flow analysis** — multi-page test sequences
- **Saved tests + history** — track progress over time
- **AI-powered remediation suggestions**

#### axe DevTools для Web (Bundle)

- All of Pro
- **CI/CD integration** — GitHub, GitLab, Bitbucket, Azure DevOps
- **Centralized reporting** — team dashboards
- **Issue deduplication** — automated grouping
- **PR blocking** — block merge на violations
- **Trend analysis** — quarterly / yearly reports

### 2.3 Pricing 2026

| Tier | Price | Features |
|------|-------|----------|
| **Free** (browser extension) | $0 | Basic automated scanning |
| **Pro** (extension) | $45/seat/мес | IGTs, component / flow tests, saved tests |
| **Web Bundle** (CI/CD) | $1,200–$2,500/seat/year | Full enterprise, CI/CD, dashboards |
| **Enterprise** | Custom (volume) | Volume discounts, on-premise option |

### 2.4 Workflow integration

```
Developer working на feature
  ↓
axe DevTools browser extension — scan на localhost
  ↓
Fix issues identified
  ↓
Push PR
  ↓
CI runs axe-core via Playwright/Cypress test
  ↓
If violations → PR blocked, comment with details
  ↓
Developer fixes, re-pushes
  ↓
PR merges → axe DevTools dashboards updated
```

### 2.5 axe-core (open-source — free always)

**axe-core** = npm library, rules engine. Используется в:

```bash
# Jest integration
npm install jest-axe @axe-core/react

# Playwright
npm install @axe-core/playwright

# Cypress
npm install cypress-axe
```

Code example (Jest):
```javascript
import { axe } from 'jest-axe';

test('Button has no a11y violations', async () => {
  const { container } = render(<Button>Click me</Button>);
  const results = await axe(container);
  expect(results).toHaveNoViolations();
});
```

**For CI/CD:** axe-core is free, integrate в pipeline без paid tier.

### 2.6 Strengths / weaknesses

**Strengths:**
- Industry standard — большинство teams используют axe somewhere
- Best automated coverage (better than WAVE / Lighthouse)
- Excellent CI/CD integration
- AI-powered suggestions (Pro)
- Open-source axe-core means free integration

**Weaknesses:**
- Pro $45/seat/мес дорого для small teams
- Free tier limited
- Catches только automated-detectable issues (~30–40%)

### 2.7 Когда НЕ использовать

- Дизайнер без code access → use Stark instead
- Quick one-off check → WAVE faster
- Need perf + a11y combined → Lighthouse

---

## 3. WAVE — visual a11y evaluation

### 3.1 Что это

**WAVE (Web Accessibility Evaluation Tool)** by **WebAIM** (Web Accessibility in Mind, non-profit at Utah State University). Существует с **2001** — один из старейших и наиболее trusted a11y tools.

**Approach:** visual overlay на page — icons показывают errors / alerts / structural elements directly на UI.

### 3.2 Features

| Feature | What it does |
|---------|--------------|
| **Visual overlay** | Errors / alerts / features icons directly на page |
| **Color-coded indicators** | Red = errors, yellow = alerts, blue = features |
| **Document outline** | Heading hierarchy visualized |
| **Structural elements** | Lists, landmarks, tables visualized |
| **Contrast checker** | Run on entire page или selected elements |
| **No data sent server** | Privacy-friendly, runs locally |
| **Multiple formats** | Browser extension, web tool, API |

### 3.3 Pricing 2026

**Free.** WAVE — open / free for individual use forever. WebAIM offers paid:
- **WAVE API** — programmatic access ($0.01–0.05 per page scan)
- **WAVE Reports** — bulk testing reports (custom pricing)
- **Training + audits** — WebAIM consultancy

For most teams: free browser extension достаточно.

### 3.4 Workflow integration

```
Developer / designer открывает page в browser
  ↓
WAVE extension button → injects overlay
  ↓
Visual icons показывают issues directly
  ↓
Click icon → details, WCAG SC reference, fix suggestion
  ↓
Document outline tab — review heading hierarchy
  ↓
Contrast tab — check all contrast ratios on page
```

### 3.5 Strengths / weaknesses

**Strengths:**
- **Visual feedback** — easier для non-developers (designers, PMs) понять issues
- Free, no signup
- Privacy — runs locally
- Trusted source (WebAIM = leading a11y org)
- Quick first-pass tool

**Weaknesses:**
- Lower coverage than axe DevTools
- No CI/CD integration (use axe-core for CI)
- Slower на large pages
- UI overlay can break some sites visually
- Less granular reports

### 3.6 Когда НЕ использовать

- Need CI/CD → use axe-core
- Need component-level testing → use axe Pro IGTs
- Designer doing Figma a11y → use Stark
- Performance audit needed → use Lighthouse

---

## 4. Lighthouse — combined audit (perf + a11y + SEO + best practices)

### 4.1 Что это

**Lighthouse** = Google open-source audit tool, **built into Chrome DevTools** + standalone Node.js / CLI / CI variants.

**Unique angle:** combines **performance** + **accessibility** + **SEO** + **best practices** + **PWA** в **one report**. Не a11y-only tool.

### 4.2 A11y portion

Lighthouse's a11y audit использует **axe-core** (Deque). Run **subset** of axe rules (faster, less комprehensive than full axe).

| Category | Coverage |
|----------|----------|
| **Color contrast** | Yes |
| **ARIA validity** | Subset |
| **Form labels** | Yes |
| **Heading hierarchy** | Yes |
| **Image alts** | Yes |
| **Keyboard accessibility** | Limited |
| **Screen reader specific** | Limited |

**Coverage data:** Lighthouse catches **~52%** of axe-core violations (from comparison studies).

### 4.3 Pricing 2026

**Free.** Lighthouse — open-source (Apache 2.0), part of Chrome / Chromium browsers. Runs locally или via:
- Chrome DevTools (built-in)
- Node CLI
- Lighthouse CI (for pipelines)
- PageSpeed Insights (Google web tool)

### 4.4 Workflow integration

```
Developer / PM opens page в Chrome
  ↓
DevTools → Lighthouse tab
  ↓
Select categories (Performance, A11y, SEO, Best Practices, PWA)
  ↓
Generate report
  ↓
Score 0–100 per category + specific issues + fix suggestions
  ↓
Save report (HTML / JSON) → share с team
```

### 4.5 Lighthouse CI

```yaml
# .github/workflows/lighthouse.yml
name: Lighthouse CI
on: [pull_request]
jobs:
  lhci:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - run: npm install -g @lhci/cli
      - run: lhci autorun --collect.url=https://staging.example.com
```

Fail PR if scores below threshold:
```json
{
  "ci": {
    "assert": {
      "assertions": {
        "categories:accessibility": ["error", { "minScore": 0.9 }]
      }
    }
  }
}
```

### 4.6 Strengths / weaknesses

**Strengths:**
- **Free, built into Chrome** — zero setup
- **Combines perf + a11y + SEO + best practices** — broad audit in one go
- **Scores easy to communicate** (e.g., «accessibility score 92»)
- **Lighthouse CI** для pipelines — также free
- **Trusted — Google standard**

**Weaknesses:**
- A11y subset of axe-core — catches less
- Score-driven может mislead («92/100» != accessible)
- Per-page only (не component-level)
- Not designer-friendly (need DevTools)

### 4.7 Когда НЕ использовать

- Need full a11y coverage → use axe DevTools Pro
- Need component-level → use axe + Storybook addon
- Designer doing Figma work → Stark
- Visual evaluation для PMs → WAVE

---

## 5. Tool comparison матрица

### 5.1 By coverage

| Tool | WCAG coverage (~%) | Manual review needed |
|------|--------------------|-----------------------|
| **Stark** (Figma) | Design-time, contrast + structure | Yes — engineer dev validation |
| **axe DevTools** (Pro) | ~40% automated + IGTs cover ~80% issues | Yes — manual screen reader |
| **axe-core** (free OSS) | ~40% automated | Yes |
| **WAVE** | ~30% automated | Yes |
| **Lighthouse** | ~20% (subset of axe-core) | Yes |

### 5.2 By integration point

| Stage | Best tool | Cost |
|-------|-----------|------|
| **Design (Figma)** | Stark Pro | $15/мес |
| **Local dev** | axe DevTools (free) + Stark Web Checker | $0 |
| **PR review** | axe-core in CI (free) | $0 |
| **Quick visual check** | WAVE (free) | $0 |
| **Pre-release audit** | Lighthouse + axe Pro | $0 + $45/мес |
| **Component dev** | Storybook a11y addon (axe-core) | $0 |
| **Production monitoring** | axe DevTools Web Bundle | $1.2K–$2.5K/seat/year |

### 5.3 By user role

| Role | Primary tools |
|------|---------------|
| **Designer** | Stark (Figma) + WAVE (live check) |
| **Frontend engineer** | axe DevTools + Storybook a11y addon + Lighthouse |
| **DevOps / Platform** | axe-core in CI + Lighthouse CI |
| **PM / QA** | WAVE + Lighthouse (visual reports) |
| **Accessibility specialist** | All + manual screen readers |

---

## 6. Recommended stack по budget

### 6.1 Solo developer / freelance ($0)

- **Stark Free** (Figma) — basic contrast
- **WAVE** browser extension — quick checks
- **Lighthouse** Chrome DevTools — combined audit
- **axe DevTools Free** — automated scan
- **axe-core in CI** — free OSS

**Manual:** VoiceOver iOS + NVDA Windows (free).

### 6.2 Small team ($30–100/мес)

- Above + **Stark Pro** ($15/мес/designer) — better Figma integration
- **axe DevTools Free** — still enough для small team
- Setup **axe-core в CI** — free, blocks PRs

### 6.3 Medium team / startup ($200–600/мес)

- **Stark Business** ($30/editor/мес × 3–5 designers = $90–150)
- **axe DevTools Pro** ($45/seat/мес × 3–5 engineers = $135–225)
- All free tools as supplements

### 6.4 Enterprise ($5K–50K/year)

- **Stark Enterprise** (custom)
- **axe DevTools Web Bundle** ($1.2K–$2.5K/seat/year × 10–50 seats = $12K–$125K/year)
- **External audits** quarterly (Deque / Level Access — €5K–30K each)
- Real-user testing с disabled users (paid services)

---

## 7. Integration в design + dev workflow

### 7.1 Polnyy pipeline

```
1. DESIGN (Figma)
   - Stark plugin: contrast on every component, vision sim, focus order annotations
   - Annotate ARIA roles, alt-text intent
   - Output: design with a11y spec embedded

2. DEV (local)
   - axe DevTools browser extension: scan localhost
   - Storybook a11y addon: per-component check
   - Manual: VoiceOver iOS / NVDA Windows pass

3. PR REVIEW
   - axe-core in CI (Jest/Playwright/Cypress) — block merge on violations
   - Chromatic visual regression — catch visual a11y regressions
   - Reviewer manually tests new components

4. STAGING
   - WAVE — quick visual check
   - Lighthouse — combined perf+a11y+SEO score
   - Polypane (если budget) — multi-viewport

5. PRODUCTION
   - axe DevTools Web Bundle (если enterprise) — continuous monitoring
   - Quarterly external audit
   - Real-user feedback channels

6. REGRESSION
   - Visual regression alerts (Chromatic)
   - axe-core dashboards trend over time
```

### 7.2 PR-блокировки policy

```
PR can only merge if:
  - axe-core scan: 0 critical, 0 serious violations
  - Lighthouse a11y score ≥ 90
  - All Storybook stories: a11y addon green
  - Manual review checked: keyboard navigation, focus management
```

### 7.3 Quarterly audit checklist

- [ ] External audit firm engaged (Deque / Level Access / Tenon)
- [ ] Internal manual screen reader pass (all 4: VoiceOver iOS, TalkBack, NVDA, JAWS)
- [ ] Real-user testing с disabled users (5+ participants)
- [ ] Lighthouse CI trends review
- [ ] Stark Figma audit trends review
- [ ] axe DevTools dashboards review
- [ ] Update accessibility statement
- [ ] Train new team members on tools + standards

---

## 8. Дополнительные tools (worth knowing)

### 8.1 Polypane

**Polypane** = developer browser optimized для a11y / responsive testing. Не free ($129/year).

Features:
- Multi-viewport simultaneously
- Built-in axe + Lighthouse
- Contrast simulator
- Color blindness simulator
- Focus visualization

**Когда:** senior dev / DE workflow. Worth investment.

### 8.2 Pa11y

**Pa11y** = command-line a11y testing OSS, built on HTML_CodeSniffer + axe-core.

```bash
npm install -g pa11y
pa11y https://example.com
```

**Когда:** CI/CD без полного axe-core setup.

### 8.3 Storybook a11y addon

**@storybook/addon-a11y** = Storybook addon, runs axe-core per story.

```bash
npm install --save-dev @storybook/addon-a11y
```

**Когда:** designing components in Storybook (DE workflow).

### 8.4 Microsoft Accessibility Insights

**Accessibility Insights** = Microsoft a11y tool for Web + Windows + Android. Free.

Features:
- FastPass — quick scan
- Assessment — guided full WCAG 2.1 AA review
- Tab Stops visualizer
- Color contrast analyzer

**Когда:** alternative to axe DevTools. Microsoft-style approach (more guided).

### 8.5 ARC Toolkit

**ARC Toolkit** by **TPGi (Vispero)** — browser extension. Free.

Features:
- Full WCAG 2.1 / 2.2 audit
- Assistive Technology integration
- Section 508 compliance reports

**Когда:** US federal compliance (Section 508) focus.

---

## 9. Common pitfalls при использовании tools

### 9.1 Score-chasing

«Lighthouse score 92» != «accessible». Score — это % of detectable issues, не actual user experience. Может pass autotest и быть unusable со screen reader.

### 9.2 Tool sprawl

Use 5+ different a11y tools — context-switching exhausting. **Pick 2–3 для daily use, 1 quarterly external audit.**

### 9.3 Skip manual testing

Automated tools catch ~30–40%. Skip manual = leave 60–70% issues. **Manual screen reader testing — non-negotiable.**

### 9.4 Designer не testing

A11y часто delegated to engineers. Designer должен test, чтобы maintain UX intent.

### 9.5 Compliance-only mindset

«Pass WCAG = done.» Compliance ≠ accessibility ≠ inclusive. WCAG = minimum. Real users with disabilities — best validation.

### 9.6 Overlay widgets (UserWay, AccessiBe, accessiBe)

**Не используй.** WebAIM's Overlay Fact Sheet documents how overlays often **make accessibility worse**. Lawsuits против сайтов с overlays — растут (NFB v. AccessiBe 2023). См. [Overlay Fact Sheet](https://overlayfactsheet.com/).

---

## 10. Red flags общего использования tools

- **Single tool for всё.** No tool covers everything. Stark for design, axe for dev, WAVE for quick check, Lighthouse for combined.
- **Stark Free для team.** Free tier limited; team needs Business.
- **axe-core only at end.** Shift-left — run in dev, not pre-release.
- **Lighthouse score = a11y status.** Misleading; only ~52% of axe rules.
- **WAVE for CI/CD.** No CI integration; use axe-core или Pa11y.
- **Skip Stark, only browser tools.** Loses shift-left benefit; designer issues caught late.
- **Quarterly external audit but no daily check.** Issues accumulate between audits.
- **No pricing budget.** Even free tools (axe Free + WAVE + Lighthouse + axe-core CI) cover a lot. Не excuse.

---

## 11. Decision tree: какой tool когда

```
Q: Я designer, работаю в Figma
A: Stark (Free → Pro). Annotate alt-text, focus order.

Q: Я dev, проверяю localhost
A: axe DevTools (Free) + WAVE для visual check.

Q: Я dev, добавляю в CI
A: axe-core (free OSS) via Jest/Playwright/Cypress + Lighthouse CI.

Q: Я PM / QA, нужен quick audit для stakeholder
A: WAVE для visual или Lighthouse для score.

Q: Я hiring a11y specialist для quarterly audit
A: External firm (Deque / Level Access) + axe DevTools Web Bundle для continuous.

Q: Я startup, budget tight
A: Stark Free + axe DevTools Free + WAVE + Lighthouse + axe-core CI = $0.

Q: Я enterprise, scale concern
A: Stark Business ($30/editor) + axe DevTools Web Bundle ($2K/seat/year) + quarterly audits.

Q: Component-level testing
A: Storybook a11y addon (free OSS) + axe DevTools Pro IGTs.
```

---

## Further reading

- [Stark Documentation](https://docs.getstark.co/) — official guide
- [axe DevTools — Deque Pricing](https://www.deque.com/axe/devtools/pricing/)
- [axe-core GitHub](https://github.com/dequelabs/axe-core) — open-source rules engine
- [WAVE — WebAIM](https://wave.webaim.org/) — official site
- [Lighthouse Documentation](https://developer.chrome.com/docs/lighthouse/)
- [Storybook a11y addon](https://storybook.js.org/addons/@storybook/addon-a11y)
- [Microsoft Accessibility Insights](https://accessibilityinsights.io/)
- [Overlay Fact Sheet](https://overlayfactsheet.com/) — почему НЕ использовать overlay tools
- [WebAIM Million Annual Report](https://webaim.org/projects/million/) — top 1M sites a11y trends

## Cross-references
- [`screen_readers_voiceover_talkback_nvda.md`](screen_readers_voiceover_talkback_nvda.md) — manual testing complementing automated tools
- [`wcag_principles.md`](wcag_principles.md) — WCAG SC referenced by all tools
- [`eaa_2025_compliance.md`](eaa_2025_compliance.md) — legal context requiring testing
- [`keyboard_screenreader_aria.md`](keyboard_screenreader_aria.md) — ARIA + keyboard fundamentals
- [`contrast_typography_a11y.md`](contrast_typography_a11y.md) — contrast tools deeper
- [`../11_practice_workflow/production_workflow_deep_dive_2026.md`](../11_practice_workflow/production_workflow_deep_dive_2026.md) — где tools fit в production process
- [`../09_ai_design_tools/ai_augmented_workflow.md`](../09_ai_design_tools/ai_augmented_workflow.md) — AI-aware QA workflow

## Changelog
- 2026-05-03 — создан
