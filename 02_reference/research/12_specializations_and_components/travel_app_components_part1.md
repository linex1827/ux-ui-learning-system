# Travel App Components — Part 1

## TL;DR

7 critical UI components для travel/booking app: listing card, map pin, price tag, date picker, guest selector, filter chip, amenity icon. Каждый имеет 4-6 states, accessibility considerations, code examples (React/Tailwind), и сравнение реализаций across Airbnb / Booking / Vrbo. Эти компоненты — атомные строительные блоки. Без них production-ready booking app не построить. Для capstone — взять как референс при создании дизайн-системы в Figma.

---

## 1. Listing Card

**Назначение:** primary data unit в search results. Encapsulates: визуальная привлекательность (photo) + фильтр-релевантная информация (price, rating, location) + action (save / view).

### Visual specs

**Mobile (default):**
- Width: full minus 16dp horizontal padding (typically 343dp на 375dp viewport)
- Aspect ratio: 1:1 (Airbnb 16:10 photo + text below) или 4:3 horizontal (Booking)
- Padding: 0 (photo bleeds edge-to-edge)
- Border radius: 12dp (Airbnb), 8dp (Booking) — different brand vibes
- Shadow: none default (cards rely on whitespace, not elevation)
- Photo aspect: 16:10 (Airbnb), 4:3 (Booking, Vrbo)
- Text region: 12dp internal padding

**Desktop (grid layout):**
- 4-column grid, gap 24dp (Airbnb)
- 1-column list, gap 16dp (Booking — text-heavy)
- 2-column grid (Vrbo)

### Anatomy

```
┌───────────────────────────────────┐
│ [Photo carousel 16:10]      [♥]   │  ← Save action top-right
│ [Badge top-left, optional]        │  ← e.g. "Guest favorite"
│                                   │
│ ●●●○○ (1/5)                       │  ← Carousel indicators
├───────────────────────────────────┤
│ Title, Location           ★ 4.92  │  ← Title + rating right-aligned
│ 8 guests · 3 bedrooms             │  ← Capacity (для homes)
│ $230/night · $1,150 total         │  ← Price (per-night and total)
└───────────────────────────────────┘
```

### States

| State | Visual change | Behavior |
|-------|--------------|----------|
| Default | Photo + text, white bg | Resting |
| Hover (web) | Subtle scale 1.01, shadow appears | Card slightly «lifts» |
| Pressed (mobile) | Scale 0.98, brief opacity 0.9 | Tactile feedback |
| Loading | Skeleton (grey shimmer) | Pre-data render |
| Sold out / unavailable | Grey overlay + «Unavailable» chip | Disabled but clickable for viewing |
| Saved (heart filled) | Red filled heart | After tap on heart |
| Selected (map context) | Blue border 2dp | When clicked on map pin |

### A11y considerations

- **Whole card focusable** (single tabstop, not separate elements)
- **Heart icon labeled:** `aria-label="Save to wishlist"` (or «Remove from wishlist» when saved)
- **Image alt:** descriptive, e.g. «Modern beachfront villa with pool» (not «Image 1»)
- **Price:** read as «230 dollars per night» (not just «230»)
- **Rating:** `aria-label="4.92 out of 5 stars based on 127 reviews"`
- **Badge:** if «Guest favorite», announce as such in screen reader
- **Color contrast:** title text ≥4.5:1, secondary text ≥3:1, even on photo overlays
- **Keyboard:** Enter to navigate to detail, Space to toggle save (или Cmd+S equivalent)
- **Reduced motion:** disable scale animations on `prefers-reduced-motion`

### Code example (React + Tailwind, simplified)

```tsx
type ListingCardProps = {
  photos: string[];
  title: string;
  location: string;
  rating: number;
  reviewCount: number;
  pricePerNight: number;
  totalPrice: number;
  isSaved: boolean;
  isFavorite?: boolean;
  onSave: () => void;
  onClick: () => void;
};

export function ListingCard({
  photos, title, location, rating, reviewCount,
  pricePerNight, totalPrice, isSaved, isFavorite, onSave, onClick
}: ListingCardProps) {
  return (
    <article
      className="flex flex-col cursor-pointer group"
      onClick={onClick}
      tabIndex={0}
      role="article"
    >
      <div className="relative aspect-[16/10] overflow-hidden rounded-xl">
        <img
          src={photos[0]}
          alt={`${title} in ${location}`}
          className="object-cover w-full h-full transition-transform group-hover:scale-[1.01]"
        />
        {isFavorite && (
          <span className="absolute top-3 left-3 bg-white px-2 py-1 rounded-full text-xs font-semibold">
            🏆 Guest favorite
          </span>
        )}
        <button
          onClick={(e) => { e.stopPropagation(); onSave(); }}
          className="absolute top-3 right-3 p-2"
          aria-label={isSaved ? 'Remove from wishlist' : 'Save to wishlist'}
          aria-pressed={isSaved}
        >
          <HeartIcon filled={isSaved} className="w-7 h-7 drop-shadow" />
        </button>
      </div>
      <div className="pt-3">
        <header className="flex justify-between gap-2">
          <h3 className="font-medium truncate">{title}, {location}</h3>
          <span className="flex items-center gap-1 shrink-0">
            <StarIcon className="w-3.5 h-3.5" />
            <span className="text-sm">{rating.toFixed(2)}</span>
          </span>
        </header>
        <p className="text-sm text-neutral-500">
          ${pricePerNight}/night · ${totalPrice} total
        </p>
      </div>
    </article>
  );
}
```

### Variations across Airbnb / Booking / Vrbo

| Aspect | Airbnb | Booking.com | Vrbo |
|--------|--------|-------------|------|
| Photo prominence | High (60% area) | Low-medium (40%) | Medium (50%) |
| Text density | 4-6 fields | 11+ fields | 7-9 fields |
| Aspect ratio | 16:10 portrait | 4:3 landscape (left-aligned photo) | 4:3 |
| Heart position | Top-right of photo | Top-right of photo | Top-right of photo |
| Badge usage | Sparse (Guest favorite) | Aggressive (deals, last room) | Moderate (free cancel, pet-friendly) |
| Price format | $230/night, $1,150 total | $89/night avg, taxes incl | $487/night avg, $3,409 total |
| Carousel | Yes (5 photos + 5+) | No (single photo, opens detail) | Yes |
| Hover behavior (web) | Subtle scale | Full card highlight | Subtle |

---

## 2. Map Pin

**Назначение:** location representation на map view. Encodes 2 dimensions: position (XY) + value (price / count).

### Visual specs

**Single pin (price-revealing — Airbnb style):**
- Shape: rounded oval / pill
- Size: 38×24dp (default), scales to 42×28dp on selection
- Background: white (default), black (selected)
- Border: 1dp #E0E0E0
- Shadow: small, 0 1px 2px rgba(0,0,0,0.1)
- Text: price value, font-size 13dp, font-weight 600
- Padding internal: 8dp horizontal, 4dp vertical

**Cluster pin (multiple listings):**
- Shape: circle
- Size: scales from 32dp (small cluster ~5) to 56dp (large cluster ~500+)
- Background: brand color (Airbnb red, Booking blue)
- Border: 2dp white
- Text: count value, white, font-weight 600

**Hover state (web):**
- Scale to 1.1×
- Show preview card overlay (above pin, anchored)
- Z-index increases (above other pins)

**Selected state (mobile):**
- Background changes to brand color (e.g. black for Airbnb)
- Text becomes white
- Other pins fade to 0.6 opacity (focus mode)

### States

| State | Visual | Behavior |
|-------|--------|----------|
| Default | White pill, price text | Resting |
| Hover (web) | Scale 1.1, preview card pop | Pre-selection feedback |
| Selected | Black bg, white text | Active in map+list sync |
| Visited | White pill, light grey text | Already viewed (Airbnb) |
| Cluster default | Coloured circle, white count | Multiple items |
| Cluster hover | Scale 1.1, expansion preview | Hint at zoom-in |

### A11y considerations

- Map pins **not natively keyboard accessible** in most map libraries. Need **fallback list view** for screen readers + keyboard
- ARIA: `role="button"` + `aria-label="Property at $230 per night, click to view"`
- Цветовое кодирование (если used) **never sole signal** — backup with text/icon
- Focus indicator на keyboard navigation (выраженный outline)
- Screen reader: announce «Map view, X properties» summary
- Альтернатива: «Switch to list view» CTA для screen reader users

### Code example (Mapbox GL JS, simplified)

```ts
const pinHtml = (price: number, isSelected: boolean) => `
  <div
    class="map-pin ${isSelected ? 'selected' : ''}"
    role="button"
    aria-label="Property at $${price} per night"
    tabindex="0"
  >
    $${price}
  </div>
`;

new mapboxgl.Marker({
  element: htmlToElement(pinHtml(listing.price, listing.id === selectedId))
})
  .setLngLat([listing.lng, listing.lat])
  .addTo(map);
```

```css
.map-pin {
  background: white;
  border: 1px solid #e0e0e0;
  border-radius: 999px;
  padding: 4px 8px;
  font-size: 13px;
  font-weight: 600;
  box-shadow: 0 1px 2px rgba(0,0,0,0.1);
  cursor: pointer;
  transition: transform 0.15s, background 0.15s;
}
.map-pin:hover { transform: scale(1.05); }
.map-pin.selected {
  background: #000;
  color: #fff;
  transform: scale(1.1);
}
```

### Variations across Airbnb / Booking / Hopper

| App | Pin style | Cluster strategy |
|-----|-----------|------------------|
| Airbnb | Price pill (white default, black selected) | Numbered cluster, average price tier |
| Booking.com | Price rectangle (white, blue selected, brand chains в brand colors) | Numbered cluster, blue circle |
| Hopper | Color-coded by deal tier (green/yellow/red) | Numbered, tiered colors |
| Vrbo | Price pill, simpler styling | Basic numbered cluster (outdated) |
| Tripadvisor | Bubble icon (rating) + price | Cluster numbered, green |

---

## 3. Price Tag

**Назначение:** show cost clearly, often с дополнительным context (was / now, breakdown, currency, qualifications).

### Visual specs

**Default (single price):**
- Font: 16-20dp depending on prominence
- Weight: 600 (semibold)
- Color: high-contrast (#1A1A1A on white)

**With strikethrough (deal/sale):**
- Original: smaller (13dp), grey (#666), `text-decoration: line-through`
- New: larger, brand color (red/green for «save», not just black) — but be careful с color (red = expense, see Hopper)

**Per-night vs total:**
- Per-night: «$230» (number) + «/night» (smaller, lighter)
- Total: «$1,150 total» (de-emphasized) или primary в EU (regulation)

**Breakdown (in checkout):**
- Label left, value right (table layout)
- Subtotal, fees, taxes separated
- Total bold, larger

### Anatomy variations

```
DEFAULT:           $230/night

WITH STRIKETHROUGH:
                   $300  $230/night
                  ↑grey  ↑bold red

BREAKDOWN:
$230 × 5 nights         $1,150
Cleaning fee            $75
Service fee             $145
Taxes                   $89
─────────────────────────────
Total before taxes      $1,459
```

### States

| State | Visual | Use case |
|-------|--------|----------|
| Default | Single price, primary color | Standard listing |
| Sale/deal | Strikethrough + new + % saved | Discount visible |
| Per-night focus | Large per-night, small total | Search results |
| Total focus | Large total, small per-night | Detail page sticky widget |
| Pending | Grey skeleton bar | Loading |
| Currency conversion | Asterisk + footnote | Multi-currency context |
| Sold out | Strikethrough total, no actionable price | Unavailable |

### A11y considerations

- **Currency must be readable:** use native HTML с currency code (`<span aria-label="230 US dollars per night">$230/night</span>`)
- **Strikethrough alone не accessible:** add `<s>` semantic + `aria-label="Was $300, now $230"`
- **Color signaling:** «cheap green» / «expensive red» — never sole signal. Pair с icon or text label
- **Decimal places:** show «$230.00» только если decimals matter. «$230» cleaner для search results
- **Currency conversion:** rounding can cause confusion. Always show «converted from $X USD» footnote

### Code example

```tsx
type PriceTagProps = {
  amount: number;
  currency: string; // ISO 4217 code
  per?: 'night' | 'total' | 'person';
  originalAmount?: number; // for strikethrough
  emphasis?: 'primary' | 'secondary';
};

export function PriceTag({
  amount, currency, per = 'night', originalAmount, emphasis = 'primary'
}: PriceTagProps) {
  const formatter = new Intl.NumberFormat('en-US', {
    style: 'currency',
    currency,
    maximumFractionDigits: 0
  });

  const formatted = formatter.format(amount);
  const formattedOriginal = originalAmount ? formatter.format(originalAmount) : null;

  return (
    <div className="flex items-baseline gap-2">
      {formattedOriginal && (
        <s
          className="text-sm text-neutral-500"
          aria-label={`Was ${formattedOriginal}`}
        >
          {formattedOriginal}
        </s>
      )}
      <span
        className={emphasis === 'primary'
          ? 'text-lg font-semibold'
          : 'text-base font-medium'
        }
      >
        {formatted}
      </span>
      {per && (
        <span className="text-sm text-neutral-600">
          /{per}
        </span>
      )}
    </div>
  );
}
```

### Variations across Airbnb / Booking / Hopper

| App | Default emphasis | Strikethrough usage | Currency conversion |
|-----|------------------|---------------------|---------------------|
| Airbnb | Per-night (toggle to total) | Rarely | Footnote "Total in your currency" |
| Booking.com | Per-night avg + «taxes incl.» | «Member price» strikethrough common | Auto-converts based on geo |
| Hopper | Color-coded inline | «Was $X» strikethrough | Default in user's currency |
| Vrbo | Per-night + total prominent | Rarely | Footnote |
| Expedia | Total prominent (since OneKey) | «Member savings» visible | Auto-converts |

---

## 4. Date Picker (range)

**Назначение:** select date range (start + end). Most complex component в travel UI — combines availability, pricing, validation, multi-month navigation.

### Visual specs

**Mobile (full-screen):**
- Vertical scrolling calendar
- 12 months visible (scroll loaded)
- Month header sticky
- Day grid 7 columns
- Each cell: 44×44dp minimum (touch target)
- Selected dates: brand color background
- Range fill: brand color при 0.2 opacity между start и end
- Disabled dates: greyed (#CCC), не interactive
- Today: subtle border ring

**Desktop (modal или inline):**
- 2 months side-by-side
- Navigate month с arrows
- Click start, click end
- Hover preview range fill (dynamic)

### Anatomy

```
April 2026

Mo Tu We Th Fr Sa Su
       1  2  3  4  5
 6  7  8  9 10 11 12
13 14 15 16 17 18 19
20 21 [22 23 24 25 26]   ← range selected
[27 28] 29 30           ← extends to next month
```

**With prices:**
```
Mo Tu We Th Fr Sa Su
       1   2   3   4   5
$120 $130 $110 $99 $189 $229
 6   7   8   9   10  11  12
$110 $120 $99 $89 $179 $219 $239
```

### States

| State | Visual | Behavior |
|-------|--------|----------|
| Default | Calendar visible, no selection | Awaiting input |
| Hover (date) | Subtle background fill | Pre-select feedback (web) |
| Start selected | Brand color circle | Awaiting end date |
| Range hover (web) | Faded brand color preview между start и cursor | Live preview |
| Range selected | Both ends solid, between filled | Full range |
| Disabled (past / unavailable) | Grey, strikethrough или just lighter | Not clickable |
| Today | Subtle ring border | Indicator |
| Min stay applies | Some dates greyed when start selected | E.g. min 3 nights |

### A11y considerations

- **Each date is button** with `aria-label="Saturday, April 22, 2026"`
- **Selected state:** `aria-pressed="true"` или `aria-selected="true"` (для grid pattern)
- **Range:** announce «From April 22 to April 26» on completion
- **Keyboard navigation:**
  - Arrow keys: ±1 day, ±7 days vertically
  - Page Up / Down: ±month
  - Home / End: start/end of week
  - Enter: select
  - Escape: dismiss picker
- **Screen reader month context:** announce «April 2026» when month changes
- **Disabled dates:** `aria-disabled="true"` + `tabindex="-1"` (skip in tab)
- **Min/max constraints:** announce «Minimum 3 nights, please select another end date»
- **Touch targets ≥44×44dp** (Apple HIG, Android Material)

### Code example (using react-day-picker, simplified)

```tsx
import { DayPicker, DateRange } from 'react-day-picker';

export function BookingCalendar({
  selected,
  onSelect,
  prices,
  unavailableDates,
  minNights = 1
}: {
  selected?: DateRange;
  onSelect: (range: DateRange | undefined) => void;
  prices: Record<string, number>;
  unavailableDates: Date[];
  minNights?: number;
}) {
  return (
    <DayPicker
      mode="range"
      selected={selected}
      onSelect={onSelect}
      disabled={[
        { before: new Date() },
        ...unavailableDates,
      ]}
      numberOfMonths={2}
      min={minNights}
      footer={selected?.to && (
        <p>
          From {selected.from?.toLocaleDateString()} to {selected.to.toLocaleDateString()}
        </p>
      )}
      modifiersClassNames={{
        selected: 'bg-rose-500 text-white',
        range_middle: 'bg-rose-100',
      }}
      formatters={{
        formatDay: (date) => {
          const key = date.toISOString().split('T')[0];
          const price = prices[key];
          return (
            <div>
              <span>{date.getDate()}</span>
              {price && <span className="text-xs">${price}</span>}
            </div>
          );
        }
      }}
    />
  );
}
```

### Variations across apps

| App | Mobile pattern | Desktop pattern | Price display |
|-----|----------------|-----------------|---------------|
| Airbnb | 12-month scroll | 2 months side-by-side modal | Optional toggle |
| Booking.com | 2 months scroll | 2 months inline expand | Per-property only |
| Hopper | 1 month + flat scroll | Color-coded calendar (signature) | Always with color tier |
| Vrbo | 2 months scroll | 2 months modal | Optional |
| Expedia | 2 months scroll | 2 months modal | Sometimes |

---

## 5. Guest Selector (Stepper)

**Назначение:** select number of guests across categories (adults, children, infants, pets). Common pattern: stepper for each category.

### Visual specs

**Per-category row:**
- Label left (e.g. «Adults»)
- Sublabel under label (e.g. «Ages 13+»)
- Stepper right: [-] [count] [+]
- Buttons 32×32dp, circular, border 1dp
- Disabled state: lighter (when min/max reached)

### Anatomy

```
┌─────────────────────────────────────┐
│ Adults              ─  2  ＋        │
│ Ages 13+                            │
├─────────────────────────────────────┤
│ Children            ─  0  ＋        │
│ Ages 2-12                           │
├─────────────────────────────────────┤
│ Infants             ─  0  ＋        │
│ Under 2                             │
├─────────────────────────────────────┤
│ Pets                ─  0  ＋        │
│ Bringing a service animal? Link    │
└─────────────────────────────────────┘
```

### States

| State | Visual | Behavior |
|-------|--------|----------|
| Default | Count = 0 or 1 | Awaiting interaction |
| Increment hover/press | Button highlight | +1 to category |
| Decrement when at 0 | Button disabled (greyed) | No action |
| Increment when at max | Button disabled, tooltip «Max 16 guests» | No action |
| Adult count = 0 | Special: «You need at least 1 adult» | Validation message |

### A11y considerations

- Each stepper category — role: `spinbutton` or wrapped controls
- Buttons: `aria-label="Add adult"` / `aria-label="Remove adult"`
- Count: `aria-live="polite"` so screen reader announces changes
- Min/max bounds: announce «Maximum guests reached» when blocked
- Numeric input: also allow direct typing on desktop
- Keyboard: Tab to button, Enter / Space to activate
- Don't use just +/- icons without text alternatives

### Code example

```tsx
type Stepper = {
  label: string;
  sublabel?: string;
  value: number;
  min?: number;
  max?: number;
  onChange: (n: number) => void;
};

export function GuestStepper({
  label, sublabel, value, min = 0, max = 16, onChange
}: Stepper) {
  const decrement = () => value > min && onChange(value - 1);
  const increment = () => value < max && onChange(value + 1);

  return (
    <div className="flex items-center justify-between py-3">
      <div>
        <div className="font-medium">{label}</div>
        {sublabel && <div className="text-sm text-neutral-500">{sublabel}</div>}
      </div>
      <div className="flex items-center gap-3">
        <button
          onClick={decrement}
          disabled={value === min}
          aria-label={`Decrease ${label.toLowerCase()}`}
          className="w-8 h-8 rounded-full border disabled:opacity-30"
        >
          −
        </button>
        <span
          className="w-8 text-center"
          aria-live="polite"
          aria-label={`${value} ${label.toLowerCase()}`}
        >
          {value}
        </span>
        <button
          onClick={increment}
          disabled={value === max}
          aria-label={`Increase ${label.toLowerCase()}`}
          className="w-8 h-8 rounded-full border disabled:opacity-30"
        >
          ＋
        </button>
      </div>
    </div>
  );
}
```

### Variations across apps

| App | Categories | Special handling |
|-----|-----------|------------------|
| Airbnb | Adults / Children / Infants / Pets | Pets has «service animal» disclaimer |
| Booking.com | Adults / Children + ages picker / Rooms | Children ages required if children > 0 |
| Vrbo | Adults / Children / Infants | No pets stepper (pet-friendly is filter) |
| Expedia | Adults / Children + ages | Multi-room booking commonplace |
| Hopper (flights) | Adults / Children + age tier / Infant on lap / Infant in seat | Airline-specific categories |

---

## 6. Filter Chip

**Назначение:** active filter representation. Removable, often with count of matching items. Allows quick deletion / refinement.

### Visual specs

**Default chip:**
- Pill shape, border-radius 999dp
- Background: white или transparent
- Border: 1dp #DDD
- Padding: 6dp vertical, 12dp horizontal
- Font: 14dp medium
- Optional «×» close icon on right (8dp, 4dp from text)

**Active (selected) chip:**
- Background: brand-light (e.g. light pink for Airbnb)
- Border: brand color
- Text: brand color or dark

**With count badge:**
- «Filters (3)» — count в parentheses or as separate badge
- Badge: 16dp circle, brand color background, white text

### Anatomy

```
[Wifi]  [Pool ×]  [Free cancel]  [Filters (3)]
default  active     default        with count
```

### States

| State | Visual | Behavior |
|-------|--------|----------|
| Inactive | White bg, grey border | Tap to apply filter |
| Active (selected) | Filled bg, dark border | Filter applied |
| Active с count | Active styling + (N) | Multiple sub-filters chosen |
| Hover (web) | Subtle border darker | Pre-tap |
| Disabled | Lighter, no border | E.g. no matching results |
| Removable (× on chip) | Show × icon | Tap × removes only this filter |
| Loading | Skeleton | Pre-data |

### A11y considerations

- Chip = `<button>` with `aria-pressed="true"` when active
- Removable variant: separate `<button>` для × inside, with `aria-label="Remove filter Pool"`
- Don't rely на color alone — active state should also have visual change (border, font weight)
- Keyboard: Tab focus, Enter/Space activate
- Screen reader announce «Filter Pool, active. Press to remove» / «Filter Wifi, inactive. Press to apply»

### Code example

```tsx
type FilterChipProps = {
  label: string;
  active?: boolean;
  count?: number;
  onClick: () => void;
  removable?: boolean;
  onRemove?: () => void;
};

export function FilterChip({
  label, active, count, onClick, removable, onRemove
}: FilterChipProps) {
  return (
    <button
      onClick={onClick}
      aria-pressed={active}
      className={`
        inline-flex items-center gap-1.5 px-3 py-1.5 rounded-full border text-sm
        transition-colors
        ${active
          ? 'bg-rose-50 border-rose-500 text-rose-700 font-medium'
          : 'bg-white border-neutral-300 text-neutral-700 hover:border-neutral-500'
        }
      `}
    >
      <span>{label}</span>
      {count !== undefined && count > 0 && (
        <span className="text-xs bg-rose-500 text-white px-1.5 py-0.5 rounded-full">
          {count}
        </span>
      )}
      {removable && active && (
        <button
          onClick={(e) => { e.stopPropagation(); onRemove?.(); }}
          aria-label={`Remove filter ${label}`}
          className="ml-1"
        >
          ×
        </button>
      )}
    </button>
  );
}
```

### Variations

| App | Style | Special |
|-----|-------|---------|
| Airbnb | Subtle, monochrome | «Type of place» chips toggle filter views |
| Booking.com | Blue active, dense | Sticky chip row at top, scroll horizontally |
| Vrbo | Blue active, less dense | More vacation-specific (pool, pet) |
| Hopper | Purple active, playful | Some chips are toggle-like (price prediction confidence level) |

---

## 7. Amenity Icon

**Назначение:** quick visual scan of property features (Wi-Fi, pool, kitchen, parking). Reduces text density, supports preattentive processing.

### Visual specs

**Default icon:**
- Size: 20-24dp (small lists), 32dp (detail page grids)
- Stroke: 1.5dp (line icons preferred over filled)
- Color: neutral (#1A1A1A или #4A4A4A)
- Spacing: 8dp gap to label text

**Icon + label (full):**
- Icon size 24dp
- Label below icon (или right) — 14dp regular
- Container: 60×80dp grid cell

### Anatomy (grid layout)

```
┌────────┐  ┌────────┐  ┌────────┐
│   📶   │  │   🏊   │  │   🚗   │
│  WiFi  │  │  Pool  │  │ Parking│
└────────┘  └────────┘  └────────┘
┌────────┐  ┌────────┐  ┌────────┐
│   🍳   │  │   🌬   │  │   🐾   │
│ Kitchen│  │  AC    │  │ Pets   │
└────────┘  └────────┘  └────────┘
```

### States

| State | Visual | Behavior |
|-------|--------|----------|
| Default | Icon + label, normal color | Listing |
| Available | Default | Item is included |
| Not available | Strikethrough icon или greyed | E.g. «No air conditioning» list |
| Highlighted | Brand color, slight scale | Filter match |
| Loading | Skeleton | Pre-data |

### A11y considerations

- **Icons need text labels:** never icon-only. Include both image + text
- **Decorative icons:** if icon paired with label, mark icon as decorative (`aria-hidden="true"`)
- **Stand-alone icons:** add `aria-label="Wi-Fi available"` или title attribute
- **Color contrast:** icon stroke ≥3:1 against background
- **Touch target:** if interactive, ≥44×44dp (whole cell)
- **Screen reader grid traversal:** group amenities в `<ul role="list">` semantic
- **«Not available» list** — separate section with prefix («No: AC, parking»), or use ✕ overlay icon

### Code example

```tsx
type Amenity = {
  icon: ReactNode; // SVG component
  label: string;
  available: boolean;
};

export function AmenityIcon({ icon, label, available }: Amenity) {
  return (
    <li
      className={`flex flex-col items-center gap-2 p-3 ${
        !available ? 'opacity-40' : ''
      }`}
    >
      <span aria-hidden="true" className="w-6 h-6">
        {icon}
      </span>
      <span className={`text-sm ${!available ? 'line-through' : ''}`}>
        {label}
      </span>
    </li>
  );
}

export function AmenityGrid({ amenities }: { amenities: Amenity[] }) {
  return (
    <ul
      role="list"
      className="grid grid-cols-3 gap-3"
      aria-label="Property amenities"
    >
      {amenities.map((a, i) => <AmenityIcon key={i} {...a} />)}
    </ul>
  );
}
```

### Icon library considerations

| Library | Pros | Cons |
|---------|------|------|
| Heroicons | Free, MIT, Tailwind-aligned | Generic — no Wi-Fi mesh, hot tub specifics |
| Lucide | Free, fork of Feather, extensive (1500+) | Light visual style, может не match brand |
| Phosphor | Free, multiple weights (regular, fill, bold) | Larger bundle |
| Font Awesome | Massive, but paid for full set | Bundle bloat |
| Custom SVG set | Brand-aligned | Time + maintenance |

**Recommendation:** Lucide или Phosphor для start. Custom for brand-defining moments.

### Variations across apps

| App | Icon style | Layout |
|-----|-----------|--------|
| Airbnb | Custom outline icons, 24dp | Horizontal list (small) + grid (detail) |
| Booking.com | Outline + filled mix, mostly icon-only | Compact list w/ tooltip |
| Vrbo | Filled icons, larger (28dp) | Grid emphasis на vacation amenities |
| Hopper | Custom playful icons | Inline в card |

---

## Cross-references

- `./airbnb_app_breakdown_2026.md` — Airbnb component реализации
- `./booking_com_app_breakdown_2026.md` — Booking.com dense card patterns
- `./agoda_expedia_vrbo_breakdown.md` — variations
- `./tripadvisor_hopper_breakdown.md` — Hopper color-coded calendar
- `./travel_app_components_part2.md` — review block, payment summary, states
- `../05_design_systems/03_components.md` — общие component patterns (если файл есть)
- `../06_accessibility/01_wcag_basics.md` — WCAG 2.1 AA reference
- `../12_specializations_and_components/mobile_ios_material.md` — iOS HIG / Material specs

## Changelog

- 2026-05-03 — создан как часть capstone research для travel/housing booking app (Part 1: 7 critical components)
