#!/usr/bin/env bash
set -e
mkdir -p bin "$HOME/.local/bin"

if [ ! -f bin/zunder ] || [ "$1" = "--rebuild" ] || command -v zig >/dev/null 2>&1; then
    if command -v zig >/dev/null 2>&1; then
        zig build
        rm -f bin/zunder
        cp zig-out/bin/zunder bin/zunder
    else
        echo "Error: Precompiled bin/zunder not found and Zig is not installed."
        exit 1
    fi
fi

chmod +x bin/zunder
ln -sf "$(pwd)/bin/zunder" "$HOME/.local/bin/zunder"

if [[ "$OSTYPE" == "darwin"* ]] && { [ ! -f bin/zunder-runtime ] || [ "$1" = "--rebuild" ]; }; then
    if command -v swiftc >/dev/null 2>&1; then
        rm -f bin/zunder-runtime
        swiftc src/runtime.swift -o bin/zunder-runtime
    fi
fi
[ -f bin/zunder-runtime ] && chmod +x bin/zunder-runtime
if [[ "$OSTYPE" == "darwin"* ]] && command -v codesign >/dev/null 2>&1; then
    codesign --force --sign - bin/zunder >/dev/null 2>&1 || true
    [ -f bin/zunder-runtime ] && codesign --force --sign - bin/zunder-runtime >/dev/null 2>&1 || true
fi

if [ -d "$HOME/.vscode/extensions" ]; then
    rm -rf "$HOME/.vscode/extensions/zunder-lang" "$HOME/.vscode/extensions/zunder-dev.zunder-lang-"*
    CODE_BIN="$(command -v code || echo '/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code')"
    python3 scripts/pack_vsix.py >/dev/null 2>&1 || true
    if [ -x "$CODE_BIN" ] && [ -f vscode-extension/zunder-lang.vsix ]; then
        "$CODE_BIN" --install-extension vscode-extension/zunder-lang.vsix --force >/dev/null 2>&1 || true
    else
        EXT_DIR="$HOME/.vscode/extensions/zunder-dev.zunder-lang-1.0.0-alpha.42"
        mkdir -p "$EXT_DIR"
        cp -R vscode-extension/* "$EXT_DIR/"
    fi
fi
echo "Installed Zunder CLI & VS Code Extension (v$(grep -oE "1\.0\.0-alpha\.[0-9]+" src/main.zig | head -n1))!"

if [ "$(uname -s)" = "Darwin" ] && command -v swiftc >/dev/null 2>&1; then
  APP="$HOME/Applications/Zunder.app"
  mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
  [ -f src/assets/zunder.icns ] && cp src/assets/zunder.icns "$APP/Contents/Resources/zunder.icns"
  cat > "$APP/Contents/Info.plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://apple.com">
<plist version="1.0"><dict>
  <key>CFBundleExecutable</key><string>ZunderLauncher</string>
  <key>CFBundleIdentifier</key><string>dev.zunder.launcher</string>
  <key>CFBundleIconFile</key><string>zunder</string>
  <key>CFBundleName</key><string>Zunder</string>
  <key>CFBundlePackageType</key><string>APPL</string>
  <key>CFBundleDocumentTypes</key><array><dict>
    <key>CFBundleTypeName</key><string>Zunder Source</string>
    <key>CFBundleTypeRole</key><string>Viewer</string>
    <key>LSHandlerRank</key><string>Owner</string>
    <key>CFBundleTypeIconFile</key><string>zunder</string>
    <key>CFBundleTypeExtensions</key><array><string>zndr</string><string>zunder</string></array>
  </dict></array>
</dict></plist>
PLIST
  swiftc src/launcher.swift -o "$APP/Contents/MacOS/ZunderLauncher"
  /System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister -f "$APP"
fi
