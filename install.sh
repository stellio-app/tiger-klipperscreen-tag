#!/bin/bash
# Tiger KlipperScreen Tag - installs the TigerTag add-on and theme into
# KlipperScreen. Run it on the machine that runs KlipperScreen (the printer
# itself, or a separate screen), with one line:
#
#   curl -fsSL https://raw.githubusercontent.com/stellio-app/tiger-klipperscreen-tag/main/install.sh | bash
#
# or from a copy of the files (no GitHub needed):
#
#   bash ~/tiger-klipperscreen-tag/install.sh
#
# It puts the add-on in KlipperScreen/addons, builds the tigertag theme in
# KlipperScreen/styles (z-bolt's icons, TigerTag's colours, the logo as
# background and on the start screen, the animation at start-up), turns
# add-ons on, picks the theme and restarts KlipperScreen. KlipperScreen's own
# files are not changed, so its updates keep all of it. Run it again to update.
set -e

REPO="${TIGERTAG_KS_REPO:-stellio-app/tiger-klipperscreen-tag}"
BASE="${TIGERTAG_KS_BASE:-https://raw.githubusercontent.com/$REPO/main}"
KS="${KLIPPERSCREEN_DIR:-$HOME/KlipperScreen}"
FILES="klipperscreen-tigertag.py kstheme-style.css kstheme-style.conf kstheme-background.jpg kstheme-splash.gif kstheme-logo.png"

say()  { printf '\033[1;32m%s\033[0m\n' "$*"; }
note() { printf '\033[1;33m%s\033[0m\n' "$*"; }
fail() { printf '\033[1;31m%s\033[0m\n' "$*"; exit 1; }

# The files next to this script when it is run as a file; otherwise (curl | bash)
# they are downloaded.
HERE=""
if [ -n "${BASH_SOURCE[0]}" ] && [ -f "${BASH_SOURCE[0]}" ]; then
    HERE="$(cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")" && pwd)"
    for f in $FILES; do [ -s "$HERE/$f" ] || HERE=""; done
fi
if [ -z "$HERE" ]; then
    HERE="$(mktemp -d)"
    trap 'rm -rf "$HERE"' EXIT
    for f in $FILES; do
        curl -fsSL "$BASE/$f" -o "$HERE/$f" && [ -s "$HERE/$f" ] || fail "Cannot download $BASE/$f"
    done
    say "Files downloaded."
fi

[ -f "$KS/screen.py" ] || fail "No KlipperScreen in $KS."
grep -q "_load_addons" "$KS/screen.py" || fail "This KlipperScreen is too old for add-ons: update it (0.4.8 or later), then run this again."

# ---- Add-on and theme -----------------------------------------------------------
mkdir -p "$KS/addons"
install -m 644 "$HERE/klipperscreen-tigertag.py" "$KS/addons/tigertag.py"

T="$KS/styles/tigertag"
mkdir -p "$T/images"
[ -d "$KS/styles/z-bolt/images" ] && cp -r "$KS/styles/z-bolt/images/." "$T/images/"
rm -f "$T/images/klipper.svg"
install -m 644 "$HERE/kstheme-style.css"      "$T/style.css"
install -m 644 "$HERE/kstheme-style.conf"     "$T/style.conf"
install -m 644 "$HERE/kstheme-background.jpg" "$T/background.jpg"
install -m 644 "$HERE/kstheme-splash.gif"     "$T/splash.gif"
install -m 644 "$HERE/kstheme-logo.png"       "$T/images/klipper.png"
sed -i "s#@BACKGROUND@#$T/background.jpg#" "$T/style.css"
say "Add-on and theme in place: $T"

# ---- KlipperScreen.conf: add-ons on, theme tigertag ------------------------------
# The file KlipperScreen reads, looked for where it looks for it.
# Update every KlipperScreen.conf it may read (old versions read ~/KlipperScreen.conf).
FILES=()
for f in "$HOME/KlipperScreen.conf" "$HOME/printer_data/config/KlipperScreen.conf" \
         "$HOME/.config/KlipperScreen/KlipperScreen.conf" "$KS/KlipperScreen.conf"; do
    [ -f "$f" ] && FILES+=("$f")
done
if [ ${#FILES[@]} -eq 0 ]; then
    if [ -d "$HOME/printer_data/config" ]; then KSC="$HOME/printer_data/config/KlipperScreen.conf"
    else mkdir -p "$HOME/.config/KlipperScreen"; KSC="$HOME/.config/KlipperScreen/KlipperScreen.conf"; fi
    touch "$KSC"; FILES=("$KSC")
fi
for KSC in "${FILES[@]}"; do
[ -f "$KSC.before-tigertag" ] || cp "$KSC" "$KSC.before-tigertag"
python3 - "$KSC" <<'PY'
import re, sys
p = sys.argv[1]
text = open(p, encoding="utf-8").read()
mark = "#~# --- Do not edit below this line"
head, sep, saved = text.partition(mark)
for key, value in (("enable_addons", "True"), ("theme", "tigertag")):
    if re.search(r"^#~#\s*" + key + r"\s*[=:]", saved, re.M):
        saved = re.sub(r"^(#~#\s*" + key + r"\s*[=:]\s*).*$", r"\g<1>" + value, saved, flags=re.M)
    elif re.search(r"^" + key + r"\s*[=:]", head, re.M):
        head = re.sub(r"^(" + key + r"\s*[=:]\s*).*$", r"\g<1>" + value, head, flags=re.M)
    elif re.search(r"^\[main\]\s*$", head, re.M):
        head = re.sub(r"^\[main\]\s*$", "[main]\n" + key + ": " + value, head, count=1, flags=re.M)
    else:
        head = "[main]\n" + key + ": " + value + "\n\n" + head
open(p, "w", encoding="utf-8").write(head + sep + saved)
PY
say "Configuration: $KSC (copy kept as $(basename "$KSC").before-tigertag)"
done

# ---- Restart -----------------------------------------------------------------------
if sudo systemctl restart KlipperScreen 2>/dev/null; then
    say "KlipperScreen restarted: Tiger KlipperScreen Tag is on."
else
    note "Restart KlipperScreen (or the machine) to see the theme."
fi
