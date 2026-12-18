#!/usr/bin/env bash
# postCreateCommand: setup + render, pushing progress to branch result-4core
# at each stage so progress is visible without SSH.
cd "$(dirname "$0")"
git config user.name ijatbo
git config user.email 370810126+ijatbo@users.noreply.github.com

push_progress() {
  git add -f render-result.log scene/roblox-codespaces-test.mp4 2>/dev/null || git add -f render-result.log
  git commit -qm "Codespaces 4-core render progress" --allow-empty || true
  git push -f origin HEAD:result-4core 2>&1 | tail -2 || echo "PUSH_FAILED"
}

{
  echo "CI_RENDER_START $(date -Is)"
  echo "host: $(hostname) cpus: $(nproc)"
} > render-result.log
push_progress >> render-result.log 2>&1

echo "== setup $(date -Is) ==" >> render-result.log
timeout 900 bash setup.sh >> render-result.log 2>&1
echo "SETUP_STATUS=$? $(date -Is)" >> render-result.log
push_progress >> render-result.log 2>&1

echo "== render $(date -Is) ==" >> render-result.log
timeout 1800 bash render.sh >> render-result.log 2>&1
echo "RENDER_STATUS=$? $(date -Is)" >> render-result.log
echo "CI_RENDER_END $(date -Is)" >> render-result.log
push_progress >> render-result.log 2>&1
echo "done"
