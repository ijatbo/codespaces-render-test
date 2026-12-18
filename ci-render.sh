#!/usr/bin/env bash
# Runs automatically as postCreateCommand: setup + render + push result branch.
# Result lands on branch result-4core (render-result.log + mp4) so it can be
# fetched without SSH.
cd "$(dirname "$0")"
exec > >(tee render-result.log) 2>&1
echo "CI_RENDER_START $(date -Is)"
bash setup.sh
SETUP_STATUS=$?
echo "SETUP_STATUS=$SETUP_STATUS"
if [ "$SETUP_STATUS" -eq 0 ]; then
  bash render.sh
  echo "RENDER_STATUS=$?"
fi
echo "CI_RENDER_END $(date -Is)"
git config user.name ijatbo
git config user.email 370810126+ijatbo@users.noreply.github.com
git add -f render-result.log scene/roblox-codespaces-test.mp4 2>/dev/null || git add -f render-result.log
git commit -qm "Codespaces 4-core render result" || true
git push -f origin HEAD:result-4core || echo "RESULT_PUSH_FAILED"
echo "RESULT_PUSHED"
