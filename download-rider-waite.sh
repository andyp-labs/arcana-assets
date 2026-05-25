#!/bin/bash
# Downloads all 78 Rider-Waite card images from Wikimedia Commons
# and saves them with the imageKey filenames expected by Mystiqgaze Tarot.
#
# Usage: chmod +x download-rider-waite.sh && ./download-rider-waite.sh

set -e
DEST="decks/rider-waite"
BASE="https://upload.wikimedia.org/wikipedia/commons"

echo "Downloading 78 Rider-Waite card images..."

download() {
  local key="$1"
  local url="$2"
  local out="$DEST/${key}.jpg"
  if [ -f "$out" ]; then
    echo "  skip $key (already exists)"
  else
    echo "  → $key"
    curl -sL "$url" -o "$out"
  fi
}

# ── Major Arcana ─────────────────────────────────────────────────────────────
download "00-fool"          "$BASE/9/90/RWS_Tarot_00_Fool.jpg"
download "01-magician"      "$BASE/d/de/RWS_Tarot_01_Magician.jpg"
download "02-high-priestess" "$BASE/8/88/RWS_Tarot_02_High_Priestess.jpg"
download "03-empress"       "$BASE/d/d2/RWS_Tarot_03_Empress.jpg"
download "04-emperor"       "$BASE/c/c3/RWS_Tarot_04_Emperor.jpg"
download "05-hierophant"    "$BASE/8/8d/RWS_Tarot_05_Hierophant.jpg"
download "06-lovers"        "$BASE/3/3a/TheLovers.jpg"
download "07-chariot"       "$BASE/9/9b/RWS_Tarot_07_Chariot.jpg"
download "08-strength"      "$BASE/f/f5/RWS_Tarot_08_Strength.jpg"
download "09-hermit"        "$BASE/4/4d/RWS_Tarot_09_Hermit.jpg"
download "10-wheel"         "$BASE/3/3c/RWS_Tarot_10_Wheel_of_Fortune.jpg"
download "11-justice"       "$BASE/e/e0/RWS_Tarot_11_Justice.jpg"
download "12-hanged-man"    "$BASE/2/2b/RWS_Tarot_12_Hanged_Man.jpg"
download "13-death"         "$BASE/d/d7/RWS_Tarot_13_Death.jpg"
download "14-temperance"    "$BASE/f/f8/RWS_Tarot_14_Temperance.jpg"
download "15-devil"         "$BASE/5/55/RWS_Tarot_15_Devil.jpg"
download "16-tower"         "$BASE/5/53/RWS_Tarot_16_Tower.jpg"
download "17-star"          "$BASE/d/db/RWS_Tarot_17_Star.jpg"
download "18-moon"          "$BASE/7/7f/RWS_Tarot_18_Moon.jpg"
download "19-sun"           "$BASE/1/17/RWS_Tarot_19_Sun.jpg"
download "20-judgement"     "$BASE/d/dd/RWS_Tarot_20_Judgement.jpg"
download "21-world"         "$BASE/f/ff/RWS_Tarot_21_World.jpg"

# ── Wands ─────────────────────────────────────────────────────────────────────
download "wands-01-ace"      "$BASE/1/11/Wands01.jpg"
download "wands-02"          "$BASE/0/0f/RWS_Tarot_Wands_02.jpg"
download "wands-03"          "$BASE/f/ff/RWS_Tarot_Wands_03.jpg"
download "wands-04"          "$BASE/a/a4/RWS_Tarot_Wands_04.jpg"
download "wands-05"          "$BASE/9/9d/RWS_Tarot_Wands_05.jpg"
download "wands-06"          "$BASE/3/3b/RWS_Tarot_Wands_06.jpg"
download "wands-07"          "$BASE/e/e4/RWS_Tarot_Wands_07.jpg"
download "wands-08"          "$BASE/6/6b/RWS_Tarot_Wands_08.jpg"
download "wands-09"          "$BASE/4/4d/RWS_Tarot_Wands_09.jpg"
download "wands-10"          "$BASE/0/0b/RWS_Tarot_Wands_10.jpg"
download "wands-11-page"     "$BASE/0/0d/Page_of_wands.jpg"
download "wands-12-knight"   "$BASE/1/16/RWS_Tarot_Wands_Knight.jpg"
download "wands-13-queen"    "$BASE/0/0d/Queen_of_wands_Tarot.jpg"
download "wands-14-king"     "$BASE/c/ce/RWS_Tarot_Wands_King.jpg"

# ── Cups ──────────────────────────────────────────────────────────────────────
download "cups-01-ace"       "$BASE/3/36/Cups01.jpg"
download "cups-02"           "$BASE/f/f8/RWS_Tarot_Cups_02.jpg"
download "cups-03"           "$BASE/7/7a/RWS_Tarot_Cups_03.jpg"
download "cups-04"           "$BASE/3/35/RWS_Tarot_Cups_04.jpg"
download "cups-05"           "$BASE/d/d7/RWS_Tarot_Cups_05.jpg"
download "cups-06"           "$BASE/1/17/RWS_Tarot_Cups_06.jpg"
download "cups-07"           "$BASE/a/ae/RWS_Tarot_Cups_07.jpg"
download "cups-08"           "$BASE/6/60/RWS_Tarot_Cups_08.jpg"
download "cups-09"           "$BASE/2/24/RWS_Tarot_Cups_09.jpg"
download "cups-10"           "$BASE/8/84/RWS_Tarot_Cups_10.jpg"
download "cups-11-page"      "$BASE/a/ad/Page_of_cups.jpg"
download "cups-12-knight"    "$BASE/f/fa/RWS_Tarot_Cups_Knight.jpg"
download "cups-13-queen"     "$BASE/6/62/RWS_Tarot_Cups_Queen.jpg"
download "cups-14-king"      "$BASE/0/04/King_of_cups_tarot-height-512.jpg"

# ── Swords ────────────────────────────────────────────────────────────────────
download "swords-01-ace"     "$BASE/1/1a/Swords01.jpg"
download "swords-02"         "$BASE/9/9e/RWS_Tarot_Swords_02.jpg"
download "swords-03"         "$BASE/0/02/RWS_Tarot_Swords_03.jpg"
download "swords-04"         "$BASE/b/bf/RWS_Tarot_Swords_04.jpg"
download "swords-05"         "$BASE/2/23/RWS_Tarot_Swords_05.jpg"
download "swords-06"         "$BASE/2/29/RWS_Tarot_Swords_06.jpg"
download "swords-07"         "$BASE/3/34/RWS_Tarot_Swords_07.jpg"
download "swords-08"         "$BASE/a/a7/RWS_Tarot_Swords_08.jpg"
download "swords-09"         "$BASE/2/2f/RWS_Tarot_Swords_09.jpg"
download "swords-10"         "$BASE/d/d4/RWS_Tarot_Swords_10.jpg"
download "swords-11-page"    "$BASE/4/4c/Page_of_swords.jpg"
download "swords-12-knight"  "$BASE/b/b0/RWS_Tarot_Swords_Knight.jpg"
download "swords-13-queen"   "$BASE/d/d4/RWS_Tarot_Swords_Queen.jpg"
download "swords-14-king"    "$BASE/3/33/King_of_swords_Tarot.jpg"

# ── Pentacles ─────────────────────────────────────────────────────────────────
download "pentacles-01-ace"  "$BASE/f/fd/Pents01.jpg"
download "pentacles-02"      "$BASE/9/9f/RWS_Tarot_Pentacles_02.jpg"
download "pentacles-03"      "$BASE/4/42/RWS_Tarot_Pentacles_03.jpg"
download "pentacles-04"      "$BASE/3/35/RWS_Tarot_Pentacles_04.jpg"
download "pentacles-05"      "$BASE/9/96/RWS_Tarot_Pentacles_05.jpg"
download "pentacles-06"      "$BASE/a/a6/RWS_Tarot_Pentacles_06.jpg"
download "pentacles-07"      "$BASE/6/6a/RWS_Tarot_Pentacles_07.jpg"
download "pentacles-08"      "$BASE/4/49/RWS_Tarot_Pentacles_08.jpg"
download "pentacles-09"      "$BASE/f/f0/RWS_Tarot_Pentacles_09.jpg"
download "pentacles-10"      "$BASE/4/42/RWS_Tarot_Pentacles_10.jpg"
download "pentacles-11-page" "$BASE/e/ec/RWS_Tarot_Pentacles_Page.jpg"
download "pentacles-12-knight" "$BASE/d/d5/RWS_Tarot_Pentacles_Knight.jpg"
download "pentacles-13-queen" "$BASE/8/88/RWS_Tarot_Pentacles_Queen.jpg"
download "pentacles-14-king" "$BASE/1/1c/RWS_Tarot_Pentacles_King.jpg"

echo ""
echo "✓ Download complete. Verifying count..."
COUNT=$(ls "$DEST"/*.jpg 2>/dev/null | wc -l | tr -d ' ')
echo "  $COUNT / 78 images in $DEST/"

if [ "$COUNT" -lt 78 ]; then
  echo "  ⚠ Some images may have failed. Check above for errors."
else
  echo "  ✓ All 78 images ready."
fi
