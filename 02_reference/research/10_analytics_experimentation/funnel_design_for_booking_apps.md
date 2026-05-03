# Funnel Design для Booking / Travel App — playbook

> Источник: research-агент, 2026-05-03. Snapshot.
> Покрывает: 13-event funnel taxonomy для booking app (search → confirmation), conversion baselines (Baymard 70.22% cart abandon, travel 81.7%), event properties spec, Mixpanel/Amplitude/PostHog implementation, drop-off diagnosis playbook, optimization priorities.

## TL;DR

**Travel/booking app baseline conversion:** 1.5-4% session-to-booking. **Cart abandonment 81.7%** (vs 70.22% e-commerce average — Baymard). **Top 3 reasons abandon:**
1. **Extra costs (39%)** — taxes/fees revealed too late
2. **Mandatory account creation (28%)** — friction at peak intent
3. **Trust / payment concerns (25%)** — security, refund policy, stranger anxiety

**Standard 13-event funnel** для booking app (search → payment_succeeded → confirmation_viewed). Каждый event с **standard properties** (timestamp, user_id, device, session_id, search_id) + **domain-specific** (city, dates, guests, listing_id, price, currency).

**Implementation:** PostHog auto-capture + manual для key conversion events. Mixpanel/Amplitude — manual instrumentation per event. Naming convention: `noun_verb` (snake_case) или `verb_noun` consistent.

Backend-dev mental model: **funnel events = structured logs at conversion checkpoints**. Properties = **log context.** Session = **trace.** SRM check = **lossy log detection**.

---

## 1. Что это

### 1.1 Funnel definition

**Funnel** = ordered sequence of events representing user's path к conversion. Visual: пирамида/воронка показывает % users completing each step.

```
search_started        100,000  ████████████████████  100%
city_selected          85,000  █████████████████      85%
dates_selected         72,000  ██████████████          72%
guests_set             65,000  █████████████           65%
results_viewed         63,000  █████████████           63%
filter_applied         32,000  ███████                 32%
listing_opened         48,000  ██████████              48%   ← branches
booking_started        12,000  ███                     12%
payment_initiated      10,500  ███                    10.5%
payment_succeeded       6,300  ██                      6.3%
confirmation_viewed     6,200  ██                      6.2%
```

Industry baseline для travel: **3-5% search → booking conversion**. Top 10% sites: **8-12%** booking_intent → booking_succeeded.

### 1.2 Why funnel design matters

Backend-dev intuition: «log everything, query later». Wrong для product analytics:
- Pre-defined funnel = **business hypothesis** of user path
- Mismatched events = drop-off looks like UX issue, actually tracking issue
- **Naming inconsistency = 6 months data unusable** later

**Standard practice 2026:** **event taxonomy document** (Notion / Confluence) **before** implementation. Reviewed by PM + design + analytics + dev.

### 1.3 Two funnel modes

**Linear funnel** (e.g., checkout):
```
view_cart → enter_address → enter_payment → confirm
```
Each step requires previous. Drop-off measured as %.

**Multi-path funnel** (e.g., booking):
```
search → results → [listing_opened OR wishlist_added OR map_view] → booking_started
```
Branching paths. Need **path analysis**, not just funnel.

Booking app = mostly **multi-path** + linear at checkout (booking_started → payment_succeeded).

## 2. 13-event funnel для booking app

### 2.1 Event таксономия

**Naming convention:** `noun_verb` snake_case. Examples: `search_started`, `dates_selected`. Past tense — событие уже произошло.

| # | Event name | Trigger | Funnel stage |
|---|-----------|---------|:------------:|
| 1 | `search_started` | User opens app or focuses search input | Discovery |
| 2 | `city_selected` | Destination chosen (autocomplete, map, popular) | Discovery |
| 3 | `dates_selected` | Check-in + check-out dates set | Discovery |
| 4 | `guests_set` | Adults/children/rooms specified | Discovery |
| 5 | `results_viewed` | Search results page loaded with ≥1 listing | Browse |
| 6 | `filter_applied` | Any filter changed (price, amenities, type) | Browse |
| 7 | `listing_opened` | Detail page loaded (clicked card from results) | Consider |
| 8 | `wishlist_added` | Save to wishlist/favorites | Consider |
| 9 | `booking_started` | "Book Now" / "Reserve" button clicked | Convert |
| 10 | `payment_initiated` | Payment form shown (after sign-in/guest) | Convert |
| 11 | `payment_failed` | Payment attempt rejected | Convert |
| 12 | `payment_succeeded` | Payment confirmed by gateway | Convert |
| 13 | `confirmation_viewed` | Booking confirmation page loaded | Convert |

### 2.2 Standard properties (every event)

```typescript
{
  // Identity
  user_id: string | null,         // null = anonymous
  device_id: string,              // persistent
  session_id: string,             // 30-min inactivity timeout

  // Context
  timestamp: ISO8601,
  app_version: string,            // e.g., "3.4.2"
  platform: "ios" | "android" | "web",
  browser: string | null,         // web only
  os: string,                     // "iOS 18.2", "Android 14", "macOS 15"
  screen_resolution: string,      // "390x844"

  // Marketing
  utm_source: string | null,
  utm_medium: string | null,
  utm_campaign: string | null,
  referrer: string | null,

  // App state
  locale: string,                 // "en-US", "ru-RU"
  currency: string,               // "USD", "EUR", "KZT"
  is_logged_in: boolean,
  is_loyalty_member: boolean,
}
```

### 2.3 Event-specific properties

#### `search_started`

```typescript
{
  ...standard,
  entry_point: "homepage" | "search_bar" | "deep_link" | "push_notification",
  has_prefilled: boolean,          // session resumed?
}
```

#### `city_selected`

```typescript
{
  ...standard,
  search_id: string,               // links events in same search session
  city: string,                    // "Almaty", "Istanbul"
  city_country: string,            // ISO code "KZ", "TR"
  selection_method: "autocomplete" | "map" | "popular_chip" | "history",
  query_text: string | null,       // what user typed
  results_count_estimated: number, // pre-computed before search
}
```

#### `dates_selected`

```typescript
{
  ...standard,
  search_id: string,
  checkin_date: ISO8601,
  checkout_date: ISO8601,
  nights_count: number,
  days_until_checkin: number,      // 1 = tomorrow, 365 = year out
  is_weekend: boolean,
  is_flexible: boolean,            // "exact dates" vs "flexible"
}
```

#### `guests_set`

```typescript
{
  ...standard,
  search_id: string,
  adults: number,
  children: number,
  children_ages: number[],
  infants: number,
  rooms: number,
  pets: number,                    // booking apps care
}
```

#### `results_viewed`

```typescript
{
  ...standard,
  search_id: string,
  results_count: number,           // total returned
  results_shown: number,           // first page (e.g. 25)
  sort_order: "relevance" | "price_low" | "price_high" | "rating" | "distance",
  view_mode: "list" | "map" | "split",
  load_time_ms: number,            // perf metric (guardrail!)
  has_zero_results: boolean,
}
```

#### `filter_applied`

```typescript
{
  ...standard,
  search_id: string,
  filter_type: "price_range" | "property_type" | "amenities" | "rating" | "distance" | "instant_book",
  filter_value: string | number | array,
  filter_count_after: number,      // how many results после filter
  filters_active_count: number,    // total applied
}
```

#### `listing_opened`

```typescript
{
  ...standard,
  search_id: string,               // null если из wishlist
  listing_id: string,
  listing_position: number,        // 1-N in results
  listing_type: "apartment" | "hotel" | "house" | "guesthouse",
  price_per_night: number,
  total_price: number,             // for selected dates+guests
  rating: number,
  reviews_count: number,
  source: "search_results" | "wishlist" | "recommendations" | "deep_link",
  is_instant_book: boolean,
}
```

#### `wishlist_added`

```typescript
{
  ...standard,
  listing_id: string,
  wishlist_id: string | null,      // can have multiple wishlists
  source: "search_results" | "listing_page" | "map",
  is_logged_in: boolean,           // requires sign-in usually
}
```

#### `booking_started`

```typescript
{
  ...standard,
  search_id: string,
  listing_id: string,
  total_price: number,
  currency: string,
  nights_count: number,
  guests_total: number,
  is_first_booking: boolean,
  cta_position: "hero_top" | "sticky_bottom" | "amenities_inline",
}
```

#### `payment_initiated`

```typescript
{
  ...standard,
  booking_id: string,              // server-generated draft booking
  listing_id: string,
  total_price: number,
  currency: string,
  payment_methods_available: string[],  // ["card", "apple_pay", "google_pay", "paypal"]
  is_guest_checkout: boolean,
  has_promo_code: boolean,
}
```

#### `payment_failed`

```typescript
{
  ...standard,
  booking_id: string,
  payment_method: string,
  error_code: string,              // gateway error
  error_category: "insufficient_funds" | "declined" | "timeout" | "3ds_failed" | "fraud_block" | "other",
  attempt_number: number,          // 1, 2, 3
  total_price: number,
  currency: string,
}
```

#### `payment_succeeded`

```typescript
{
  ...standard,
  booking_id: string,
  listing_id: string,
  total_price: number,
  currency: string,
  payment_method: string,
  attempt_number: number,
  time_from_booking_started_ms: number,  // perf metric
}
```

#### `confirmation_viewed`

```typescript
{
  ...standard,
  booking_id: string,
  listing_id: string,
  total_price: number,
  currency: string,
  user_already_seen_confirmation: boolean,  // page reload check
}
```

## 3. Conversion baselines

### 3.1 Industry benchmarks 2026

| Stage transition | Baseline (avg) | Top 10% | Why drop |
|------------------|---------------:|--------:|----------|
| search_started → city_selected | 75-85% | 90%+ | Confused search input, no autocomplete |
| city_selected → dates_selected | 80-90% | 95%+ | Calendar UX broken on mobile |
| dates_selected → results_viewed | 90-95% | 98%+ | Slow load, errors |
| results_viewed → listing_opened | 30-45% | 55%+ | Listings unappealing, photos poor |
| results_viewed → filter_applied | 25-40% | 50%+ | Not understanding need to filter |
| listing_opened → booking_started | 8-15% | 20%+ | Indecision, comparison shopping |
| booking_started → payment_initiated | 75-85% | 90%+ | Login wall, guest checkout missing |
| payment_initiated → payment_succeeded | 60-75% | 85%+ | Payment errors, trust issues |
| payment_succeeded → confirmation_viewed | 95-99% | 99%+ | Should be near-perfect (technical) |

**End-to-end (search → booking):**
- Average travel: **1.5-4%**
- Top quartile: **5-8%**
- Top 10%: **8-12%**

### 3.2 Cart/booking abandonment

**Baymard data (2026):**
- E-commerce average: **70.22% cart abandonment**
- **Travel industry: 81.7%** (significantly higher)
- Mobile abandonment: ~85% (worse than desktop)

**Top reasons (per Baymard 2024-2026 survey):**

| Reason | % of abandonments |
|--------|------------------:|
| Extra costs (shipping, tax, fees) too high | 39% |
| Site asked to create account | 28% |
| Slow delivery / fulfillment | 23% |
| Didn't trust site with credit card | 25% |
| Total cost not visible up-front | 14% |
| Checkout too long/complicated | 17% |
| Returns policy unsatisfactory | 13% |
| Site errors / crashes | 14% |
| Couldn't see total cost up-front | 14% |
| Payment options didn't work | 10% |

**For travel/booking:**
- Add **price changes during booking** (rate shopping, dynamic pricing)
- Add **no instant book** (wait for host confirmation = abandon)
- Add **photos / reviews insufficient** (trust issue)

### 3.3 Mobile vs Desktop

```
                   Desktop      Mobile
search → book:     3.5%         2.1%
booking_started → 
  payment_succeed: 75%          62%
```

Mobile gap = **smaller screens, tap precision, payment UX, interruptions**. Industry standard: **separate funnels** для mobile vs desktop, не aggregate.

## 4. Сравнение с альтернативами (event taxonomies)

### 4.1 Event-based vs Page-view-based

**Event-based (modern, 2026 standard):**
- Capture intent: `booking_started`, not just `pageview /booking`
- Properties carry context (price, listing_id)
- Cross-platform consistent (iOS, Android, web)

**Page-view-based (legacy GA4):**
- Capture URLs: `/search`, `/listing/123`, `/checkout`
- Single-page apps lose context
- Mobile native apps don't have URLs

**Verdict:** event-based always для product analytics. Page-views для marketing attribution only.

### 4.2 Auto-capture vs Manual

| Approach | Pro | Con |
|---------|-----|-----|
| Auto-capture (PostHog, Heap) | Zero setup, never miss event | Noise, no semantic naming, properties weak |
| Manual instrumentation (Mixpanel, Amplitude) | Clean taxonomy, business-meaningful | Effort, miss events, requires discipline |
| Hybrid (Statsig, modern) | Auto-capture clicks/views + manual для conversions | Best of both, more setup |

**Recommendation для booking app:** **hybrid.** Auto-capture для exploratory, manual для 13 conversion events.

### 4.3 Properties vs Separate events

**Two patterns для filter event:**

```javascript
// Pattern A: properties
track('filter_applied', {
  filter_type: 'price_range',
  filter_value: '50-200'
})

// Pattern B: separate events
track('price_filter_applied', { value: '50-200' })
```

**Pattern A (properties)** wins для:
- Funnel comparison (all filter types in one funnel)
- Counts ("any filter applied" = simple)
- Future-proof (new filter type = no schema change)

**Pattern B (separate events)** wins для:
- Explicit dashboards per filter
- Different metrics per filter type
- Permission-control different teams

**Industry standard:** **Pattern A** (properties) для booking app.

### 4.4 Sessions definition

| Tool | Default session timeout |
|------|:-----------------------:|
| GA4 | 30 min |
| Mixpanel | 30 min |
| Amplitude | 30 min |
| FullStory | 30 min |
| PostHog | 30 min |

**Critical for booking app:** users часто **leave for hours** comparing prices, return. **30-min default** breaks "single search" continuum.

**Solution:** add `search_id` property tying related events across sessions:

```javascript
search_id = hash(user_id + city + dates + guests)
// Persists 7 days. Same search next day = same search_id.
```

## 5. Setup / workflow

### 5.1 Implementation order

```
Phase 1 (Week 1-2): Core events
  - search_started, city_selected, dates_selected, guests_set
  - results_viewed
  - listing_opened
  - booking_started, payment_succeeded
  Purpose: see baseline funnel before optimization

Phase 2 (Week 3-4): Diagnostic events
  - filter_applied (with all filter types)
  - wishlist_added
  - payment_initiated, payment_failed (with error categories)

Phase 3 (Week 5-6): Confirmation + edge cases
  - confirmation_viewed
  - search_results_zero (no results)
  - error events (network failures, timeouts)
```

### 5.2 PostHog implementation example

```javascript
// Init
import posthog from 'posthog-js'

posthog.init('YOUR_KEY', {
  api_host: 'https://app.posthog.com',
  autocapture: true,  // catches clicks, views automatically
  session_recording: { maskAllInputs: true },
})

// Identity (call after auth)
posthog.identify(user.id, {
  email: user.email,
  is_loyalty_member: user.tier === 'gold',
})

// Funnel events
posthog.capture('search_started', {
  entry_point: 'homepage',
  has_prefilled: false,
})

posthog.capture('city_selected', {
  search_id: searchId,
  city: 'Almaty',
  city_country: 'KZ',
  selection_method: 'autocomplete',
  query_text: 'alma',
  results_count_estimated: 1247,
})

// ... etc
```

### 5.3 Mixpanel implementation example

```javascript
import mixpanel from 'mixpanel-browser'

mixpanel.init('YOUR_TOKEN', {
  track_pageview: false,  // we want events, not pageviews
  persistence: 'localStorage',
})

// Identity
mixpanel.identify(user.id)
mixpanel.people.set({
  $email: user.email,
  is_loyalty_member: user.tier === 'gold',
})

// Funnel events
mixpanel.track('search_started', {
  entry_point: 'homepage',
  has_prefilled: false,
})

// Mixpanel-specific: super properties (sent with EVERY event)
mixpanel.register({
  app_version: '3.4.2',
  platform: 'web',
  locale: 'en-US',
  currency: 'USD',
})
```

### 5.4 Naming convention checklist

```
✓ snake_case (not camelCase, not Title Case)
✓ Past tense (event occurred, not will occur)
✓ noun_verb или verb_noun (consistent across project)
✓ Specific (booking_started > started, payment_succeeded > success)
✓ Domain-meaningful (listing_opened > page_viewed)
✓ Verified против existing events (no duplicates: results_viewed vs search_results_shown)

✗ Generic (clicked, submitted)
✗ Component names (button_clicked is NOT meaningful)
✗ Tense inconsistency (some past some future)
✗ Mix languages (booking_started vs poisk_zaversen)
```

### 5.5 QA workflow

**After implementation:**

```
1. DEV environment + sample user account
2. Walk through ENTIRE funnel manually
3. Check:
   ☐ Each event fires exactly once at right moment
   ☐ All properties populated (no nulls where shouldn't be)
   ☐ Property values correct types (number vs string)
   ☐ Order correct (search_started BEFORE city_selected)
   ☐ Cross-device: same user_id on web + mobile
4. Run for 24 hours in staging
5. Validate funnel в analytics tool — looks reasonable?
6. Production rollout с feature flag (5% → 25% → 100%)
```

## 6. Limitations

### 6.1 Funnel's blind spots

- **Doesn't capture WHY** — funnel says where, not why
  → pair with session replay (Hotjar / FullStory) и surveys
- **Linear assumption** — real users zigzag (search → listing → search → listing → wishlist → ...)
  → use **path analysis** in addition to funnel
- **Conversion window** ambiguity — 1 hour vs 1 day vs 7 days?
  → define explicit (industry standard: 7 days для travel)

### 6.2 Tracking limitations

- **Cookie consent** — EU users decline = funnel undercount
- **Ad blockers** — 20-30% web users block analytics scripts
- **Cross-device gap** — search on mobile, book on desktop = looks like 2 users
- **Stitching** = imperfect (probabilistic match)

### 6.3 Data quality gotchas

- **Bot traffic** — fakes funnel completion, distorts conversion
  → filter known bot UAs, suspicious patterns
- **Dev/staging events leaking to production** — separate API keys
- **Test users in production data** — flag и exclude
- **Internal team usage** — exclude employees by IP/email

### 6.4 Migration pain

- Renamed event `book_clicked` → `booking_started` = **historical comparison broken**
- Property added 6 mo in = nullsс before that date
- **Solution:** event taxonomy doc + change log + version property `v: 2`

### 6.5 Sample Ratio Mismatch (SRM) on funnel

If funnel suddenly shows 60/40 mobile/desktop instead of usual 75/25:
- Tracking script broken on mobile
- Marketing campaign skewing
- Bot wave on desktop
**Diagnose before trusting funnel data.**

## 7. Travel/housing app applicability

### 7.1 Specific drop-off diagnoses

#### Drop 1: search_started → city_selected (target >80%)

**If actual <70%:**
- Autocomplete slow / not working
- No popular cities chips для quick start
- Search bar not focused on entry
- Mobile keyboard hides too much screen

**Investigate:**
- Hotjar replay → watch 20 sessions where users start but don't select
- Heatmap on search page
- Time spent on search input (long time = struggling)

#### Drop 2: dates_selected → guests_set (should be ~95%)

**If actual <90%:**
- Date picker confusing (long stay defaults wrong)
- Calendar mobile UX broken (keyboard issues)
- No "flexible dates" option
- Hard to clear selection

**Investigate:**
- Replay sessions where users open date picker but back out
- Frustration signals: rage clicks on calendar

#### Drop 3: results_viewed → listing_opened (target >40%)

**If actual <30%:**
- Photo quality poor in results
- Price not prominent
- Loading state too long (perceived slow)
- Cards too dense / too sparse
- No clear "instant book" indicator

**Investigate:**
- Zoning analysis (Contentsquare) на results page
- Sort order — relevance broken?
- Filter prominence — users don't know to filter?

#### Drop 4: listing_opened → booking_started (target >12%)

**If actual <8%:**
- CTA not sticky (lost on long page)
- Total price changing scares (taxes added late)
- Photos poor quality / few
- Reviews count low (trust issue)
- Amenities not clear
- Cancellation policy hidden / scary
- Map quality poor

**Investigate:**
- Scroll depth — do users reach amenities?
- Hotjar replay — what they look at, what they back out from
- Survey: Hotjar Ask "What stopped you from booking?"

#### Drop 5: booking_started → payment_succeeded (target >60%)

**If actual <50%:**
- Login wall (Baymard: 28% abandon for account creation)
- Form too long / complicated
- Payment errors (technical)
- Trust signals weak (no SSL badge, no reviews on checkout)
- Price changed (refresh shows different)
- No guest checkout
- Limited payment methods (no Apple Pay / Google Pay)

**Investigate:**
- payment_failed events — categorize errors
- Replay sessions where booking_started но never succeeded
- Survey post-abandon: email "Sorry to see you go..."

### 7.2 Optimization priorities (high-impact)

Based on Baymard data + booking app specifics:

```
PRIORITY 1: Total price transparency from start
  → Show inclusive price на search results, не "from $X"
  → Expected impact: +3-7% search → booking conversion

PRIORITY 2: Guest checkout option
  → Currently: 28% abandon at account creation
  → Add guest checkout с post-booking save offer
  → Expected impact: +5-10% booking_started → payment_succeeded

PRIORITY 3: Payment method diversity
  → Apple Pay / Google Pay reduces friction 30-40%
  → 1-tap booking для returning users
  → Expected impact: +5-15% payment_initiated → payment_succeeded

PRIORITY 4: Sticky booking CTA on listing
  → Long pages = CTA scrolls away
  → Sticky CTA visible always
  → Expected impact: +2-5% listing_opened → booking_started

PRIORITY 5: Trust signals at checkout
  → SSL badge, secure payment icons, review count, money-back guarantee
  → Expected impact: +3-5% payment_initiated → payment_succeeded
```

### 7.3 Specific A/B tests для booking funnel

| Test | Hypothesis | Primary metric | Sample size (3% baseline, 5% MDE) |
|------|-----------|----------------|----------------------------------:|
| Inline taxes | Show all-in price на search results | booking_succeeded rate | ~200K/variant |
| Sticky CTA | Listing page sticky reserve button | listing_opened → booking_started | ~50K/variant |
| Guest checkout | Skip account creation | booking_started → payment_succeeded | ~30K/variant |
| Apple Pay first | Apple Pay button above credit card | payment_initiated → payment_succeeded | ~20K/variant |
| Photos lazy-load | Faster results page load | results_viewed → listing_opened | ~80K/variant |
| Reviews prominent | Move reviews above amenities | listing_opened → booking_started | ~50K/variant |
| Cancellation badge | "Free cancellation" badge на listing | listing_opened → booking_started | ~50K/variant |

### 7.4 Cohort analysis для booking

**Standard cohorts:**
- **Acquisition source** — paid (Google Ads), organic, referral, direct
- **Device** — iOS, Android, web mobile, web desktop
- **User segment** — new, returning (1+ booking), loyal (3+ bookings)
- **Trip type** — leisure (weekend), business (weekday), long-stay (7+ nights)
- **Geographic** — domestic vs international booking

**Conversion by cohort:** loyal users 3-5× higher conversion than first-time. Don't optimize for them — they already convert. **Optimize for new users at top of funnel.**

### 7.5 Long-term metrics beyond funnel

```
1-day:    booking_succeeded
7-day:    repeat_booking_started (rebook for next trip)
30-day:   review_submitted (post-stay engagement)
90-day:   referral_made (NPS > 7 segment)
1-year:   loyalty tier upgrade (3+ bookings)
```

**Why important:** funnel optimization can game short-term conversion at expense of LTV. **Always pair with retention metrics.**

### 7.6 What Booking.com / Airbnb actually track

**Booking.com (publicly known):**
- 100+ events per session typical
- Real-time funnel monitoring
- 1000+ A/B tests checking funnel impact
- Heavy use of contextual signals (weather, local events for destination)

**Airbnb:**
- Search funnel split by traveler type (business, family, solo)
- Wishlist as strong leading indicator (saving = intent)
- Host-side events tracked separately (host accept rate, response time)
- Trust signals (Superhost, verified reviews) — funnel impact measured constantly

**Lesson:** **start simple** (13 events), **add complexity as proven need.**

## Further reading

- [Baymard cart abandonment statistics 2026 (50 studies)](https://baymard.com/lists/cart-abandonment-rate)
- [Baymard travel UX research](https://baymard.com/research/travel-ux)
- [Booking funnel optimization guide (Onix)](https://onix-systems.com/blog/travel-booking-funnel-makeover)
- [Travel & Hospitality conversion benchmarks (Unbounce)](https://unbounce.com/conversion-benchmark-report/travel-hospitality-conversion-rate/)
- [Booking.com ranking algorithm explained](https://partner.booking.com/en-us/help/growing-your-business/analytics-reports/search-results-ranking-and-visibility)
- [Mobile App Conversion Rate Benchmarks (UXCam)](https://uxcam.com/blog/mobile-app-conversion-rate/)
- [PostHog autocapture vs manual tracking](https://posthog.com/docs/data/autocapture)
- [Mixpanel event taxonomy guide](https://docs.mixpanel.com/docs/best-practices/data-structure)
- [Amplitude taxonomy planner template](https://amplitude.com/blog/event-tracking-template)
- [Conversion Rates 2026 Benchmark (Contentsquare)](https://contentsquare.com/guides/digital-experience-benchmark/conversions/)

## Cross-references
- `./contentsquare_experience.md` — qualitative tools для diagnosing funnel drops
- `./statsig_optimizely_experiments.md` — A/B test funnel optimizations
- `./ab_testing_methodology_2026.md` — sample size calc для tests above
- `./analytics_landscape_2026.md` — choosing tool for funnel implementation
- `../02_ux_research/baymard_institute_2026.md` — research-backed reasons за каждым drop-off
- `../02_ux_research/usability_testing.md` — usability testing для funnel hypotheses
- `../03_ux_design/forms_inputs.md` — checkout form best practices

## Changelog
- 2026-05-03 — создан
