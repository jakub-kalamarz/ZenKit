#!/usr/bin/env bash
# Records one demo video (+ poster frame) per showcase screen into the DocC catalog.
# Needs: Xcode, tuist, ffmpeg. Interactions come from App/ZenKitShowcase/UITests/GifDemoTests.swift.
# Usage: scripts/record_gifs.sh [screen-id ...]   (no args = every screen)
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="$ROOT/Sources/ZenKit/ZenKit.docc/Resources/demos"
TMP="$(mktemp -d)"
DEVICE="${DEVICE:-iPhone 17 Pro}"
BUNDLE="dev.zenshi.ZenKitShowcase"
mkdir -p "$OUT"

UDID="$(xcrun simctl list devices available | grep -F "$DEVICE (" | head -1 | grep -oE '[0-9A-F-]{36}')"
xcrun simctl boot "$UDID" 2>/dev/null || true
xcrun simctl bootstatus "$UDID" -b >/dev/null
xcrun simctl status_bar "$UDID" override --time 9:41 --batteryState charged --batteryLevel 100 --cellularBars 4 --wifiBars 3

if [[ "${SKIP_BUILD:-0}" != 1 ]]; then
  (cd "$ROOT" && tuist generate --no-open >/dev/null)
  xcodebuild -workspace "$ROOT/ZenKit.xcworkspace" -scheme ZenKitShowcase \
    -destination "id=$UDID" -derivedDataPath "$ROOT/.build/gifs-dd" -quiet build-for-testing
  xcrun simctl install "$UDID" "$(find "$ROOT/.build/gifs-dd/Build/Products" -name 'ZenKitShowcase.app' -maxdepth 2 | head -1)"
fi

DEMOS="$ROOT/App/ZenKitShowcase/UITests/GifDemoTests.swift"
XCTESTRUN="$(find "$ROOT/.build/gifs-dd/Build/Products" -name '*.xctestrun' -maxdepth 1 | head -1)"

wait_for() { for _ in $(seq 1 300); do [[ -e "$1" ]] && return 0; sleep 0.1; done; echo "  ! timeout waiting for $1"; return 1; }

ALL_SCREENS=$(grep -oE '^    case [a-zA-Z]+' "$ROOT/App/ZenKitShowcase/Sources/Catalog/ShowcaseScreenID.swift" | awk '{print $2}')
SCREENS="${*:-$ALL_SCREENS}"

for id in $SCREENS; do
  echo "• $id"
  xcrun simctl terminate "$UDID" "$BUNDLE" 2>/dev/null || true
  if grep -q "func test_$id()" "$DEMOS"; then
    # Interactive: the UI test drives the screen and signals when to start/stop recording.
    MARK="$TMP/$id"
    TEST_RUNNER_GIF_MARKER="$MARK" xcodebuild test-without-building -xctestrun "$XCTESTRUN" \
      -destination "id=$UDID" -only-testing "ZenKitShowcaseUITests/GifDemoTests/test_$id" >"$TMP/$id.log" 2>&1 &
    test_pid=$!
    wait_for "$MARK.start" || { kill "$test_pid" 2>/dev/null; continue; }
    xcrun simctl io "$UDID" recordVideo --codec h264 --force "$TMP/$id.mov" 2>/dev/null &
    rec=$!
    wait_for "$MARK.done" || true
    kill -INT "$rec"; wait "$rec" 2>/dev/null || true
    wait "$test_pid" || echo "  ! test_$id failed, see $TMP/$id.log"
  else
    xcrun simctl launch "$UDID" "$BUNDLE" -showcaseScreen "$id" >/dev/null
    sleep 2
    xcrun simctl io "$UDID" recordVideo --codec h264 --force "$TMP/$id.mov" 2>/dev/null &
    rec=$!
    sleep 3.5
    kill -INT "$rec"; wait "$rec" 2>/dev/null || true
  fi
  # simctl only writes frames on change, so tpad holds the last frame (static screens would be 1 frame).
  # DocC resource names must be unique across the catalog, hence the demo- prefix.
  ffmpeg -loglevel error -y -i "$TMP/$id.mov" -an -vf "fps=30,scale=480:-2:flags=lanczos,tpad=stop_mode=clone:stop_duration=2" \
    -c:v libx264 -pix_fmt yuv420p -crf 28 -preset slow -movflags +faststart "$OUT/demo-$id.mp4"
  ffmpeg -loglevel error -y -ss 0.3 -i "$OUT/demo-$id.mp4" -frames:v 1 -q:v 4 -vf "format=yuvj420p" "$OUT/demo-$id-poster.jpg" || echo "  ! no poster for $id"
done

[[ "${KEEP_TMP:-0}" == 1 ]] || rm -rf "$TMP"
echo "Demos in $OUT"
