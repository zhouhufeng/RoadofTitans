#!/usr/bin/env bash
# Download the Godot 4 game engine for Linux into this folder.
# Godot is one single file — no installer needed. We keep it out of git
# because it is large; each person runs this script once to get their copy.

set -e
HERE="$(cd "$(dirname "$0")" && pwd)"
VERSION="4.7-stable"
ZIP="Godot_v${VERSION}_linux.x86_64.zip"
URL="https://github.com/godotengine/godot/releases/download/${VERSION}/${ZIP}"

echo "Downloading Godot ${VERSION} ..."
curl -L -o "$HERE/$ZIP" "$URL"

echo "Unzipping ..."
cd "$HERE"
unzip -o "$ZIP"
mv "Godot_v${VERSION}_linux.x86_64" godot
chmod +x godot
rm -f "$ZIP"

echo "Done! Godot is at: $HERE/godot"
echo "Now run ./play.sh from the project folder to play."
