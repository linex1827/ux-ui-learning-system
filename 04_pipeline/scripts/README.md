# 04_pipeline/scripts — bash-скрипты для Phase 1

> 3 скрипта для transcription pipeline. Источник логики — `01_plan/PLAN.md` §6.

## Файлы

| # | Script | Время работы | Назначение |
|---|--------|--------------|------------|
| 1 | `01_fetch_metadata.sh` | ~30 сек | yt-dlp metadata для 16 видео → `raw/metadata.json` |
| 2 | `02_batch_transcribe.sh` | ~10-15 мин | yt-dlp mp3 + MLX-Whisper turbo (en) / GigaAM-v3 (ru) |
| 3 | `03_verify_transcripts.sh` | ~5 сек | Sanity check (lines, chars, lang detection) |

## Pre-flight check

Перед запуском убедись:

```bash
# Tools установлены
brew install ffmpeg yt-dlp jq
pip3 install -U mlx-whisper whisperx

# Permission на запуск
chmod +x scripts/*.sh
```

## Workflow

```bash
cd /Users/bekbolsun/Desktop/pet-projects/design/04_pipeline

./scripts/01_fetch_metadata.sh       # ~30 сек
./scripts/02_batch_transcribe.sh     # ~10-15 мин на M-series
./scripts/03_verify_transcripts.sh   # ~5 сек

# Если 03 показал issues — re-run 02 для упавших IDs
# (или удалить .srt/.mp3 для конкретного id и re-run всё)
```

## Output

```
raw/
├── metadata.json              ← 16 records от yt-dlp
├── metadata_summary.txt       ← human-readable
├── 3mMPtWjlefM.mp3 ... × 16   ← аудио
├── 3mMPtWjlefM.srt ... × 16   ← с word-level timestamps
└── 3mMPtWjlefM.txt ... × 16   ← плоский текст для grep + Claude
```

## Troubleshooting

| Проблема | Решение |
|----------|---------|
| `yt-dlp: command not found` | `brew install yt-dlp` |
| `mlx_whisper: command not found` | `pip3 install mlx-whisper` |
| `jq: command not found` | `brew install jq` |
| `Permission denied` | `chmod +x scripts/*.sh` |
| GigaAM-v3 не загружается | OK — fallback MLX-Whisper срабатывает автоматически |
| MLX-Whisper медленно | Это не Apple Silicon Mac. Замени на `whisper.cpp` или `faster-whisper` |
| `metadata.json: No such file` | Сначала запустить `01_fetch_metadata.sh` |
| Транскрипт <1000 chars | Видео может быть деleted/private — пропусти в metadata |

## После Phase 1

Перейти к Phase 2:
1. Открыть Claude (Pro/Max, **Opus 4.7**, 1M context)
2. Скопировать `../prompts/10_per_video_card.md` в системный prompt
3. Прикрепить все 16 `.txt` из `../raw/`
4. Submit → 16 карточек

См. [`../prompts/README.md`](../prompts/README.md).

## Notes

- **Не нужен GigaAM-v3** для default workflow — на en (15 видео) хватает MLX-Whisper turbo
- Russian video `3mMPtWjlefM` (priority) лучше через GigaAM-v3 (WER 2.6% vs Whisper 9.8%), но fallback к Whisper всё равно работает
- Скрипты idempotent — re-run skipping уже созданных файлов
- Pipeline `~3 ч 15 мин аудио × 0.05 turbo = ~10-15 мин` на M-series
