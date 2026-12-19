#!/usr/bin/env bash
# Benchmark: same 10s Roblox scene that took 36m21s pure render on Lapis's 1.5-shared-CPU VM.
set -euo pipefail
cd "$(dirname "$0")"
export TMPDIR="$PWD/.tmp"
mkdir -p "$TMPDIR"

[ -d claude-animation-skills ] || bash setup.sh

echo "== machine =="
echo "cpus: $(nproc)"
free -h | head -2

rm -f scene/roblox-codespaces-test.mp4
START=$(date +%s)
python3 claude-animation-skills/skills/roblox/build.py scene/roblox-test.json
END=$(date +%s)

echo "RENDER_SECONDS=$((END - START))"
ffprobe -v error -show_entries stream=width,height -show_entries format=duration,size -of default=noprint_wrappers=1 scene/roblox-codespaces-test.mp4
ls -lh scene/roblox-codespaces-test.mp4
echo "RENDER_DONE"
