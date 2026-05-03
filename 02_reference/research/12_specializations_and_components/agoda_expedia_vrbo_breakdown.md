# Agoda · Expedia · Vrbo — Comparative UX Breakdown 2026

## TL;DR

Три OTA с разной нишей. **Agoda** — Asia-Pacific dominance, deals UX (yellow/red theme, «PointsMAX», loyalty fragmentation). **Expedia** — bundles (flight + hotel + car как primary product, OneKey loyalty across Hotels.com + Vrbo + Expedia). **Vrbo** — vacation rentals only (entire homes, no shared spaces), family-focused, лучшая фильтрация чем Airbnb но устаревший map. Что копировать: Agoda — bundle savings, deal-of-day urgency без fake scarcity; Expedia — total price upfront, OneKey unified loyalty; Vrbo — рассчитанный per-property pricing transparency, family-specific filters. Что не копировать: Agoda — coupon overload UX; Expedia — overwhelming verticals; Vrbo — outdated UI density.

---

## 1. Agoda — Asia-First OTA

### Positioning

Owned by Booking Holdings (с 2007), но operates separately. Asia-Pacific specialist — has direct contracts с smaller hotels в Tokyo, Bangkok, Seoul which Booking.com aggregates через wholesalers. Result: lower prices в Asia.

| Параметр | Значение (2026) |
|----------|-----------------|
| Properties | 4M+ globally, deepest в APAC |
| Founded | 2005 (acquired by Priceline / now Booking Holdings 2007) |
| HQ | Bangkok |
| Yellow/red brand | Signature deal-driven palette |
| Loyalty | AgodaCash + PointsMAX |
| iOS rating | 4.8 (1.5M reviews) |

### Search UX

**Homepage:** similar to Booking.com — search-first, all fields visible. Plus:
- Currency selector prominent (since users often book international)
- «AirAsia», «Cebu Pacific» partner banners (joint loyalty)

**Results page distinguishing features:**
- **«Deal-of-day» banner** — limited-time price drop, countdown timer (more truthful than Booking — actually expires)
- **«Family-friendly» filter** prominent (Asia family travel is huge market)
- **Free cancellation badge** + «Pay at hotel» combination — popular в emerging markets с low credit card penetration

### Listing card UX

```
┌────────────────────────────────────────────┐
│ [Photo carousel]                       [♥] │
│ ┌────────────────────────────────────────┐ │
│ │ Hotel Name              ★★★★            │ │
│ │ District, City                          │ │
│ │ ⭐ 8.5 Excellent (1,234 reviews)        │ │
│ │ 🏊 Pool · WiFi · Breakfast              │ │
│ │                                          │ │
│ │ ⏰ Deal ends in 4h 12m                   │ │  ← actual countdown
│ │ ~~$120~~  $89/night                     │ │  ← strikethrough
│ │ Save 26% · Hot deal                     │ │
│ │ + 250 PointsMAX                         │ │  ← loyalty earn
│ │                                          │ │
│ │ [See rooms]                              │ │
│ └────────────────────────────────────────┘ │
└────────────────────────────────────────────┘
```

**Distinguishing detail:** earn-points indicator inline. Most OTAs hide loyalty earn в checkout — Agoda surfaces it на каждой карточке.

### PointsMAX (loyalty fragmentation)

**Unique feature:** Agoda не имеет own loyalty program — users earn points в **partner programs**: airline miles (Asia Miles, KrisFlyer, GarudaMiles), bank rewards, AgodaCash.

**UX impact:** filter «Earn miles for [my program]» common search pattern. Cards показывают points для **selected program** (configurable в profile).

**Trade-off:** flexibility great для frequent flyers, но complex для casual users (не понимают что Asia Miles ≠ AgodaCash).

### Deal UX (Agoda's signature)

| Type | Visual | Honesty |
|------|--------|---------|
| «Hot deal» | Red badge, % off | True — limited time |
| «Insider deal» | Yellow badge | Member-only price |
| «Last minute deal» | Orange | Property-specific drops |
| «Mobile-only price» | App icon | Real — encourage app install |

**Comparison to Booking.com fake urgency:** Agoda deals usually real timer-bound. «Hot deal ends in 4h 12m» — actually changes price after countdown. Это honesty differentiator.

### Что копировать from Agoda

1. **Loyalty earn surfaced inline** — не прятать в checkout
2. **Deal countdown timers с real expiry** — urgency без обмана
3. **Strikethrough pricing с % saved** — clear visual hierarchy
4. **Family-friendly filter prominence** — Asia family travel insight applies globally

### Что не копировать

1. **Coupon overload** — главная страница часто имеет 5+ banners (PointsMAX × airline 1, AgodaCash, mobile-only, weekend deal, app install). Cognitive overload.
2. **Currency switching mid-flow** — switching currency на checkout screen recalculates price slightly, vague rounding rules
3. **«Pay later» в multiple flavors** — confusing: Pay at hotel vs Pay later (Klarna) vs Pay deposit. Не consistent labeling.

---

## 2. Expedia — Bundles + OneKey

### Positioning

Owned by Expedia Group, который включает Hotels.com, Vrbo, Trivago, CheapTickets, Travelocity. **Bundles** — strategic moat: книгa flight + hotel together saves 20-30% (because hotels offer non-publishable «package rate» к OTA).

| Параметр | Значение (2026) |
|----------|-----------------|
| Brand portfolio | Expedia + Hotels.com + Vrbo (+ smaller) |
| Bundle products | Flight+Hotel, Flight+Car, Flight+Hotel+Car, Hotel+Car, Cruise+Flight |
| Rewards | OneKey (unified across portfolio brands, since 2024) |
| iOS rating | 4.8 (3.2M reviews) |
| Founded | 1996 (Microsoft Travel) |

### Bundle UX

**Trigger:** dedicated «Flight + Hotel» tab в search nav (не submenu).

**Flow:**
1. Search flights for dates → get list
2. Select flight → hotel results auto-populated (matched destination + dates)
3. Select hotel → bundled price shown vs individual
4. Add car (optional) → recalculate

**Key UX detail — savings shown prominently:**
```
Flight + Hotel total:    $1,247
Flight only:             $589
Hotel only:              $782
Total if booked separate: $1,371
You save:                 $124  (✓ green check)
```

**Trade-off:** great deal IF дates align AND hotel acceptable. Many users найdут что forced bundling reduces choice (фиксируешь даты под flights, потом hotel — limited).

### OneKey loyalty (unified)

**Pre-2024:** Expedia Rewards + Hotels.com Rewards + Vrbo Loyalty — все separate. Users frustrated, многие с stays на разных brands не earning anywhere.

**Post-2024 — OneKey:**
- Single account for all 3 brands
- OneKeyCash earned on every booking (~2% back)
- VIP tiers (Blue / Silver / Gold / Platinum)
- Status applies across brands (Gold от Expedia booking → Gold benefits на Vrbo)

**UX implementation:**
- Profile screen consolidated
- Earnings shown on each booking confirmation
- «Use your OneKeyCash» toggle на checkout (apply $X)

### Что копировать from Expedia

1. **Bundle savings shown explicitly** — calculation transparency builds trust
2. **OneKey unified loyalty** — если есть multiple products, force unified loyalty
3. **Total price upfront** — Expedia consistently shows tax-inclusive в search results (better than Airbnb pre-2025)
4. **«My Trips» across products** — flights + hotels + cars in single timeline

### Что не копировать

1. **Verticals overload в bottom nav** — 5+ tabs, плюс «Things to do», «Cruises» submerged. Hard to navigate.
2. **Bundle forced linearity** — once selected flight, hotel choices restricted к matching dates. Some implementations лучше show optional bundle without locking
3. **Cluttered hero** — homepage хочет промотать всё (deals, last-minute, member-only, bundles). Booking.com и Airbnb более restrained
4. **Member pricing visibility games** — некоторые prices видны только after login, что blocks discovery / SEO

---

## 3. Vrbo — Vacation Rentals Only

### Positioning

Owned by Expedia Group. **Niche:** entire homes only, no shared spaces, no hotels. Family vacation focus. Larger properties, longer stays (avg 6.5 nights vs Airbnb 3.5).

| Параметр | Значение (2026) |
|----------|-----------------|
| Listings | ~2M entire homes |
| Avg stay | 6.5 nights |
| Avg guests | 5.2 (vs Airbnb 2.8) |
| Demographics | 65% travelers 35-65, families |
| iOS rating | 4.8 (380k reviews) |
| Founded | 1995 (HomeAway acquired by Expedia 2015, rebranded Vrbo 2019) |

### Search UX

**Distinguishing features vs Airbnb:**
- «Number of bedrooms / bathrooms / sleeps» prominent in search filters
- «Pet-friendly» as top-level filter
- «Pool» / «Hot tub» — top-level filter (vacation amenity emphasis)
- No «room type» filter (everything entire home)

### Listing card

```
┌─────────────────────────────────────┐
│ [Photo carousel]              [♥]   │
│ Sleeps 8 · 4 BR · 3 BA              │
│ Beachfront Villa with Private Pool  │
│ Maui, Hawaii                        │
│ ★ 4.8 (45 reviews)                  │
│ 🏊 Pool · 🐾 Pet-friendly · 🅿️ Park │
│ $487 avg/night                      │
│ $3,409 total · taxes incl.          │
│ Free cancellation                   │
└─────────────────────────────────────┘
```

**Distinguishing detail:** «Sleeps 8 · 4BR · 3BA» **first line**, before title. For families planning, capacity > description. Different mental model than Airbnb (которая ставит title first).

### Filter sidebar (better than Airbnb)

Vrbo филтры более functional:
- **Property type:** house / cottage / villa / townhouse / cabin / chalet / mobile home (specific, not generic «entire home»)
- **Pool type:** none / private / shared / heated / saltwater
- **Hot tub:** yes/no
- **Outdoor area:** yard / patio / deck / balcony
- **View:** ocean / mountain / lake / city
- **Distance from beach** (slider)
- **Pet policy** detailed (cats? dogs? size limit?)
- **Adventure:** ski-in/out, fishing, golf nearby

**Why better:** Vrbo audience — vacation, not just travel. Filters target vacation-specific decisions.

### Listing detail page

**Anatomy distinguishing:**
- **Sleeping arrangements** — diagrammed bedrooms with bed counts (text + icon)
  ```
  Bedroom 1: King bed
  Bedroom 2: 2 Twin beds
  Bedroom 3: Queen + Twin
  Living: Sofa bed
  ```
- **Floor plan** (если provided by host)
- **Distance to amenities**: «5 min to beach», «10 min to grocery»
- **Property manager profile** (often a company, не individual host)
- **Reviews structured around family use:** «Was clean for kids», «WiFi worked for remote work», «BBQ functional»

### Map view (выглядит outdated)

Это Vrbo's weakness. Map UI стиль ~2018, не updated. Pin clustering basic, satellite view not supported, no neighborhood overlays. Compared to Airbnb's polished map — feels generation behind.

### Что копировать from Vrbo

1. **Capacity-first information architecture** — для vacation rentals «sleeps 8» > title
2. **Detailed property type taxonomy** — «cabin» ≠ «cottage» ≠ «chalet», и users care
3. **Filter specificity for use case** — pool type, distance to beach, pet size
4. **Sleeping arrangement diagrams** — bed type specificity helps families plan
5. **Family-oriented review structure** — prompt reviewers for «cleanliness for kids» etc

### Что не копировать

1. **Outdated map UI** — feels neglected
2. **Property manager genericness** — many listings managed by companies (e.g. «Sunshine Vacations» — anonymized, не people)
3. **Heavy text density** — listing detail pages text-heavy, photo-sparse compared to Airbnb
4. **Limited photo gallery UX** — basic swipe, no categorization (как Booking.com hotel)

---

## 4. Side-by-side comparison

| Feature | Airbnb | Booking.com | Agoda | Expedia | Vrbo |
|---------|--------|-------------|-------|---------|------|
| Inventory type | Homes + Exp + Services | Hotels + Apts | Hotels (APAC focus) | Flights + Hotels + Cars | Entire homes |
| Photo emphasis | Very high | Medium | Medium | Medium | Medium |
| Information density | Low | Very high | High | High | High |
| Loyalty | None (no program) | Genius | PointsMAX (partner) | OneKey (unified) | OneKey (unified) |
| Bundles | No | Limited | Some | Yes (core) | No |
| Free cancel | Per listing | Per rate | Per rate | Per rate | Per listing |
| Map quality | Excellent | Good | Good | Good | Outdated |
| Filter count | ~15 | 30+ | 25+ | 20+ | 25+ (vacation-specific) |
| Mobile UX feel | Lifestyle, premium | Functional | Deal-driven | Bundled | Family-friendly |
| Dark patterns | Some (price toggle) | Many (urgency, pre-checks) | Few (timers real) | Few | Few |

---

## 5. Pattern selection для capstone (travel/housing booking)

Если строишь свой travel/housing booking app — какие patterns брать?

### From Airbnb
- Photo-first listing cards (visual catalog)
- Progressive search disclosure (one question at a time для new users)
- Wishlist co-editing
- Lottie micro-interactions
- Map-list sync с «Search this area»

### From Booking.com
- Filter density + responsiveness (если product complex)
- Per-room booking table (если variable pricing per unit)
- Comprehensive confirmation emails
- Search-first homepage

### From Agoda
- Loyalty earn surfaced inline (если есть program)
- Real countdown timers (urgency без обмана)
- Strikethrough pricing с % saved

### From Expedia
- Total price upfront (transparency)
- Unified loyalty across products
- «My Trips» timeline view

### From Vrbo
- Capacity-first IA для homes
- Detailed property type taxonomy
- Use-case-specific filters
- Sleeping arrangement diagrams

### НЕ брать из любого
- Pre-checked add-ons (Booking)
- Confirm-shaming on cancel (Booking)
- «Icons» PR-driven categories (Airbnb)
- Service fee hidden by default (Airbnb)
- Currency switching recalculates differently (Agoda)
- Cluttered hero with 5 deal banners (Agoda)
- Bundle forced linearity (Expedia)

---

## 6. Дизайн-система влияние

| App | DS характеристика |
|-----|-------------------|
| Airbnb | DLS — clean, lots of whitespace, photo-driven, brand color Cherry red |
| Booking.com | Bui — dense, blue (#003580), info-rich, subtle illustrations |
| Agoda | Yellow/red — deal-vibe, Asian market preference for vibrant colors |
| Expedia | Modern blue + yellow accent, attempting to unify with Hotels.com (purple) and Vrbo (blue) under OneKey teal |
| Vrbo | Clean blue, family-friendly imagery, slightly outdated patterns |

---

## Further reading

- [Agoda vs Booking vs Expedia 2026 — Wise](https://wise.com/sg/blog/agoda-vs-booking) — neutral comparison
- [OTA Platform Guide 2026 — Shareuhack](https://www.shareuhack.com/en/posts/everything-you-need-to-know-about-ota) — comprehensive OTA breakdown
- [Frommers Best/Worst Hotel Booking Sites 2026](https://www.frommers.com/slideshows/819303-best-and-worst-hotel-booking-sites-for-2026/)
- [Vrbo vs Airbnb 2026 — Guesty](https://www.guesty.com/blog/airbnb-vs-vrbo-for-property-managers/)
- [Expedia OneKey official](https://www.expedia.com/onekey) — loyalty program details
- [Agoda PointsMAX](https://www.agoda.com/agoda-rewards) — partner program model
- [Booking Holdings annual report](https://www.bookingholdings.com/financial-information/) — owns Booking + Agoda + Priceline + Kayak
- [Expedia Group annual report](https://www.expediagroup.com/) — owns Expedia + Hotels.com + Vrbo + Trivago

## Cross-references

- `./airbnb_app_breakdown_2026.md` — detailed Airbnb breakdown
- `./booking_com_app_breakdown_2026.md` — detailed Booking.com
- `./tripadvisor_hopper_breakdown.md` — niche players
- `./travel_app_components_part1.md` — listing card variations across apps
- `./travel_app_components_part2.md` — payment summary, cancellation policies

## Changelog

- 2026-05-03 — создан как часть capstone research для travel/housing booking app
