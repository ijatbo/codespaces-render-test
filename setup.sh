#!/usr/bin/env bash
# Lean setup for the Roblox render only: ffmpeg, three.js, GSAP, HyperFrames.
# (Skips Playwright Chromium, which only other animation styles need.)
set -euo pipefail
cd "$(dirname "$0")"
export TMPDIR="$PWD/.tmp"
mkdir -p "$TMPDIR"
echo "cpus: $(nproc)"
free -h | head -2
node --version; python3 --version

if ! command -v ffmpeg >/dev/null; then
  echo "installing ffmpeg"
  sudo apt-get update -qq
  sudo apt-get install -y -qq ffmpeg unzip
fi
ffmpeg -version | head -1

if [ ! -d claude-animation-skills ]; then
  git clone --depth 1 https://github.com/artemnovitckii/claude-animation-skills.git
fi
KIT=claude-animation-skills/kit
if [ ! -d "$KIT/node_modules/three" ]; then
  (cd "$KIT" && npm install --silent --no-audit --no-fund)
fi
mkdir -p "$KIT/vendor"
if [ ! -s "$KIT/vendor/gsap.min.js" ]; then
  curl -fsL --retry 3 -o "$KIT/vendor/gsap.min.js" https://cdnjs.cloudflare.com/ajax/libs/gsap/3.12.5/gsap.min.js
fi
npx --yes hyperframes@0.8.34 --version
echo "SETUP_OK"
