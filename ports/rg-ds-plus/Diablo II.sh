#!/bin/bash
# Diablo II (port) for the Anbernic RG DS Plus on BananaOS: one screen for now
# (the top one; Banana's ports launcher keeps the bottom one's backlight off).
# The game files go in .data/d2port/data (see .data/d2port/README-RG-DS-PLUS.txt).
DIR="$(cd "$(dirname "$0")" && pwd)"
GAME="$DIR/.data/d2port"
LOG="$GAME/d2port.log"
cd "$GAME" || exit 1
export D2_SAVE_DIR="${D2_SAVE_DIR:-/data/saves/ports/d2port}"
mkdir -p "$D2_SAVE_DIR"
# BananaOS: SDL's KMSDRM straight to the top panel (DSI-2)
if [ -d /etc/banana ]; then
	export SDL_VIDEODRIVER=kmsdrm SDL_KMSDRM_FIRST="${BANANA_TOP:-DSI-2}"
	unset SDL_BANANA_PANELS
fi
export D2_PAD_DB="$GAME/gamecontrollerdb.txt"
# 800x600 drawn on the 1024x768 panel (1.28x): smoothed by default;
# D2_FILTER=nearest gives sharp pixels of uneven widths instead
export D2_FILTER="${D2_FILTER:-linear}"
{
	echo "== $(date) =="
	uname -a
	grep -m1 -i "model\|hardware" /proc/cpuinfo
	free -m | head -2
	ls .data 2>/dev/null
	[ -d data/global ] || echo "!! no game files in $GAME/data: import them first (README-RG-DS-PLUS.txt)"
} > "$LOG" 2>&1
chmod +x ./d2port 2>/dev/null
./d2port --fullscreen "$@" >> "$LOG" 2>&1
echo "exit code $?" >> "$LOG"
