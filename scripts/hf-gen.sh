#!/usr/bin/env bash
# Higgsfield generation helper: генерит и скачивает результат в проект.
#
# Usage:
#   scripts/hf-gen.sh <model> "<prompt>" <out_path> [extra higgsfield flags...]
#
# Examples:
#   scripts/hf-gen.sh nano_banana "neon album cover, 1:1" content/covers/track.png
#   scripts/hf-gen.sh seedance_2_0 "viral hook, 9:16" content/videos/track/tiktok-9x16.mp4 --image content/covers/track.png
#
# Перед видео-генерацией проверь стоимость:  higgsfield generate cost <model> --prompt "..."
set -euo pipefail

MODEL="${1:?model required}"; PROMPT="${2:?prompt required}"; OUT="${3:?out path required}"
shift 3

mkdir -p "$(dirname "$OUT")"
echo ">> generating with $MODEL ..."
URL=$(higgsfield generate create "$MODEL" --prompt "$PROMPT" --wait --wait-timeout 20m "$@" 2>&1 | tail -1)

case "$URL" in
  https://*) echo ">> downloading $URL"; curl -sL "$URL" -o "$OUT"; echo ">> saved: $OUT" ;;
  *) echo "!! generation failed or no URL returned:"; echo "$URL"; exit 1 ;;
esac
