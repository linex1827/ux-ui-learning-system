# 04_pipeline/raw — сырые данные

> Здесь живут metadata + mp3 + srt + txt 16 видео. Создаётся автоматически через скрипты.

## Структура (после Phase 1)

```
raw/
├── README.md                       ← ты здесь
├── metadata.json                   ← 16 records от yt-dlp
├── metadata_summary.txt            ← human-readable: ID | duration | channel | title
├── 3mMPtWjlefM.mp3                 ← аудио
├── 3mMPtWjlefM.srt                 ← с word-level timestamps
├── 3mMPtWjlefM.txt                 ← плоский текст
├── ... × 16 файлов в трёх форматах
└── whisper.log                     ← optional, log от 02_batch_transcribe.sh
```

**Total size after Phase 1:**
- mp3: ~3.5 ГБ (3 ч 15 мин audio at 192 kbps)
- srt: ~5 МБ (timestamps + текст)
- txt: ~3 МБ (плоский текст для grep + Claude)
- metadata: ~50 КБ

---

## Формат `metadata.json`

```json
[
  {
    "id": "3mMPtWjlefM",
    "title": "Vibe Design — Figma + OpenAI Codex",
    "duration_string": "19:54",
    "channel": "...",
    "url": "https://www.youtube.com/watch?v=3mMPtWjlefM",
    "language": "ru",
    ...
  },
  ...
]
```

Используется в `02_batch_transcribe.sh` для итерации, в `03_verify_transcripts.sh` для sanity check.

---

## Формат `.srt`

Стандартный SRT с word-level timestamps от MLX-Whisper:

```
1
00:00:00,000 --> 00:00:03,420
Привет, сегодня мы поговорим про дизайн в эпоху AI.

2
00:00:03,420 --> 00:00:08,150
Это первое видео из серии Vibe Design.
```

GigaAM-v3 для русских видео может выдавать только `.txt` без timestamps — fallback на MLX-Whisper в этом случае автоматический.

---

## Формат `.txt`

Плоский текст без timestamps (для `grep` + Claude attachment):

```
=== 3mMPtWjlefM | Vibe Design — Figma + OpenAI Codex | ru ===
Привет, сегодня мы поговорим про дизайн в эпоху AI. Это первое видео из серии Vibe Design.
...
```

**Заголовок-разделитель** добавляется руками или скриптом перед загрузкой в Claude.

---

## Git ignore

Эта папка **НЕ должна попадать в git** (если репо инициализируется):

```
# .gitignore
04_pipeline/raw/*.mp3
04_pipeline/raw/*.srt
04_pipeline/raw/*.txt
04_pipeline/raw/whisper.log
04_pipeline/raw/whisper.pid
!04_pipeline/raw/README.md
!04_pipeline/raw/.gitkeep
```

Размер mp3 (~3.5 ГБ) делает push в GitHub неwise. KB файлы (results) — да, в git.

---

## Cross-references

- [`../scripts/README.md`](../scripts/README.md) — как заполнить эту папку
- [`../prompts/README.md`](../prompts/README.md) — что делать с .txt дальше
- [`../knowledge_base/README.md`](../knowledge_base/README.md) — что получится в итоге
