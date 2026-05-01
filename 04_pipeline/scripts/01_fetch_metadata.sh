#!/bin/bash
# 01_fetch_metadata.sh — получить metadata для 16 YouTube-видео по UX/UI с AI
# Источник списка ID: 01_plan/PLAN.md § 2
# Output: 04_pipeline/raw/metadata.json + metadata_summary.txt

set -euo pipefail

PIPELINE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${PIPELINE_DIR}/raw"

# Проверка зависимостей
command -v yt-dlp >/dev/null || { echo "ERROR: yt-dlp не установлен. brew install yt-dlp"; exit 1; }
command -v jq >/dev/null || { echo "ERROR: jq не установлен. brew install jq"; exit 1; }

# 16 video IDs из PLAN.md
IDS=(
  3mMPtWjlefM    # 0 priority — Vibe Design (ru)
  JkuHKE_jfeI    # 1
  GcNwDqqoafo    # 2
  1ClbYm_mgpk    # 3
  JMQ0X_si144    # 4
  xYv4_cTOSNM    # 5
  wIAiRK5s1Wk    # 6
  Lk0FwLbkw5I    # 7
  aYjKZS9WD7w    # 8
  IICzWZjEZtQ    # 9
  dBFOLQf4JsA    # 10
  19bVwESg7TU    # 11
  Dei-1TQJLLo    # 12
  wb44fMU6SIM    # 13
  FDPyLP6D-cs    # 14
  11ixIV656X0    # 15
)

echo "Fetching metadata for ${#IDS[@]} videos..."
echo "[" > metadata.json

for i in "${!IDS[@]}"; do
  id="${IDS[$i]}"
  url="https://www.youtube.com/watch?v=${id}"

  echo "[$((i+1))/${#IDS[@]}] ${id}..."
  yt-dlp --skip-download --dump-json "${url}" >> metadata.json 2>/dev/null \
    || { echo "FAIL: ${id} — пропущен"; continue; }

  [[ ${i} -lt $((${#IDS[@]} - 1)) ]] && echo "," >> metadata.json
done

echo "]" >> metadata.json

# Human-readable summary
echo ""
echo "=== Summary ==="
jq -r '.[] | "\(.id) | \(.duration_string) | \(.channel) | \(.title)"' \
  metadata.json | tee metadata_summary.txt

echo ""
echo "✓ metadata.json + metadata_summary.txt создан в ${PIPELINE_DIR}/raw/"
echo "Next: ./scripts/02_batch_transcribe.sh"
