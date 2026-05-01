# _assets — visuals для case study

> Screenshots, GIFs, Loom links. Не Figma source files (.fig живут в `03_practice/` или Figma Community).

## Структура

```
_assets/
├── README.md               ← ты здесь
├── hero.png                ← главное визуальное превью (для index portfolio site)
├── screen_1.png            ← key screen 1
├── screen_2.png            ← key screen 2
├── ... (5-10 total)
├── before_after.png        ← composite if redesign case
├── interaction_1.gif       ← booking flow demo (≤5 MB)
├── interaction_2.gif       ← microinteraction
├── loom_thumbnail.png      ← preview для Loom embed
└── process_journey.png     ← optional: timeline / journey map
```

## File naming

- **kebab-case:** `booking-flow-demo.gif`, не `BookingFlowDemo.gif`
- **Numbered for order:** `screen_1.png`, `screen_2.png` (для последовательности в case study)
- **Descriptive:** `before-after.png`, не `image_001.png`

## Image quality requirements

- **Format:** PNG для UI screenshots, JPEG для photo-heavy, WebP если portfolio site supports
- **Compression:** TinyPNG / Squoosh — total <3 МБ per case study
- **Resolution:** 2x retina (e.g. 2880×1800 для desktop)
- **Aspect ratio consistent:** все screenshots либо 16:9, либо 9:19.5 (mobile), не mix
- **Padding:** 64-80px вокруг screenshots (breathing room)
- **Background:** solid color (white / dark / brand) — не messy desktop

## GIF requirements

- **Length:** 3-10 секунд (loop)
- **Size:** ≤5 МБ (используй [Gifski](https://gif.ski) для compression)
- **FPS:** 30 fps достаточно для UI motion
- **Resolution:** ≤1280px wide
- **Tools:** CleanShot X (Mac, $29 one-time), Kap (free), ScreenToGif (Windows)

## Loom video

- **Length:** 3-10 мин (capstone — 10 мин max)
- **Sound:** internal mic, минимум noise
- **Privacy:** "Anyone with link" (не "Workspace only")
- **Thumbnail:** custom upload (не default screenshot)

## Что НЕ класть

- Raw Figma `.fig` files (тяжёлые, неreadable. Figma Community link instead)
- Original camera RAW / 4K screen recordings (compress сначала)
- Source PSDs / Sketch files
- Personal data / real user data
- Content под NDA

---

## Cross-references

- [`../CASE_STUDY_TEMPLATE.md`](../CASE_STUDY_TEMPLATE.md) — где упоминать assets в тексте
- [`../PORTFOLIO_CHECKLIST.md`](../PORTFOLIO_CHECKLIST.md) — quality gates перед publish
