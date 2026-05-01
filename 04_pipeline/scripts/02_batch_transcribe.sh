#!/bin/bash
# 02_batch_transcribe.sh — транскрибировать 16 видео
# Stack: MLX-Whisper turbo (en, default) + GigaAM-v3 (ru, опционально)
# Output: 04_pipeline/raw/<id>.mp3 + <id>.srt + <id>.txt × 16
# Время: ~10-15 мин на M-series (turbo coefficient 0.05 от audio length)

set -euo pipefail

PIPELINE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${PIPELINE_DIR}/raw"

# Проверки
command -v yt-dlp >/dev/null || { echo "ERROR: yt-dlp не установлен"; exit 1; }
command -v ffmpeg >/dev/null || { echo "ERROR: ffmpeg не установлен"; exit 1; }
command -v mlx_whisper >/dev/null || { echo "ERROR: mlx_whisper не установлен. pip3 install mlx-whisper"; exit 1; }
[[ -f metadata.json ]] || { echo "ERROR: metadata.json отсутствует. Запустить 01_fetch_metadata.sh"; exit 1; }

# Список ID из metadata
IDS=$(jq -r '.[].id' metadata.json)

# Русские видео — список явно (приоритетное `3mMPtWjlefM` из PLAN.md)
RU_IDS=("3mMPtWjlefM")

total=$(echo "${IDS}" | wc -l | tr -d ' ')
counter=0

for id in ${IDS}; do
  counter=$((counter + 1))

  if [[ -f "${id}.srt" ]]; then
    echo "[${counter}/${total}] skip ${id} (already done)"
    continue
  fi

  echo ""
  echo "=== [${counter}/${total}] ${id} ==="

  # Download mp3
  if [[ ! -f "${id}.mp3" ]]; then
    yt-dlp -x --audio-format mp3 \
      "https://www.youtube.com/watch?v=${id}" \
      -o "${id}.%(ext)s" 2>&1 | tail -3
  fi

  # Choose ASR engine by language
  is_ru=false
  for ru_id in "${RU_IDS[@]}"; do
    [[ "${id}" == "${ru_id}" ]] && is_ru=true && break
  done

  if [[ "${is_ru}" == true ]]; then
    echo "[RU] трансрибирую через GigaAM-v3 (если установлен) или MLX-Whisper auto-detect"

    # Попытка GigaAM-v3 (русский, лучше Whisper по WER)
    python3 -c "
from transformers import AutoModel
m = AutoModel.from_pretrained('ai-sage/GigaAM-v3', revision='e2e_rnnt', trust_remote_code=True)
r = m.transcribe('${id}.mp3')
text = r if isinstance(r, str) else r.get('text', '')
open('${id}.txt', 'w').write(text)
print('GigaAM-v3 OK')
" 2>/dev/null && {
      # Создать пустой SRT placeholder (GigaAM не выдаёт word-timestamps по умолчанию)
      [[ ! -f "${id}.srt" ]] && touch "${id}.srt"
    } || {
      echo "GigaAM-v3 недоступен → fallback MLX-Whisper auto-detect"
      mlx_whisper "${id}.mp3" \
        --model mlx-community/whisper-large-v3-turbo \
        --output-format srt --output-format txt \
        --word-timestamps True \
        --output-dir .
    }
  else
    # Default: MLX-Whisper turbo для en
    mlx_whisper "${id}.mp3" \
      --model mlx-community/whisper-large-v3-turbo \
      --output-format srt --output-format txt \
      --word-timestamps True \
      --output-dir .
  fi
done

echo ""
echo "=== Done ==="
ls -1 *.srt | wc -l
echo "SRT файлов готово (из ${total})"
echo ""
echo "Next: ./scripts/03_verify_transcripts.sh"
