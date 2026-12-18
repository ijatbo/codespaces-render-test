#!/usr/bin/env bash
# One-time setup inside the codespace: ffmpeg + animation skills + HyperFrames warm-up.
set -euo pipefail
cd "$(dirname "$0")"
export TMPDIR="$PWD/.tmp"
mkdir -p "$TMPDIR"

echo "== machine =="
echo "cpus: $(nproc)"
free -h | head -2
df -h . | tail -1

if ! command -v ffmpeg >/dev/null; then
  echo "== installing ffmpeg =="
  sudo apt-get update -qq
  sudo apt-get install -y -qq ffmpeg unzip
fi

if [ ! -d claude-animation-skills ]; then
  echo "== cloning animation skills =="
  git clone --depth 1 https://github.com/artemnovitckii/claude-animation-skills.git
fi

echo "== kit setup (three.js, Playwright Chromium, GSAP, HyperFrames) =="
bash claude-animation-skills/kit/setup.sh
echo "SETUP_DONE"
