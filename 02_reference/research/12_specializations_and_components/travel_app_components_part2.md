# Travel App Components — Part 2

## TL;DR

7 more critical components: review block (rating + breakdown), host badge (verified/superhost), payment summary (line items + fees), cancellation policy block (free/strict/moderate), empty state, error state, loading skeleton. Continuation of Part 1. Эти компоненты обрабатывают edge cases (no data, errors, async loading) — без них product выглядит «brittle». В travel apps особенно critical: payment trust, cancellation clarity = bookings; empty states = retention; error states = customer support load reduction.

---

## 1. Review Block

**Назначение:** present aggregated reviews + breakdown by category. Combines social proof + decision support.

### Visual specs

**Header:**
- Total rating (large, e.g. ★ 4.92, font 24-32dp)
- Review count link («127 reviews»)
- Aggregate label («Wonderful» — Booking style; «Guest favorite» — Airbnb)

**Category breakdown:**
- 5-7 категории (Cleanliness, Accuracy, Communication, etc)
- Bar visualization для each (relative to 5.0)
- Numeric value right-aligned

**Individual review:**
- Reviewer avatar + name + location (optional)
- Date of stay
- Trip type (couple, family, business, etc)
- Body text (truncated с «Show more»)
- Photos (если applicable)
- Helpful votes
- Owner response (if applicable)

### Anatomy

```
┌──────────────────────────────────────────┐
│ ★ 4.92                Reviews (127)      │
│ Guest favorite                           │
├──────────────────────────────────────────┤
│ Cleanliness     ████████ 4.95            │
│ Accuracy        ████████ 4.93            │
│ Check-in        ████████ 4.97            │
│ Communication   ████████ 5.00            │
│ Location        ████████ 4.85            │
│ Value           ████████ 4.88            │
├──────────────────────────────────────────┤
│ [👤] Sarah, March 2026                   │
│       Stayed with family · 5 days        │
│ "Amazing place, the host was so..."      │
│       Show more                          │
│       👍 12                               │
└──────────────────────────────────────────┘
```

### States

| State | Visual | Behavior |
|-------|--------|----------|
| Default | All reviews + breakdown | Browsing |
| No reviews yet | Empty state CTA «Be the first to review» | New listing |
| 1-3 reviews | Show all без «Show more» | Insufficient social proof, may add disclaimer |
| 4+ reviews | First 3 shown, «Show all N» link | Standard |
| Filter applied | Subset shown | E.g. «Filter: Family stays» |
| Loading | Skeleton bars + skeleton review cards | Pre-data |
| Translated review | «Translated from Spanish» badge + toggle | Multilingual support |

### A11y considerations

- Bar visualization not solely color/length — pair с numeric value (5.0)
- `aria-label="Cleanliness rating: 4.95 out of 5"` на каждом баре
- Star icon + numeric: `aria-label="4.92 stars out of 5 from 127 reviews"`
- Avatar `alt="Sarah's profile picture"`
- Date format: ISO standard для screen reader («March 2026»)
- Trip type as `<dl>` semantic (definition list)
- Review body — `<blockquote>` semantic
- «Show more» / «Show all» — full button labels («Show all 127 reviews»)
- Owner response separated semantically (e.g. `<aside>`)

### Code example

```tsx
type Review = {
  reviewer: { name: string; avatar: string };
  date: string;
  tripType: string;
  body: string;
  helpfulVotes: number;
  photos?: string[];
  ownerResponse?: { text: string; date: string };
};

type ReviewBlockProps = {
  totalRating: number;
  reviewCount: number;
  badge?: string;
  categories: Array<{ name: string; rating: number }>;
  reviews: Review[];
};

export function ReviewBlock({
  totalRating, reviewCount, badge, categories, reviews
}: ReviewBlockProps) {
  return (
    <section aria-label="Reviews">
      <header>
        <h2 className="text-2xl font-semibold">
          ★ {totalRating.toFixed(2)}
        </h2>
        <p className="text-sm">
          <a href="#all-reviews">Reviews ({reviewCount})</a>
        </p>
        {badge && <span className="badge">{badge}</span>}
      </header>

      <dl className="grid grid-cols-2 gap-3 mt-4">
        {categories.map((cat) => (
          <div key={cat.name} className="flex items-center gap-2">
            <dt className="flex-1 text-sm">{cat.name}</dt>
            <div
              className="flex-1 h-1 bg-neutral-200 rounded-full"
              role="progressbar"
              aria-label={`${cat.name} rating: ${cat.rating} out of 5`}
              aria-valuenow={cat.rating}
              aria-valuemin={0}
              aria-valuemax={5}
            >
              <div
                className="h-1 bg-neutral-900 rounded-full"
                style={{ width: `${(cat.rating / 5) * 100}%` }}
              />
            </div>
            <dd className="text-sm font-medium">{cat.rating.toFixed(2)}</dd>
          </div>
        ))}
      </dl>

      <div className="mt-6 space-y-6">
        {reviews.slice(0, 3).map((r, i) => <ReviewCard key={i} {...r} />)}
      </div>

      {reviews.length > 3 && (
        <button className="mt-4 underline">
          Show all {reviews.length} reviews
        </button>
      )}
    </section>
  );
}
```

### Variations across apps

| App | Rating scale | Breakdown categories | Sort options |
|-----|-------------|----------------------|--------------|
| Airbnb | ★ 0-5 (decimal) | 6 (Cleanliness, Accuracy, Check-in, Communication, Location, Value) | Most relevant, Recent, Highest, Lowest |
| Booking.com | 0-10 numeric («Wonderful 8.7») | 7 (Staff, Facilities, Cleanliness, Comfort, Value, Location, Wi-Fi) | Most relevant, Recent, Score |
| Tripadvisor | 5 green bubbles | None (just topic filters) | Most recent, Highest, Lowest |
| Vrbo | ★ 0-5 | 5 (Cleanliness, Accuracy, Communication, Location, Value) | Recent, Highest, Lowest |
| Expedia | 0-10 numeric | 6 (Comfort, Cleanliness, Service, Value, Property cond, Room cond) | Most relevant, Recent |

---

## 2. Host Badge

**Назначение:** convey host trustworthiness + status. Combination of credentials (verified ID), behavior (response rate), and tier (superhost).

### Visual specs

**Verified ID badge:**
- Small icon (checkmark in shield)
- Color: brand or green
- Pairs with text «Identity verified» or just icon

**Superhost / Premier host badge:**
- Distinctive shape (e.g. medallion, wreath)
- Color: brand (Airbnb pink/red, Booking blue)
- Often paired с label: «Superhost», «Premier Host»

**Response stats badge:**
- Icon (clock, message bubble)
- Stat: «Responds within an hour», «100% response rate»

**Combo (host card):**
- Avatar (large, 80dp)
- Name + tier badge inline
- Stats listed below (Years hosting, Verified, Response rate)
- «Read more» CTA для bio

### Anatomy

```
┌─────────────────────────────────────┐
│ [Avatar 80dp]   Maria 🏆 Superhost  │
│                 5 years hosting     │
│                 Verified ID ✓       │
│                 100% response rate  │
│                 Responds in <1h     │
│                                     │
│                 [Contact host]      │
└─────────────────────────────────────┘
```

### States

| State | Visual | Notes |
|-------|--------|-------|
| Standard host | No badge, just stats | Default |
| Verified host | ✓ checkmark | ID verified |
| Superhost / Premier | Distinct badge + label | Earned tier |
| New host | «New» badge или «Hosting since 2026» | Without negative connotation |
| Co-hosts shown | Multiple avatars overlapping | Property managed by team |
| Unresponsive (rare display) | «Slow to respond» — but most apps hide negatives | Avoid public shaming |

### A11y considerations

- Badges always paired с text labels, никогда icon-only
- `aria-label="Maria, Superhost, 5 years hosting, identity verified"`
- Avatar: alt text descriptive, не «User photo»
- Stats as `<dl>` (definition list)
- Badge color not sole signal — text labels included
- Distinguish co-hosts visually + screen reader

### Code example

```tsx
type Host = {
  name: string;
  avatar: string;
  isSuperhost: boolean;
  isVerified: boolean;
  yearsHosting: number;
  responseRate: number;
  responseTime: string;
};

export function HostBadge({ host }: { host: Host }) {
  return (
    <article className="flex gap-4 p-4 border rounded-xl">
      <img
        src={host.avatar}
        alt={`${host.name}'s profile picture`}
        className="w-20 h-20 rounded-full object-cover"
      />
      <div>
        <h3 className="text-lg font-semibold flex items-center gap-2">
          {host.name}
          {host.isSuperhost && (
            <span
              className="text-xs px-2 py-0.5 bg-rose-100 text-rose-700 rounded-full"
              aria-label="Superhost"
            >
              🏆 Superhost
            </span>
          )}
        </h3>
        <dl className="mt-2 text-sm space-y-1">
          <div className="flex gap-2">
            <dt className="text-neutral-500">Hosting</dt>
            <dd>{host.yearsHosting} years</dd>
          </div>
          {host.isVerified && (
            <div className="flex items-center gap-2">
              <span aria-hidden="true">✓</span>
              <span>Identity verified</span>
            </div>
          )}
          <div className="flex gap-2">
            <dt className="text-neutral-500">Response rate</dt>
            <dd>{host.responseRate}%</dd>
          </div>
          <div className="flex gap-2">
            <dt className="text-neutral-500">Responds in</dt>
            <dd>{host.responseTime}</dd>
          </div>
        </dl>
      </div>
    </article>
  );
}
```

### Variations

| App | Tier name | Criteria (illustrative) |
|-----|-----------|-------------------------|
| Airbnb | Superhost | 4.8+ rating, 10+ stays/yr, <1% cancel, 90% response |
| Booking.com | Genius Level (guest, not host) | Tier 1: 5 stays, Tier 2: 15, Tier 3: 30 |
| Vrbo | Premier Host | 4.3+ rating, low cancel, fast response |
| Tripadvisor | Travelers' Choice (property) | Top 10% based on reviews |

---

## 3. Payment Summary

**Назначение:** transparent breakdown of charges. Critical для trust + conversion. Common pre-checkout review.

### Visual specs

**Layout: table-like (label left, value right):**
- Each line item на отдельной строке
- Indent для sub-items (e.g. taxes под subtotal)
- Subtotal divider (1dp horizontal line)
- Total bold, larger font

**Padding:**
- 12dp vertical between items
- 16dp before/after subtotal divider
- 24dp before total

### Anatomy

```
┌─────────────────────────────────────┐
│ Price details                       │
├─────────────────────────────────────┤
│ $230 × 5 nights              $1,150 │
│ Long stay discount             -$57 │
│ Cleaning fee                    $75 │
│ Service fee                    $145 │
│ ─────────────────────────────────── │
│ Subtotal                     $1,313 │
│ Occupancy taxes & fees          $89 │
│ ─────────────────────────────────── │
│ Total (USD)                  $1,402 │
└─────────────────────────────────────┘
```

### States

| State | Visual | Notes |
|-------|--------|-------|
| Default | All lines visible | Pre-checkout review |
| Pricing change | Animated update + brief highlight | After date / guest change |
| Currency conversion | «$1,402 USD ≈ €1,310 EUR» | International users |
| Discount applied | Strikethrough original + new + savings | Promo code or member discount |
| Loading | Skeleton bars | Async price fetch |
| Error | «Unable to calculate price, retry» | Backend failure |
| Split payment | Show «Pay $700 now, $702 later» | Klarna / Affirm style |

### A11y considerations

- Use `<table>` semantic OR `<dl>` (definition list — preferred for short pairs)
- Numeric values: `aria-label="1,402 US dollars"` on total
- Discount: `aria-label="Long stay discount: 57 dollars off"`
- Strikethrough: `<s>` semantic + screen reader announces «previously»
- Total emphasis: `<strong>` + visual weight
- Currency conversion: footnote with `<aside>` semantic, marked with reference (е.g. *)
- Don't auto-update on focus events — use polite announcements

### Code example

```tsx
type LineItem = {
  label: string;
  value: number;
  isDiscount?: boolean;
  description?: string;
};

type PaymentSummaryProps = {
  items: LineItem[];
  subtotal: number;
  taxes: number;
  total: number;
  currency: string;
};

export function PaymentSummary({
  items, subtotal, taxes, total, currency
}: PaymentSummaryProps) {
  const fmt = new Intl.NumberFormat('en-US', {
    style: 'currency',
    currency,
    maximumFractionDigits: 0,
  });

  return (
    <section aria-label="Price details" className="border rounded-xl p-4">
      <h3 className="font-semibold text-lg mb-3">Price details</h3>
      <dl className="space-y-2">
        {items.map((item, i) => (
          <div key={i} className="flex justify-between">
            <dt>{item.label}</dt>
            <dd className={item.isDiscount ? 'text-emerald-600' : ''}>
              {item.isDiscount && '−'}
              {fmt.format(Math.abs(item.value))}
            </dd>
          </div>
        ))}
      </dl>
      <hr className="my-3 border-neutral-200" />
      <dl className="space-y-2">
        <div className="flex justify-between">
          <dt>Subtotal</dt>
          <dd>{fmt.format(subtotal)}</dd>
        </div>
        <div className="flex justify-between">
          <dt>Occupancy taxes & fees</dt>
          <dd>{fmt.format(taxes)}</dd>
        </div>
      </dl>
      <hr className="my-3 border-neutral-200" />
      <dl>
        <div className="flex justify-between font-semibold text-lg">
          <dt>Total ({currency})</dt>
          <dd aria-label={`Total ${total} ${currency}`}>
            {fmt.format(total)}
          </dd>
        </div>
      </dl>
    </section>
  );
}
```

### Variations across apps

| App | Style | Notable |
|-----|-------|---------|
| Airbnb | Clean, hover info icons explain each fee | Service fee «What's this?» tooltip |
| Booking.com | Includes «Pay at property» vs «Pay now» comparison | Tax inclusive markers |
| Hopper | Color emphasis on savings | Price Freeze line item ($30 deposit) |
| Vrbo | Breakdown for refundable deposit (security) | Refundable damage deposit visible |
| Expedia | Bundle savings line «Saved $124» | Multi-item bundles itemized |

---

## 4. Cancellation Policy Block

**Назначение:** clearly communicate refund rules. Major decision factor for booker. Trust signal.

### Visual specs

**Layout:**
- Header: «Cancellation policy» + tier name
- Visual indicator (icon or color tier)
- Plain English explainer
- Timeline visualization (optional, but helpful)
- «Read more» CTA для full terms

**Tier indicators:**
- **Free cancellation** — Green icon (shield), labeled «Free cancellation until [date]»
- **Moderate** — Yellow / amber icon, «Free until [date], then 50% refund»
- **Strict** — Red icon, «Non-refundable» or «50% refund only if cancelled X days before»
- **Long-term** — Special tier для stays >28 nights

### Anatomy

```
┌─────────────────────────────────────────┐
│ ✓ Free cancellation                     │
│   Cancel before May 14 for full refund. │
│                                         │
│ Now ────|────|────|────|──── Trip start │
│        May 14: Full refund deadline     │
│                                         │
│ After May 14:                           │
│ • 50% refund if cancelled before May 18 │
│ • No refund after May 18                │
│                                         │
│ [Read full policy]                      │
└─────────────────────────────────────────┘
```

### States

| State | Visual | Notes |
|-------|--------|-------|
| Free cancel available | Green check + date | Most relaxed |
| Moderate | Yellow | Mid-tier |
| Strict | Red | High commitment |
| Long-term | Different (28+ nights) | Special rules |
| Cancelled (in trips) | Strikethrough trip + refund status | Post-cancel state |
| Expired free window | «Free cancellation deadline passed» | Cancel still possible с partial refund |

### A11y considerations

- Color tier paired с icon + text label, not color alone
- Timeline visualization should have text summary (deadline dates)
- Read full policy — opens modal/page with explicit «back to booking» path
- Date formats clear (avoid ambiguous «5/14»)
- Use `<aria-live="polite">` если policy changes based on dates
- Headings semantic structure (`<h3>` for section)

### Code example

```tsx
type CancellationTier = 'free' | 'moderate' | 'strict';

type CancellationPolicyProps = {
  tier: CancellationTier;
  freeCancelUntil?: Date;
  partialRefundUntil?: Date;
  description: string;
};

const tierConfig = {
  free:     { icon: '✓', color: 'emerald', label: 'Free cancellation' },
  moderate: { icon: '◐', color: 'amber',   label: 'Moderate' },
  strict:   { icon: '✕', color: 'rose',    label: 'Strict' },
};

export function CancellationPolicy({
  tier, freeCancelUntil, partialRefundUntil, description
}: CancellationPolicyProps) {
  const cfg = tierConfig[tier];
  return (
    <section aria-label="Cancellation policy">
      <header className="flex items-center gap-2">
        <span
          className={`text-${cfg.color}-600 text-xl`}
          aria-hidden="true"
        >
          {cfg.icon}
        </span>
        <h3 className={`font-semibold text-${cfg.color}-700`}>
          {cfg.label}
        </h3>
      </header>
      <p className="mt-2 text-sm">{description}</p>
      {freeCancelUntil && (
        <p className="mt-1 text-sm text-neutral-600">
          Cancel before {freeCancelUntil.toLocaleDateString()} for full refund.
        </p>
      )}
      <button className="mt-3 text-sm underline">
        Read full policy
      </button>
    </section>
  );
}
```

### Variations across apps

| App | Default tier | Visualization |
|-----|--------------|---------------|
| Airbnb | Per-listing host choice (Flexible / Moderate / Strict / Long-term) | Color tier + plain English |
| Booking.com | Per-rate (free vs non-refundable, sometimes both available) | Badge on rate row |
| Vrbo | Per-listing | Plain text policy |
| Expedia | Per-rate | Side-by-side compare on rate selection |
| Hopper | Free 24h cancel default + Hopper-specific protections | Bold callout |

---

## 5. Empty State

**Назначение:** helpful UI when no data to display. Critical для retention — user must understand «why empty» + «what to do».

### Common scenarios

1. **No search results** («No properties match your filters»)
2. **No wishlists** («Save your favorite places»)
3. **No trips** («Where to next?»)
4. **No reviews** («Be the first to review»)
5. **No messages** («Your inbox is empty»)
6. **No recent searches** («Start exploring»)

### Visual specs

**Layout (centered):**
- Illustration or icon (large, 80-120dp)
- Headline (16-20dp semibold)
- Body description (14-16dp regular, 1-2 sentences)
- Primary CTA button
- Secondary action link (optional)

**Container:**
- Min height: 320dp (mobile), 480dp (desktop) для presence
- Padding: 32dp around
- Background: subtle (white или very light grey)

### Anatomy

```
┌───────────────────────────────────┐
│                                   │
│             [🔍 illustration]      │
│                                   │
│        No properties found        │
│                                   │
│   Try adjusting your filters or   │
│   exploring nearby destinations.  │
│                                   │
│        [ Reset filters ]          │
│                                   │
│        Browse popular places      │
│                                   │
└───────────────────────────────────┘
```

### States

Each empty state should align с **why the state happened**:

| Scenario | Tone | CTA |
|----------|------|-----|
| No results from filter | Helpful, suggest action | «Reset filters» |
| First-time wishlist | Inviting, exploratory | «Start exploring» |
| Cleared own data | Neutral | «Browse» |
| Geographic restriction | Informative | «Change location» |
| No history (new user) | Welcoming | «Take a tour» |

### A11y considerations

- Illustration: `alt=""` (decorative) — text должно tell the story
- Headline: semantic `<h2>` или `<h3>` based on context
- CTA: descriptive label («Reset filters», not «Click here»)
- Don't rely on illustration to convey meaning
- Focus management: when state appears, move focus to headline (с `tabindex="-1"` + JS focus)
- Animations subtle, respect `prefers-reduced-motion`

### Code example

```tsx
type EmptyStateProps = {
  illustration?: ReactNode;
  title: string;
  description?: string;
  primaryAction?: { label: string; onClick: () => void };
  secondaryAction?: { label: string; onClick: () => void };
};

export function EmptyState({
  illustration, title, description, primaryAction, secondaryAction
}: EmptyStateProps) {
  return (
    <div
      role="status"
      aria-live="polite"
      className="flex flex-col items-center text-center py-16 px-8"
    >
      {illustration && (
        <div aria-hidden="true" className="w-32 h-32 mb-6">
          {illustration}
        </div>
      )}
      <h2 className="text-xl font-semibold mb-2">{title}</h2>
      {description && (
        <p className="text-neutral-600 max-w-sm mb-6">{description}</p>
      )}
      {primaryAction && (
        <button
          onClick={primaryAction.onClick}
          className="px-6 py-3 bg-rose-500 text-white rounded-lg font-medium"
        >
          {primaryAction.label}
        </button>
      )}
      {secondaryAction && (
        <button
          onClick={secondaryAction.onClick}
          className="mt-3 text-sm underline"
        >
          {secondaryAction.label}
        </button>
      )}
    </div>
  );
}
```

---

## 6. Error State

**Назначение:** communicate failures gracefully. Reduce frustration. Provide recovery path.

### Common scenarios

1. **Network error** («No internet connection»)
2. **Payment failed** («Your card was declined»)
3. **Validation error** («Email is invalid»)
4. **Server error** («Something went wrong on our end»)
5. **Permission denied** («You don't have access»)
6. **Booking unavailable** («Sorry, this property just got booked»)
7. **Session expired** («Please log in again»)

### Visual specs

**Inline error (form field):**
- Color: red/rose, 12dp text
- Icon (optional): warning triangle
- Position: below the field, не above

**Error banner (page-level):**
- Full-width, top of content
- Background: light red/rose
- Border-left: 4dp solid red
- Icon + message + dismiss «×»

**Full-page error (catastrophic):**
- Centered illustration
- Headline («Something went wrong»)
- Description (what happened, what user can do)
- Primary CTA («Try again»)
- Secondary («Contact support»)

### Anatomy (full-page)

```
┌──────────────────────────────────┐
│                                  │
│        [😕 illustration]          │
│                                  │
│      Something went wrong         │
│                                  │
│   We couldn't load this page.    │
│   Check your connection and try  │
│   again.                         │
│                                  │
│         [ Try again ]            │
│                                  │
│       Contact support            │
│                                  │
└──────────────────────────────────┘
```

### States

| State | Visual | Recovery action |
|-------|--------|-----------------|
| Network error | Banner или full page | Retry button |
| Validation (inline) | Red text below field | User corrects |
| Payment declined | Modal с specific reason | Try other card |
| Booking unavailable | In-context message | Browse alternatives |
| Session expired | Modal redirect to login | Re-login |
| Server 500 | Generic «Something went wrong» | Retry, then support |
| Rate-limited | «Too many requests, wait X seconds» | Wait + retry |

### Tone guidelines

- **Don't blame user** для system errors («Our servers had an issue» vs «You did something wrong»)
- **Be specific** when possible («Your card was declined: insufficient funds» > «Payment failed»)
- **Offer recovery** — never dead-end
- **Avoid jargon** («HTTP 500» — never. «Server error» — neutral. «We're working on it» — best)
- **Apologize** для preventable errors («We're sorry, please try again»)

### A11y considerations

- Inline errors: `aria-invalid="true"` на field, `aria-describedby` linking to error text
- Error region: `role="alert"` для immediate screen reader announcement
- Color paired с icon + text — not color alone
- Form errors: focus jumps to first error на submit
- Live regions for async errors (`aria-live="assertive"` for critical)
- Recovery button always keyboard accessible

### Code example (inline form error)

```tsx
type FormFieldProps = {
  label: string;
  value: string;
  onChange: (v: string) => void;
  error?: string;
};

export function FormField({ label, value, onChange, error }: FormFieldProps) {
  const id = useId();
  const errorId = `${id}-error`;

  return (
    <div>
      <label htmlFor={id} className="block text-sm font-medium mb-1">
        {label}
      </label>
      <input
        id={id}
        type="text"
        value={value}
        onChange={(e) => onChange(e.target.value)}
        aria-invalid={!!error}
        aria-describedby={error ? errorId : undefined}
        className={`
          w-full px-3 py-2 border rounded-lg
          ${error ? 'border-rose-500' : 'border-neutral-300'}
        `}
      />
      {error && (
        <p
          id={errorId}
          role="alert"
          className="text-sm text-rose-600 mt-1 flex items-center gap-1"
        >
          <span aria-hidden="true">⚠</span>
          {error}
        </p>
      )}
    </div>
  );
}
```

---

## 7. Loading Skeleton

**Назначение:** indicate async loading с placeholder approximating final layout. Better than spinner для perceived performance + reduces layout shift (CLS).

### When to use skeleton vs spinner vs progress

| Loading type | Best UI |
|-------------|---------|
| < 1 second | Nothing (or instant content) |
| 1-3 seconds | Skeleton (структуру угадывают) |
| 3-10 seconds | Skeleton + progress bar (если known duration) |
| Indeterminate, > 10 sec | Loading screen с message |
| Form submission | Spinner на button + disable form |

### Visual specs

**Skeleton bar:**
- Background: light grey (#E5E5E5)
- Animation: shimmer (linear gradient moving) or pulse
- Animation duration: 1.5s loop
- Border-radius: matches final element (rounded if photo, square if text)

**Common skeleton shapes:**
- Photo placeholder: full card width × aspect ratio
- Text line: 100% width × 14dp height
- Title line: 70% width × 18dp height
- Avatar: circle 40dp
- Button: rectangle 120dp × 40dp

### Anatomy (listing card skeleton)

```
┌───────────────────────────┐
│ ░░░░░░░░░░░░░░░░░░░░░░░  │  ← photo placeholder
│ ░░░░░░░░░░░░░░░░░░░░░░░  │
│ ░░░░░░░░░░░░░░░░░░░░░░░  │
├───────────────────────────┤
│ ░░░░░░░░░░░░░  ░░░░░     │  ← title + rating
│ ░░░░░░░░░░░               │  ← subtitle
│ ░░░░░░░░░░                │  ← price
└───────────────────────────┘
```

### States

| State | Visual | Behavior |
|-------|--------|----------|
| Default skeleton | Shimmer/pulse animation | Awaiting data |
| Pulse delayed | Don't show until 200ms (avoid flash for fast loads) | UX courtesy |
| Failed | Replace with error state | Network/server failure |
| Partial | Some loaded, some still skeleton | Streaming responses |
| Success | Replace с real content (fade-in) | Completion |

### A11y considerations

- Skeleton screens **MUST be marked** as loading: `role="status"` `aria-label="Loading content"` `aria-live="polite"`
- Don't rely на animation alone — screen readers won't see shimmer
- After load: announce «Content loaded» (or specific: «5 properties loaded»)
- Pause shimmer on `prefers-reduced-motion: reduce`

### Code example

```tsx
export function CardSkeleton() {
  return (
    <article
      role="status"
      aria-label="Loading property card"
      className="animate-pulse"
    >
      <div className="bg-neutral-200 aspect-[16/10] rounded-xl mb-3" />
      <div className="space-y-2">
        <div className="flex justify-between">
          <div className="h-4 bg-neutral-200 rounded w-2/3" />
          <div className="h-4 bg-neutral-200 rounded w-1/6" />
        </div>
        <div className="h-3 bg-neutral-200 rounded w-1/2" />
        <div className="h-3 bg-neutral-200 rounded w-1/3" />
      </div>
      <span className="sr-only">Loading...</span>
    </article>
  );
}
```

```css
@keyframes pulse {
  0%, 100% { opacity: 1; }
  50% { opacity: 0.5; }
}
.animate-pulse {
  animation: pulse 1.5s cubic-bezier(0.4, 0, 0.6, 1) infinite;
}

@media (prefers-reduced-motion: reduce) {
  .animate-pulse { animation: none; }
}
```

### Skeleton design principles

1. **Match real layout** — skeleton should approximate final content shape, не abstract block
2. **Variable widths** for text lines — looks more realistic (last line shorter)
3. **Don't overuse** — single card OK; whole page of skeletons = visual noise
4. **Delay short loads** — 200ms threshold avoids flash on fast networks
5. **Don't loop forever** — timeout to error state at 10 sec mark

### Variations across apps

| App | Skeleton style |
|-----|----------------|
| Airbnb | Subtle pulse, photo + text bars |
| Booking.com | Pulse, denser layout |
| Hopper | More playful (animated bunny при extended loads) |
| Vrbo | Standard skeleton |
| Tripadvisor | Loading shimmer + tagline («Searching reviews...») |

---

## Component completeness checklist

Для дизайн-системы capstone проекта — каждый компонент должен иметь:

- [ ] **Visual specs:** dimensions, padding, colors, typography
- [ ] **All states:** default, hover, pressed, disabled, loading, error, empty (где применимо)
- [ ] **A11y compliance:** ARIA roles, keyboard nav, screen reader labels, color contrast ≥4.5:1
- [ ] **Code example:** реальная implementation (React/Vue/Swift/Kotlin)
- [ ] **Variations across apps:** видеть как другие players solve same problem
- [ ] **Documentation:** when to use, when NOT to use, common mistakes
- [ ] **Figma component:** with variants, properties, slot support
- [ ] **Tested:** unit tests для logic, visual regression tests для UI

---

## Cross-references

- `./travel_app_components_part1.md` — Part 1 (listing card, map pin, price tag, date picker, guest selector, filter chip, amenity icon)
- `./airbnb_app_breakdown_2026.md` — Airbnb implementation context
- `./booking_com_app_breakdown_2026.md` — Booking.com implementation context
- `./agoda_expedia_vrbo_breakdown.md` — variations
- `./tripadvisor_hopper_breakdown.md` — niche players' takes
- `../05_design_systems/03_components.md` — общие component patterns (если файл есть)
- `../06_accessibility/01_wcag_basics.md` — WCAG 2.1 AA reference
- `../03_ux_design/06_states_loading_empty_error.md` — глубже про states (если файл есть)

## Changelog

- 2026-05-03 — создан как часть capstone research для travel/housing booking app (Part 2: 7 more components covering states + trust + payments)
