#!/usr/bin/env bash
# ============================================================
# RiderOS installer for macOS
#
#   curl -fsSL https://raw.githubusercontent.com/optimistic-eso/rideros-releases/main/install.sh | bash
#
# Downloads the latest RiderOS DMG from the public releases repo, copies the
# app into /Applications and opens it. Files fetched with curl aren't flagged
# by macOS as "downloaded from the internet", so there's no "damaged" warning.
# The app isn't notarized by Apple (no paid developer account), which is the
# only reason this script exists.
# ============================================================
set -euo pipefail

REPO="optimistic-eso/rideros-releases"
APP="/Applications/RiderOS.app"

[[ "$(uname -s)" == "Darwin" ]] || { echo "RiderOS is a macOS app."; exit 1; }

echo "→ Finding the latest RiderOS release…"
JSON=$(curl -fsSL "https://api.github.com/repos/$REPO/releases/latest")
VERSION=$(printf '%s' "$JSON" | grep -m1 '"tag_name"' | sed -E 's/.*"tag_name": *"v?([^"]+)".*/\1/')
URL=$(printf '%s' "$JSON" | grep -Eo '"browser_download_url": *"[^"]+\.dmg"' | head -1 | sed -E 's/.*"(https[^"]+)"/\1/')
[[ -n "$URL" ]] || { echo "✗ Couldn't find a DMG on the latest release."; exit 1; }

TMP=$(mktemp -d)
MNT="$TMP/mnt"
trap 'hdiutil detach "$MNT" -quiet 2>/dev/null || true; rm -rf "$TMP"' EXIT

echo "→ Downloading RiderOS ${VERSION}…"
curl -fL --progress-bar "$URL" -o "$TMP/RiderOS.dmg"

echo "→ Installing to /Applications…"
mkdir -p "$MNT"
hdiutil attach "$TMP/RiderOS.dmg" -nobrowse -quiet -mountpoint "$MNT"
SRC=$(find "$MNT" -maxdepth 1 -name "*.app" | head -1)
[[ -n "$SRC" ]] || { echo "✗ No app found inside the DMG."; exit 1; }

if pgrep -x RiderOS >/dev/null 2>&1; then
  echo "  Closing the running copy of RiderOS…"
  osascript -e 'quit app "RiderOS"' 2>/dev/null || true
  sleep 1
fi
rm -rf "$APP"
cp -R "$SRC" "$APP"
xattr -cr "$APP" 2>/dev/null || true        # clear every download flag macOS may have added

echo "✓ RiderOS ${VERSION} installed. Opening it…"
open "$APP"
