#!/usr/bin/env bash
# ============================================================
# FutreEng Starter — ship.sh
# Single canonical deploy. Replaces the 8-step manual ritual.
# Invoked by: npm run ship
# ============================================================

set -euo pipefail

echo "→ Pre-flight checks..."

# 1. Working tree must be clean
if [[ -n "$(git status --porcelain)" ]]; then
  echo ""
  echo "✗ Working tree has uncommitted changes."
  git status --short
  echo ""
  echo "Commit or stash before shipping."
  exit 1
fi

# 2. BRAND_AUDIT.md must have a non-default direction filled in
if [ -f BRAND_AUDIT.md ]; then
  if ! grep -qE "^\*\*Direction chosen:\*\*\s*[A-Za-z]" BRAND_AUDIT.md; then
    echo ""
    echo "✗ BRAND_AUDIT.md does not have a 'Direction chosen' filled in."
    echo "  Open BRAND_AUDIT.md and pick a visual direction before shipping."
    exit 1
  fi
fi

# 3. Confirm we're on main
CURRENT_BRANCH="$(git rev-parse --abbrev-ref HEAD)"
if [[ "$CURRENT_BRANCH" != "main" ]]; then
  echo ""
  echo "✗ You're on '$CURRENT_BRANCH', not 'main'."
  echo "  Production deploys ship from main. Switch branches or merge first."
  exit 1
fi

# 4. Push to origin
echo "→ Pushing to origin/main..."
git push origin main

# 5. Verify origin matches local
LOCAL_HASH="$(git rev-parse main)"
REMOTE_HASH="$(git rev-parse origin/main)"
if [[ "$LOCAL_HASH" != "$REMOTE_HASH" ]]; then
  echo ""
  echo "✗ Local main and origin/main are out of sync after push."
  echo "  Local:  $LOCAL_HASH"
  echo "  Remote: $REMOTE_HASH"
  exit 1
fi

# 6. Vercel production deploy
echo "→ Deploying to Vercel (production)..."
if command -v vercel &> /dev/null; then
  vercel --prod --yes
else
  npx vercel --prod --yes
fi

echo ""
echo "✓ Ship complete. Production URL above."
