#!/usr/bin/env bash
# Play the game! This opens the project and runs it.
#
# Usage:
#   ./play.sh           # run the game right away
#   ./play.sh --editor  # open the Godot editor to look at and change things
#
# It uses the Godot engine stored in tools/godot. If that's missing,
# run ./tools/get-godot.sh first to download it.

set -e
HERE="$(cd "$(dirname "$0")" && pwd)"
GODOT="$HERE/tools/godot"

if [ ! -x "$GODOT" ]; then
  echo "Godot engine not found at: $GODOT"
  echo "Run this first to download it:  ./tools/get-godot.sh"
  exit 1
fi

if [ "$1" == "--editor" ] || [ "$1" == "-e" ]; then
  exec "$GODOT" --editor --path "$HERE"
else
  exec "$GODOT" --path "$HERE"
fi
