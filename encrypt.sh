#!/usr/bin/env bash
# ──────────────────────────────────────────────────────────
# Encrypt all HTML files for password-protected deployment
# Usage: SITE_PASSWORD=<password> ./encrypt.sh
# ──────────────────────────────────────────────────────────
set -euo pipefail

if [ -z "${SITE_PASSWORD:-}" ]; then
  echo "Error: SITE_PASSWORD environment variable is not set."
  echo "Usage: SITE_PASSWORD=yourpassword ./encrypt.sh"
  exit 1
fi

# Clean output directory
rm -rf dist
mkdir -p dist

# List of HTML files to encrypt
HTML_FILES=(
  index.html
  ft_meter_adaptive.html
  handover_adaptive.html
  holding_speed_adaptive.html
  runway_change_adaptive.html
  tem_card_adaptive.html
)

echo "Encrypting ${#HTML_FILES[@]} files..."

for file in "${HTML_FILES[@]}"; do
  if [ ! -f "$file" ]; then
    echo "Warning: $file not found, skipping."
    continue
  fi

  npx staticrypt "$file" \
    --password "$SITE_PASSWORD" \
    --output "dist/$file" \
    --template-title "Flight Ops Bag" \
    --template-instructions "Enter the staff password to access Flight Ops Bag." \
    --template-color-primary "#4ade80" \
    --template-color-secondary "#0b1120" \
    --remember 30 \
    --short

  echo "  ✓ $file"
done

# Copy non-HTML assets if any exist (README, etc.)
[ -f README.md ] && cp README.md dist/

echo ""
echo "Done! Encrypted files are in dist/"
echo "Password will be remembered for 30 days per browser."
