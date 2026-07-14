#!/usr/bin/env bash
# ════════════════════════════════════════════════════════════════
#  Shreeram Constructions — one-time setup
#
#  Fills your real phone number, email, city and address into every
#  place they appear: the visible page, the <title>, the meta
#  description, the Google structured data, the sitemap and robots.txt.
#
#  Run it once:   bash setup.sh
#  Safe to re-run: it always starts from the pristine templates.
# ════════════════════════════════════════════════════════════════
set -euo pipefail
cd "$(dirname "$0")"

FILES=(index.html robots.txt sitemap.xml)

# Keep a pristine copy the first time, so re-running setup.sh works.
mkdir -p .template
for f in "${FILES[@]}"; do
  [ -f ".template/$f" ] || cp "$f" ".template/$f"
done

ask() {  # ask <var-name> <prompt> <example>
  local __var=$1 prompt=$2 eg=$3 val=""
  while [ -z "$val" ]; do
    printf "  %s\n    e.g. %s\n  > " "$prompt" "$eg"
    read -r val
  done
  printf -v "$__var" '%s' "$val"
}

echo ""
echo "  ══════════════════════════════════════════════════"
echo "   SHREERAM CONSTRUCTIONS — website setup"
echo "  ══════════════════════════════════════════════════"
echo ""

ask OWNER          "Proprietor's full name:"                                   "Ram Lakhan Patel"
ask PHONE_DISPLAY  "Main mobile number, exactly as you want it SHOWN:"          "+91 83190 97668"
ask PHONE2_DISPLAY "Second mobile number (shown as the alternate line):"        "+91 94537 23880"
ask EMAIL          "Email address for enquiries:"                               "ram.lakhanp1973@gmail.com"
ask CITY           "City you are based in (this drives your local SEO):"        "Bhopal"
ask STATE          "State you take work across:"                                "Madhya Pradesh"
ask ADDRESS        "Office street address:"                                     "Misroth, near Bhopal"
ask PINCODE        "PIN code:"                                                  "462001"
ask DOMAIN         "Your website domain (no https://):"                         "shreeramconstructions.com"

echo ""
echo "  Optional — map coordinates. These help you show up in"
echo "  Google Maps / 'near me' searches. Find them by right-clicking"
echo "  your office in Google Maps. Press Enter to skip."
printf "  Latitude  > ";  read -r LAT  || true
printf "  Longitude > ";  read -r LNG  || true
LAT=${LAT:-0}
LNG=${LNG:-0}

# Derived values -------------------------------------------------
# tel: and wa.me links need digits only. wa.me additionally needs the
# country code with no '+', so we default to India (91) when the number
# was typed without one.
to_tel() {
  local raw=$1 digits
  digits=$(printf '%s' "$raw" | tr -cd '0-9')
  case "$raw" in
    +*) printf '+%s' "$digits" ;;
    *)  printf '+91%s' "$digits" ;;
  esac
}
PHONE_TEL=$(to_tel "$PHONE_DISPLAY")
PHONE2_TEL=$(to_tel "$PHONE2_DISPLAY")
WHATSAPP="${PHONE_TEL#+}"
TODAY=$(date +%F)

# Sanity-check: an Indian mobile is 10 digits, so +91 + 10 = 12.
for n in "$PHONE_TEL" "$PHONE2_TEL"; do
  len=${#n}; len=$((len - 1))   # drop the leading '+'
  if [ "$len" -ne 12 ]; then
    echo "  ⚠️  WARNING: $n has $len digits (expected 12: 91 + a 10-digit mobile)."
    echo "      Calls to this number will fail. Re-run setup.sh with the full number."
    echo ""
  fi
done

# Substitute ------------------------------------------------------
esc() { printf '%s' "$1" | sed -e 's/[&|\\]/\\&/g'; }

for f in "${FILES[@]}"; do
  cp ".template/$f" "$f"
  sed -i '' \
    -e "s|{{PHONE_DISPLAY}}|$(esc "$PHONE_DISPLAY")|g" \
    -e "s|{{PHONE_TEL}}|$(esc "$PHONE_TEL")|g" \
    -e "s|{{PHONE2_DISPLAY}}|$(esc "$PHONE2_DISPLAY")|g" \
    -e "s|{{PHONE2_TEL}}|$(esc "$PHONE2_TEL")|g" \
    -e "s|{{OWNER}}|$(esc "$OWNER")|g" \
    -e "s|{{WHATSAPP}}|$(esc "$WHATSAPP")|g" \
    -e "s|{{EMAIL}}|$(esc "$EMAIL")|g" \
    -e "s|{{CITY}}|$(esc "$CITY")|g" \
    -e "s|{{STATE}}|$(esc "$STATE")|g" \
    -e "s|{{ADDRESS}}|$(esc "$ADDRESS")|g" \
    -e "s|{{PINCODE}}|$(esc "$PINCODE")|g" \
    -e "s|{{DOMAIN}}|$(esc "$DOMAIN")|g" \
    -e "s|{{LAT}}|$(esc "$LAT")|g" \
    -e "s|{{LNG}}|$(esc "$LNG")|g" \
    -e "s|{{TODAY}}|$(esc "$TODAY")|g" \
    "$f" 2>/dev/null || \
  sed -i \
    -e "s|{{PHONE_DISPLAY}}|$(esc "$PHONE_DISPLAY")|g" \
    -e "s|{{PHONE_TEL}}|$(esc "$PHONE_TEL")|g" \
    -e "s|{{PHONE2_DISPLAY}}|$(esc "$PHONE2_DISPLAY")|g" \
    -e "s|{{PHONE2_TEL}}|$(esc "$PHONE2_TEL")|g" \
    -e "s|{{OWNER}}|$(esc "$OWNER")|g" \
    -e "s|{{WHATSAPP}}|$(esc "$WHATSAPP")|g" \
    -e "s|{{EMAIL}}|$(esc "$EMAIL")|g" \
    -e "s|{{CITY}}|$(esc "$CITY")|g" \
    -e "s|{{STATE}}|$(esc "$STATE")|g" \
    -e "s|{{ADDRESS}}|$(esc "$ADDRESS")|g" \
    -e "s|{{PINCODE}}|$(esc "$PINCODE")|g" \
    -e "s|{{DOMAIN}}|$(esc "$DOMAIN")|g" \
    -e "s|{{LAT}}|$(esc "$LAT")|g" \
    -e "s|{{LNG}}|$(esc "$LNG")|g" \
    -e "s|{{TODAY}}|$(esc "$TODAY")|g" \
    "$f"
done

echo ""
echo "  ✅ Done. Your details are now in index.html, robots.txt and sitemap.xml."
echo ""
echo "     Proprietor  : $OWNER"
echo "     Phone shown : $PHONE_DISPLAY"
echo "     Alt number  : $PHONE2_DISPLAY"
echo "     Call link   : $PHONE_TEL"
echo "     WhatsApp    : https://wa.me/$WHATSAPP"
echo "     Email       : $EMAIL"
echo "     Location    : $CITY, $STATE"
echo ""
echo "  Open index.html in your browser to see it."
echo "  Re-run 'bash setup.sh' any time to change these."
echo ""
