# A/B Testing — методология 2026

> Источник: research-агент, 2026-05-03. Snapshot.
> Покрывает: статистические основы (significance, sample size, MDE, power), Bayesian vs Frequentist, multiple comparisons + corrections, advanced techniques (CUPED, sequential, interleaving), industry case studies (Booking.com, Airbnb, Microsoft, Netflix), anti-patterns.

## TL;DR

A/B testing 2026 ≠ A/B testing 2015. Modern stack:
- **Bayesian default** в большинстве tools (Statsig, VWO, GrowthBook). Frequentist legacy в Optimizely.
- **CUPED variance reduction** = 20-40% faster experiments (Microsoft, Netflix, Booking).
- **Sequential testing** позволяет safely peek at data (Optimizely Always Valid, Statsig).
- **Interleaving** для search/ranking — 50× faster than A/B (Airbnb).
- **Booking.com 1000+ concurrent experiments** — culture > tool.
- **Anti-patterns:** peeking, p-hacking, SRM ignored, multiple comparisons без correction, novelty effect, недо-расчёт sample size.
- 90% experiments **fail** (по Booking.com data). Это НЕ плохо — это price discovery.

Backend-dev mental model: A/B test = **integration test для UX**, statistical significance = **assertions с confidence interval**, не bool.

---

## 1. Что это

### 1.1 Determinism

A/B testing = **randomized controlled trial** на пользователях продукта. Random assignment в variants → measure metrics → statistical inference: «variant действительно лучше control, или это случайность?».

**Key invariant:** assignment должен быть **truly random** (не cookie-based на одном устройстве, иначе cross-device users в обоих группах). На 2026 industry стандарт — **user_id-based hashing** + persistent group sticky.

### 1.2 Когда A/B test работает

✓ **Достаточный traffic** для MDE-based sample size
✓ **Independent units** (один пользователь = один датапоинт)
✓ **Stable baseline** (не во время Black Friday)
✓ **Measurable outcome** в reasonable time (booking conversion в часах, не месяцах)
✓ **Variant difference detectable** (large enough effect size)

### 1.3 Когда A/B test НЕ работает

✗ **Low traffic** (<10K users/variant) — никогда не достигнешь significance для realistic MDE
✗ **Network effects** (marketplace, social) — variants взаимодействуют, control контаминирован
✗ **Long-cycle** (B2B sales 90 days) — running test 6 месяцев нереально
✗ **Catastrophic risks** (payment, security) — нельзя 50% users в broken variant
✗ **Brand/strategic decisions** — нельзя «is rebrand worth it» через A/B

## 2. Статистические основы

### 2.1 Hypothesis testing (Frequentist)

```
H0 (null):       variant A = variant B  (no difference)
H1 (alternative): variant A ≠ variant B  (есть difference)

Type I error (α): rejection H0 когда true → false positive
                  стандарт: α = 0.05 (5% chance accept variant which actually no better)

Type II error (β): fail reject H0 когда false → false negative
                   стандарт: β = 0.20 → power = 1-β = 0.80 (80% chance detect real effect)

p-value: probability наблюдать observed data (или более extreme) если H0 true
         Если p < α → reject H0, declare «statistically significant»
```

**Backend-dev gotcha:** p-value НЕ probability that H1 true. Это conditional на H0 true. Misinterpretation — most common stats sin.

### 2.2 Sample size formula

**For two-proportion test** (conversion rate):

```
n = (z_α/2 + z_β)² × [p1(1-p1) + p2(1-p2)] / (p1-p2)²

где:
  z_α/2 = 1.96 для α=0.05 two-tailed
  z_β   = 0.84 для power=0.80
  p1    = baseline conversion rate
  p2    = baseline + MDE
  (p1-p2) = absolute difference
```

**Practical example (booking app):**

```
Baseline booking conversion: 3.2%
MDE (relative): 5%   →   absolute MDE: 0.16% (3.2% × 5%)
α = 0.05, power = 0.80

n = (1.96 + 0.84)² × [0.032(0.968) + 0.0336(0.9664)] / (0.0016)²
  = 7.84 × 0.0635 / 0.00000256
  = ~194,500 users per variant

Total: ~389,000 users for one A/B test
```

**Reality check:** при 10K daily users = **39 days** to reach significance. При weekend/seasonality consideration → run minimum 4 weeks.

### 2.3 Minimum Detectable Effect (MDE)

**MDE = smallest effect that test can detect with given α + power.** Formula перевёрнута:

```
MDE = (z_α/2 + z_β) × √[2 × p × (1-p)] / √n × √2

где p = baseline conversion
```

**Practical guidance:**

| Baseline conversion | Realistic MDE (relative) | Why |
|---------------------|--------------------------|-----|
| <1% | 10-20% | High variance, large MDE needed |
| 1-5% | 5-10% | Sweet spot for product analytics |
| 5-15% | 3-5% | Mature funnel, smaller wins matter |
| 15%+ | 1-2% | Very stable signal, granular optimization |

**Booking app specifics:** booking_succeeded на ~3% baseline → MDE 5% relative → ~200K users/variant.

### 2.4 Power analysis trade-off

```
Increase α (e.g. 0.05 → 0.10)    → smaller sample, more false positives
Increase β (lower power)          → smaller sample, miss real effects
Increase MDE (detect bigger only) → smaller sample, miss small wins
Decrease MDE (detect smaller)     → MUCH larger sample
```

**Industry default:** α=0.05, power=0.80, MDE=5% relative для product, 1-3% для search/ranking.

### 2.5 Confidence intervals > p-values

**Modern best practice:** report effect size + confidence interval, not just «significant or not».

```
WRONG: «Variant B won, p=0.03»
RIGHT: «Variant B: +4.2% conversion (95% CI: +1.1% to +7.3%, p=0.03)»
```

CI tells you **practical significance**, not just statistical. Lift +0.1% with p=0.04 — statistically significant но business-meaningless.

## 3. Bayesian vs Frequentist

### 3.1 Conceptual difference

**Frequentist:** probability = long-run frequency. P-value = «if we ran this experiment 1000 times under H0, in what % we'd see this or more extreme».

**Bayesian:** probability = degree of belief. Posterior = «given observed data + prior, what's probability variant B > A is X%».

### 3.2 Practical differences

| Аспект | Frequentist | Bayesian |
|--------|-------------|----------|
| Output | p-value, CI | Posterior probability, credible interval |
| Easy interpret | Low (intuition fails) | High («95% chance B > A by 2-5%») |
| Peeking safe | NO (классическая) / YES (sequential) | YES (with proper priors) |
| Pre-set sample size | Required | Optional (can run til convergence) |
| Sensitivity to prior | N/A | Yes (subjective) |
| Industry usage 2026 | Optimizely Stats Engine, legacy | Statsig, GrowthBook, VWO, AB Tasty |
| Math complexity | Lower | Higher (esp. multivariate) |

### 3.3 Why industry shifts to Bayesian

- **Easier business communication.** «70% chance B is better» > «p=0.04»
- **Peeking is OK** with neutral priors — PMs/designers can check daily без bias
- **Effect estimates** with uncertainty = better decision making
- **No need for predetermined N** — stop when posterior is confident enough

### 3.4 When Frequentist still wins

- **Regulatory environments** (medical, fintech) where p-value reporting standard
- **Established stats culture** (Optimizely customers, Microsoft research tradition)
- **Multi-arm experiments with strict α-control** (Bonferroni straightforward Frequentist)
- **Sequential testing с rigor** (Always Valid Inference type proofs)

### 3.5 They converge at large samples

With **large samples + neutral priors**, Bayesian and Frequentist give nearly identical decisions. Differ matters at:
- Small samples (Bayesian helps with priors)
- Novel domains (informed priors from past tests)
- Communication (Bayesian easier for non-stats audience)

## 4. Multiple comparisons + corrections

### 4.1 The problem

**Test 1 metric, α=0.05** → 5% chance false positive
**Test 20 metrics, α=0.05 each** → ~64% chance ≥1 false positive (1 - 0.95²⁰)
**Test 50 metrics** → ~92% chance ≥1 false positive

**This is multiple comparisons problem.** Classic в product analytics: «look at 30 metrics, some «significant» by chance».

### 4.2 Corrections

#### Bonferroni (most conservative)

```
α_corrected = α / m   (m = number of comparisons)

Example: 10 metrics, α=0.05 → α_corrected = 0.005 per metric
```

**Pro:** simple, mathematically rigorous
**Con:** **kills statistical power** — need ~3× larger sample to detect effects

#### Holm-Bonferroni (sequential)

Sort p-values ascending. Test smallest at α/m, next at α/(m-1), etc. **Less conservative** than pure Bonferroni, similar guarantee.

#### False Discovery Rate (FDR) — Benjamini-Hochberg

Controls expected proportion of false positives, not family-wise error. **Industry default for product analytics with many metrics.**

```
Sort p-values: p(1) < p(2) < ... < p(m)
Find largest k where: p(k) ≤ k/m × α
Reject all H0 for ranks 1..k
```

**Statsig, Amplitude Experiment** auto-apply FDR.

### 4.3 Pre-register primary metric

**Best practice (industry consensus 2026):**
- **1 primary metric** — what test is REALLY about. No correction needed.
- **2-3 secondary metrics** — supporting evidence. Light correction (Holm).
- **Guardrail metrics** — must NOT degrade (e.g. page load time). Strict significance.
- **Exploratory metrics** — for hypothesis generation, NOT for shipping decision. Heavy correction or just observation.

```
Booking app A/B test:
PRIMARY:    booking_succeeded rate
SECONDARY:  filter_applied, listing_opened
GUARDRAILS: page_load_time, payment_failed rate, support_ticket rate
EXPLORATORY: dwell_time на listing, scroll_depth на search results
```

## 5. Advanced techniques

### 5.1 CUPED (Controlled-Experiment Using Pre-Existing Data)

**Origin:** Microsoft 2013, Deng/Xu/Kohavi paper.
**Idea:** use **pre-experiment data** (1-2 weeks before) as covariate to **reduce variance** in metric.

**Effect:**
- Microsoft: ~20% effective traffic boost (one product team)
- Netflix: ~40% variance reduction on engagement metrics
- Booking.com: documented usage, exact gains internal

**Math intuition:**
```
Y_adjusted = Y - θ × (X_pre - mean(X_pre))

где X_pre = same user's metric pre-experiment
    θ = optimal adjustment coefficient (cov(Y,X_pre)/var(X_pre))
```

Higher correlation between X_pre and Y → bigger gain. Works best for **engagement metrics** (sessions, time spent), less for **rare events** (payment).

**Auto-applied** в Statsig, GrowthBook. Manual в Optimizely.

### 5.2 Sequential testing

**Problem:** classical Frequentist requires pre-set N. Peeking inflates Type I error: at p<0.05 threshold checked daily for 30 days, real false positive rate = ~25%.

**Solutions:**

#### Always Valid Inference (Optimizely 2015)
- Adjusts p-values such that they are valid at any time of inspection
- Mathematical guarantee: P(false positive at any point) ≤ α
- Trade-off: more conservative than fixed-horizon

#### mSPRT (mixed Sequential Probability Ratio Test)
- Allows continuous monitoring with bounded Type I error
- Used by Netflix, Eppo, Statsig

#### Bayesian sequential
- Just monitor posterior probability til convergence
- No theoretical issue with peeking (with neutral priors and proper modeling)

### 5.3 Interleaving (Airbnb, Netflix)

**Use case:** comparing **search/ranking algorithms**.

**Classic A/B for search:**
- Group A sees ranker_v1 results
- Group B sees ranker_v2 results
- Compare conversion rates
- **Slow:** weeks of traffic, difficult to detect small ranking differences

**Interleaving:**
- Each user sees **mixed results** from both rankers
- Track which ranker's results получают clicks
- **50× faster** than A/B (Airbnb 2021 paper)
- Each interleaving experiment uses ~6% traffic and 1/3 duration of A/B

**Math:** Team Draft Interleaving (TDI) — alternate picks from each ranker.

**Limitation:** only works for **ranking** (lists of items). Not for UI changes, copy, layouts.

**Industry usage:** Airbnb default for ranking changes, Netflix for content carousels, Spotify for playlist recommendations.

### 5.4 Mutually exclusive experiments

When 1000+ concurrent tests (Booking.com), need **mutual exclusion** для tests that touch same UI.

```
Layer 1 (mutex): Header CTA tests (only one at a time on this surface)
Layer 2 (mutex): Search filter tests
Layer 3 (overlap OK): Backend ranking algorithm
Layer 4 (overlap OK): Pricing display
```

**Statsig, Optimizely** support layer-based mutex automatically.

### 5.5 Sample Ratio Mismatch (SRM) detection

**Problem:** assignment был 50/50, observe 49/51 — is 1% imbalance random or signal of bug?

**Detection:** chi-square goodness-of-fit test, threshold p<0.01.

```
Expected: 100,000 / 100,000
Observed: 98,500 / 101,500

χ² = Σ (O-E)²/E = (1500²/100000) + (1500²/100000) = 45
df=1, χ²(0.01)=6.63 → p ≈ 0.000 → SRM!
```

**Common causes:**
- Bot traffic uneven
- Variant page loads slower (more users bounce before assignment recorded)
- Assignment service race condition
- Tracking pixel fires unevenly

**Industry standard:** auto-flag в Statsig, Optimizely, Eppo. **NEVER ship test with SRM** — results biased.

## 6. Anti-patterns

### 6.1 Peeking без correction

**Symptom:** PM checks dashboard daily. Day 5: «B winning by 3%, p=0.04, ship!». Real effect: noise.

**Why bad:** classical Frequentist p-values valid only at predetermined N. Peeking inflates Type I error.

**Fix:** sequential testing OR Bayesian OR pre-set sample size + commit to running till N.

### 6.2 P-hacking

**Forms:**
- Test 30 metrics, report 1 «significant» (multiple comparisons)
- Slice by 10 segments, report «significant in iOS users» (subgroup mining)
- Run test 20 times until one «works»
- Drop outliers post-hoc to make significant

**Fix:**
- Pre-register primary metric
- FDR correction для secondary
- Holdout validation для subgroups

### 6.3 Недо-расчёт sample size

**Symptom:** test running 6 months, still «not significant» — actually MDE achievable was 15%, business needed to detect 3%.

**Fix:** sample size calculator BEFORE shipping test. Statsig calculator: [statsig.com/calculator](https://statsig.com/calculator).

### 6.4 SRM ignored

**Symptom:** SRM warning shows, team rationalizes («just bot noise»), ship variant.

**Fix:** ZERO tolerance. SRM = test invalid until root cause fixed.

### 6.5 Novelty effect

**Symptom:** variant looks great week 1 (+8% engagement), week 4 (+1%), week 8 (-2%).

**Why:** users notice change → engage out of curiosity → behavior reverts.

**Fix:** **minimum 14 days** for any UX test. Holdout groups for long-term tracking.

### 6.6 Survivorship / selection bias

**Symptom:** test runs only on logged-in users. Result generalized to all. False generalization.

**Fix:** carefully scope assignment (all users, anonymous + logged), report scope explicitly.

### 6.7 Confounding via concurrent changes

**Symptom:** test running, marketing launches campaign mid-test. Spike in traffic uneven across variants.

**Fix:** experiment freeze policy during major launches. Statsig/Optimizely guardrail metrics catch это.

### 6.8 Stopping early on «win»

**Symptom:** day 3, B at +12% with p=0.02, ship.

**Why bad:** small samples, high variance. Effect likely regresses к mean.

**Fix:** wait for predetermined sample size. If tool supports sequential, sequential boundary, не just p<0.05.

### 6.9 Comparing вариант к historical baseline

**Symptom:** «variant B did 3.5%, last quarter did 3.0%, +16%, win!»

**Why bad:** historical baseline = different traffic, season, marketing. Not random control.

**Fix:** ALWAYS concurrent control group.

### 6.10 Ignoring guardrails

**Symptom:** B wins on conversion +5%, but page load time +800ms, bounce +12%. Ship anyway.

**Fix:** define guardrails BEFORE test, hard-stop if degradation > threshold.

## 7. Industry case studies

### 7.1 Booking.com — 1000+ concurrent experiments

**Scale:** в каждый момент времени ~1000+ active experiments. Возможно >2¹⁰⁰⁰ different versions of site live (combinatorial).

**Culture:**
- **Hypothesis-driven** — каждый test grounded в data, not opinion
- **Atomic experiments** — small iterations, less variables, less interaction
- **«Guidelines, not rules»** — employees freedom how/what test
- **HIPPO killed** — data > seniority

**Infrastructure:**
- In-house experimentation platform (proprietary)
- Feature flags baked into deployment
- Holdout groups protected
- Real-time monitoring

**Stats:**
- **90% experiments fail** — это feature, not bug. Cheap learning.
- **Every test exposed to millions** = stat sig fast even for small effects
- **Mutual exclusion layers** для overlapping UI surfaces

**Quote (Lukas Vermeer, ex-Director of Experimentation):**
> «Most of our experiments fail. That's the point — we learn what doesn't work, which is more valuable than confirming what we thought worked.»

### 7.2 Airbnb — Interleaving 50× speedup

**2021 paper:** «Beyond A/B Test: Speeding up Airbnb Search Ranking Experimentation through Interleaving».

**Problem:** classic A/B tests for search ranking changes took weeks, low statistical power.

**Solution:** Team Draft Interleaving — alternate picks from ranker_A and ranker_B in single user's results.

**Results:**
- 50× sensitivity improvement
- 6% traffic + 1/3 duration of A/B
- Detect negative conversion impacts in 1 day on fraction of traffic
- Now part of Airbnb's standard ranking eval before A/B

**2025 update:** combined with counterfactual evaluation (offline eval using logged data + interleaving online) — even faster cycles.

### 7.3 Netflix — CUPED + holistic experimentation

**Stack:**
- In-house platform (XPRES) for thousands of concurrent tests
- CUPED reduces variance by ~40% on engagement metrics
- Holistic evaluation: short-term (clicks) + medium (sessions) + long-term (retention)
- Heterogeneous treatment effects (HTE) analysis — not just average effect, but for whom

### 7.4 Microsoft (Bing) — birthplace of CUPED

**ExP platform:** powers Bing, Office, Xbox, LinkedIn experiments.

**Famous data points:**
- ~100M users in Bing experimentation
- Holdout groups for long-term effect measurement
- CUPED introduced 2013 (Deng, Xu, Kohavi)
- 1% improvement in Bing search relevance = $millions revenue → experimentation rigor matters extreme

### 7.5 Stripe, Notion, Figma — Statsig customers

**Pattern:** modern SaaS use Statsig/PostHog instead of building. Why:
- 95% of needs covered by off-shelf platform
- Build-vs-buy economics: 5+ engineers × 2 years = $5M to build internally
- Vendor cost $50-150K/yr = clear ROI

## 8. Workflow для UI/UX дизайнера

### 8.1 Before experiment

```
1. WRITE HYPOTHESIS in form:
   "We believe [change] will cause [metric Δ] because [user behavior reason]."
   E.g.: "Sticky CTA on listing page will increase booking_started rate by 5%
          because users currently lose CTA when scrolling to amenities."

2. DEFINE METRICS:
   Primary:    booking_started rate
   Secondary:  listing_dwell_time, CTA_click_rate
   Guardrail:  page_load_time, scroll_depth (must NOT decrease)

3. CALCULATE SAMPLE SIZE:
   Baseline: 8.4% booking_started rate
   MDE: 5% relative
   α=0.05, power=0.80
   → ~120K users/variant
   → at 5K daily users, 24 days

4. DEFINE STOP RULES:
   - Min duration: 14 days (cover weekend variance)
   - Max duration: 35 days (если не сходится — kill)
   - Hard stop if: SRM detected, guardrail degrades >5%, payment errors >2x baseline
```

### 8.2 During experiment

```
- Monitor SRM daily (auto-flag в tool)
- Monitor guardrails daily
- DO NOT peek at primary metric для shipping decision (unless sequential testing)
- Weekly check-in: на track to reach sample size? Anomalies?
```

### 8.3 After experiment

```
1. Read result + CI (not just p-value)
2. Decompose by segments (mobile/desktop, new/returning)
   - But: subgroup wins need extra rigor (multiple comparisons)
3. If win: ship 100%, hold 5% holdout for long-term
4. If lose/inconclusive: write learning, не ship
5. Document: hypothesis + result + learning в team wiki
```

## Further reading

- [Microsoft CUPED paper (Deng et al. 2013)](https://exp-platform.com/Documents/2013-02-CUPED-ImprovingSensitivityOfControlledExperiments.pdf)
- [Airbnb Interleaving blog (2021)](https://medium.com/airbnb-engineering/beyond-a-b-test-speeding-up-airbnb-search-ranking-experimentation-through-interleaving-7087afa09c8e)
- [Airbnb 2025 ranking paper (interleaving + counterfactual)](https://arxiv.org/abs/2508.00751)
- [Booking.com experimentation culture](https://partner.booking.com/en-gb/click-magazine/industry-perspectives/role-experimentation-bookingcom)
- [Trustworthy Online Controlled Experiments (Kohavi book, 2020)](https://experimentguide.com/) — bible of A/B testing
- [Sample Ratio Mismatch guide (Statsig)](https://www.statsig.com/blog/sample-ratio-mismatch)
- [Frequentist vs Bayesian comparison (Amplitude)](https://amplitude.com/blog/frequentist-vs-bayesian-statistics-methods)
- [GrowthBook experimentation problems guide](https://docs.growthbook.io/using/experimentation-problems)
- [Bonferroni correction explained](https://en.wikipedia.org/wiki/Bonferroni_correction)
- [Always Valid Inference (Optimizely Stats Engine)](https://www.optimizely.com/optimization-glossary/statistical-significance/)

## Cross-references
- `./statsig_optimizely_experiments.md` — tools implementing this methodology
- `./funnel_design_for_booking_apps.md` — applying methodology к конкретным events
- `./contentsquare_experience.md` — qualitative complement к quantitative A/B
- `./analytics_landscape_2026.md` — где experiment platforms в общей карте
- `../11_practice_workflow/production_workflow_deep_dive_2026.md` — Booking.com / Airbnb experimentation culture
- `../02_ux_research/baymard_institute_2026.md` — research-backed baselines

## Changelog
- 2026-05-03 — создан
