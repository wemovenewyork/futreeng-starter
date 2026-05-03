#!/usr/bin/env bash
# ============================================================
# FutreEng Starter — init-project.sh
# Run once after cloning the template into a new repo.
# Usage: ./scripts/init-project.sh <client-slug> <variant>
#   variant: mockup | app
# ============================================================

set -euo pipefail

CLIENT_SLUG="${1:-}"
VARIANT="${2:-}"

if [[ -z "$CLIENT_SLUG" || -z "$VARIANT" ]]; then
  echo "Usage: ./scripts/init-project.sh <client-slug> <variant>"
  echo "       variant: mockup | app"
  exit 1
fi

if [[ "$VARIANT" != "mockup" && "$VARIANT" != "app" ]]; then
  echo "Variant must be 'mockup' or 'app'."
  exit 1
fi

# Convert slug to a display name (replace dashes with spaces, capitalize)
CLIENT_NAME="$(echo "$CLIENT_SLUG" | sed 's/-/ /g' | awk '{for(i=1;i<=NF;i++) $i=toupper(substr($i,1,1)) tolower(substr($i,2))}1')"

echo "→ Initializing project for $CLIENT_NAME (slug: $CLIENT_SLUG, variant: $VARIANT)"

# 1. Remove the variant we're not using
if [[ "$VARIANT" == "mockup" ]]; then
  rm -rf starter-app
  mv starter-mockup/* .
  mv starter-mockup/.* . 2>/dev/null || true
  rmdir starter-mockup
else
  rm -rf starter-mockup
  mv starter-app/* .
  mv starter-app/.* . 2>/dev/null || true
  rmdir starter-app
fi

# 2. Replace placeholders across remaining files
echo "→ Replacing placeholders ({{CLIENT_NAME}}, {{CLIENT_SLUG}}, {{VARIANT}})"
find . -type f \( -name "*.md" -o -name "*.html" -o -name "*.json" -o -name "*.tsx" -o -name "*.ts" -o -name "*.css" \) \
  -not -path "./node_modules/*" \
  -not -path "./.git/*" \
  -not -path "./_shared/*" \
  -not -path "./scripts/*" \
  -exec sed -i.bak \
    -e "s/{{CLIENT_NAME}}/$CLIENT_NAME/g" \
    -e "s/{{CLIENT_SLUG}}/$CLIENT_SLUG/g" \
    -e "s/{{VARIANT}}/$VARIANT/g" \
    {} \;
find . -name "*.bak" -delete

# 3. Create the BRAND_AUDIT in the project root for visibility
cp _shared/brand/BRAND_AUDIT.md ./BRAND_AUDIT.md
sed -i.bak "s/{{CLIENT_NAME}}/$CLIENT_NAME/g" ./BRAND_AUDIT.md
rm -f ./BRAND_AUDIT.md.bak

# 4. Initialize git
if [ ! -d .git ]; then
  git init -b main
  git add .
  git commit -m "Initial scaffold from futreeng-starter ($VARIANT variant)"
fi

# 5. Done
cat <<EOF

✓ Project initialized.

Next:
  1. Open BRAND_AUDIT.md and fill it in BEFORE writing UI code.
  2. gh repo create wemovenewyork/$CLIENT_SLUG-$VARIANT --source=. --remote=origin --push
  3. npx vercel link
  4. When ready: npm run ship

Reminder: do not default to dark/gold/cobalt. Pick a direction in BRAND_AUDIT.md
that's distinct from your last 2 client builds.
EOF
