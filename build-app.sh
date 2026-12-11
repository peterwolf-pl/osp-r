#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
[[ "$(uname -s)" == Darwin ]] || { echo 'macOS required'; exit 1; }
swift build -c release
BIN=$(swift build -c release --show-bin-path)
APP="$PWD/dist/SocialStudio.app"
mkdir -p "$APP/Contents/MacOS"
cp "$BIN/SocialStudio" "$APP/Contents/MacOS/SocialStudio"
cat > "$APP/Contents/Info.plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleName</key><string>SocialStudio AI</string>
<key>CFBundleIdentifier</key><string>local.socialstudio.ai</string>
<key>CFBundleExecutable</key><string>SocialStudio</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleShortVersionString</key><string>0.1.0</string>
<key>CFBundleVersion</key><string>1</string>
<key>LSMinimumSystemVersion</key><string>14.0</string>
<key>NSHighResolutionCapable</key><true/>
</dict></plist>
PLIST
codesign --force --sign - "$APP"
echo "Built: $APP"
