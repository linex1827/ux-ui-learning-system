# 04_pipeline — обработка 16 YouTube-видео

> Технический пайплайн транскрипции и извлечения knowledge base из 16 YouTube-видео по UX/UI с AI-инструментами. Реализация описана в [`../01_plan/PLAN.md`](../01_plan/PLAN.md).

## TL;DR

3-фазный pipeline:
- **Phase 0** — setup (10 мин): brew install, mlx-whisper, yt-dlp
- **Phase 1** — metadata + транскрипция (5 мин работы + 10-15 мин фон): yt-dlp + MLX-Whisper turbo
- **Phase 2** — KB extraction (1.5-2 ч): 16 транскриптов → Claude Opus 4.7 (1M ctx) → 5 кросс-KB файлов

**Не запускай преждевременно.** Pipeline нужен для weeks 3-10 LEARNING_PATH (когда видео встроены в учебный flow). Сейчас (если ты в weeks 1-2) — skip.

---

## Структура папки

```
04_pipeline/
├── README.md                     ← ты здесь
├── scripts/                      ← bash-скрипты для Phase 1
│   ├── README.md
│   ├── 01_fetch_metadata.sh      ← yt-dlp metadata 16 видео
│   ├── 02_batch_transcribe.sh    ← MLX-Whisper / GigaAM-v3
│   └── 03_verify_transcripts.sh  ← sanity check
├── prompts/                      ← Claude prompts для Phase 2
│   ├── README.md
│   ├── 10_per_video_card.md      ← per-video extraction prompt
│   └── 11_cross_kb_extraction.md ← cross-synthesis prompt
├── raw/                          ← данные (создаётся автоматически)
│   ├── README.md
│   ├── metadata.json             ← 16 records от yt-dlp
│   ├── metadata_summary.txt      ← human-readable
│   ├── <video_id>.mp3 × 16
│   ├── <video_id>.srt × 16       ← с word-level timestamps
│   └── <video_id>.txt × 16       ← плоский текст для grep
└── knowledge_base/               ← finalized KB
    ├── README.md
    ├── INDEX.md                  ← каталог + плотность + статус
    ├── CONCEPTS_ALL.md           ← ось 1: концепции / ментальные модели
    ├── EXPERT_OPINIONS_ALL.md    ← ось 2: цитаты экспертов
    ├── WORKFLOWS_ALL.md          ← ось 3: пошаговые процессы
    ├── PROMPTS_ALL.md            ← ось 4: дословные промпты
    ├── TOOLS_ALL.md              ← ось 5: инструменты
    └── summaries/
        ├── 00_priority_<slug>.md ← главное ru-видео
        └── 01..15_<slug>.md      ← остальные 15 видео
```

---

## Когда запускать

**Не сейчас, если:**
- Ты в weeks 1-4 LEARNING_PATH (visual fundamentals + typography/color)
- Ты не подписан на Claude Pro $20+ (нужен Opus 4.7 1M ctx для Phase 2)
- Mac не Apple Silicon (MLX-Whisper turbo — Apple-specific; на Intel/Linux замени на whisper.cpp)

**Запускай когда:**
- Готов к week 5+ — видео встроены в LEARNING_PATH с week 3 (но KB полезнее с 5)
- Подписан на Claude Pro/Max или Team ($20-100/мес)
- Есть Apple Silicon Mac (или эквивалент с GPU)
- Готов потратить 30 мин setup + 15 мин транскрипция + 1.5-2 ч на KB extraction

---

## Phase 0 — Setup

```bash
cd /Users/bekbolsun/Desktop/pet-projects/design/04_pipeline

# Tools
brew install ffmpeg yt-dlp jq
pip3 install -U mlx-whisper whisperx

# GigaAM-v3 для русского — устанавливается ТОЛЬКО если нужен ru транскрипт
# (по умолчанию приоритетное ru-видео `3mMPtWjlefM`)
# pip3 install transformers torch
# Подробнее: см. 01_plan/PLAN.md § 4
```

---

## Phase 1 — Метаданные + транскрипция

```bash
chmod +x scripts/*.sh
./scripts/01_fetch_metadata.sh

# Транскрипция (15 мин на M-series)
./scripts/02_batch_transcribe.sh

# Проверка
./scripts/03_verify_transcripts.sh
```

**Ожидание:** 16 файлов `.mp3` + `.srt` + `.txt` в `raw/`.

---

## Phase 2 — KB extraction через Claude Opus 4.7

Не bash-скрипт, а **Claude session** с 1M context window:

1. Открыть Claude.ai (Pro / Max / Team plan, **Opus 4.7** model)
2. Скопировать содержимое `prompts/10_per_video_card.md`
3. Прикрепить все 16 .txt файлов из `raw/`
4. Submit → получить 16 карточек → save в `knowledge_base/summaries/NN_<slug>.md`
5. Скопировать `prompts/11_cross_kb_extraction.md`
6. Submit с теми же 16 транскриптами → получить 5 кросс-файлов
7. Save в `knowledge_base/{CONCEPTS,EXPERT_OPINIONS,WORKFLOWS,PROMPTS,TOOLS}_ALL.md`

**Время:** ~1.5-2 ч, но Claude отрабатывает за 10-15 мин фактического compute.

---

## Что получаешь на выходе

После полного pipeline:
- **16 video summary cards** — каждое видео сжато до карточки 200-500 строк с timestamps
- **5 cross-KB files** — searchable через `grep` по теме
- **Density score per video** — какие смотреть живьём (топ-3-5), какие skip
- **Priority video full transcript** — для приоритетного `3mMPtWjlefM` (ru, Vibe Design)

---

## Экономия времени

Без pipeline:
- 16 видео × 13 мин avg = ~3.5 ч просмотра
- Без timestamps — поиск конкретного промпта = пересмотр
- Без cross-synthesis — нет связей между мнениями

С pipeline:
- ~30-60 мин Claude session = 5 KB файлов с полным coverage
- Searchable: `grep "Figma Make" knowledge_base/PROMPTS_ALL.md`
- Только топ-3-5 видео смотришь живьём (priority list в INDEX.md после Phase 2)

**ROI:** ~3 часа экономии + структурированный re-use при capstone (week 9-10).

---

## Cross-references

- [`../01_plan/PLAN.md`](../01_plan/PLAN.md) — master technical plan (467 строк)
- [`../01_plan/LEARNING_PATH.md`](../01_plan/LEARNING_PATH.md) — какое видео когда смотреть
- [`../02_reference/research/asr_landscape.md`](../02_reference/research/asr_landscape.md) — ASR модели сравнение
- [`../02_reference/research/video_understanding.md`](../02_reference/research/video_understanding.md) — методы анализа видео
- [`scripts/README.md`](scripts/README.md) — описание скриптов
- [`prompts/README.md`](prompts/README.md) — описание промптов

## Changelog

- **2026-05-01** — создан README + scripts + prompts на основе `01_plan/PLAN.md` (готовые из master plan, вытащены в реальные файлы для запуска).
