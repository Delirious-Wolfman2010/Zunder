#!/usr/bin/env bash

ensure_local_bin_path() {
  local line="export PATH=\"\$HOME/.local/bin:\$PATH\""
  for rc in "$HOME/.zshrc" "$HOME/.bash_profile" "$HOME/.bashrc"; do
    if [ -f "$rc" ] || [ "$rc" = "$HOME/.zshrc" ]; then
      grep -qxF "$line" "$rc" 2>/dev/null || printf "\n%s\n" "$line" >> "$rc"
    fi
  done
  case ":$PATH:" in
    *":$HOME/.local/bin:"*) ;;
    *) echo "Note: Run 'source ~/.zshrc' (or open a new Terminal tab) to use 'zunder'." ;;
  esac
}

if [ "${ZUNDER_BUILD_FROM_SOURCE:-0}" != "1" ] && [ "$(uname -s)" = "Darwin" ] && [ "$(uname -m)" = "arm64" ] && command -v curl >/dev/null 2>&1; then
  TMP_DL=$(mktemp -d)
  ZUNDER_VERSION="${ZUNDER_VERSION:-v1.0.0-alpha.79.1}"
  URL="https://github.com/Delirious-Wolfman2010/Zunder/releases/download/${ZUNDER_VERSION}/zunder-macos-arm64.tar.gz"
  if curl -fsSL "$URL" -o "$TMP_DL/zunder.tar.gz" 2>/dev/null && tar -xzf "$TMP_DL/zunder.tar.gz" -C "$TMP_DL" 2>/dev/null && chmod +x "$TMP_DL/zunder" "$TMP_DL/zunder-runtime" 2>/dev/null && [ -x "$TMP_DL/zunder" ]; then
    mkdir -p "$HOME/.local/bin" "$HOME/.local/share/zunder" "$HOME/Applications"
    for item in src examples studio.zunder; do
      if [ -e "$item" ]; then
        rm -rf "$HOME/.local/$item" "$HOME/.local/share/zunder/$item"
        cp -R "$item" "$HOME/.local/$item"
        cp -R "$item" "$HOME/.local/share/zunder/$item"
      fi
    done
    cp "$TMP_DL/zunder" "$HOME/.local/bin/zunder"
    [ -f "$TMP_DL/zunder-runtime" ] && cp "$TMP_DL/zunder-runtime" "$HOME/.local/bin/zunder-runtime"
    xattr -cr "$HOME/.local/bin/zunder" "$HOME/.local/bin/zunder-runtime" 2>/dev/null || true
    if command -v codesign >/dev/null 2>&1; then
      codesign --force --sign - "$HOME/.local/bin/zunder" >/dev/null 2>&1 || true
      [ -f "$HOME/.local/bin/zunder-runtime" ] && codesign --force --sign - "$HOME/.local/bin/zunder-runtime" >/dev/null 2>&1 || true
    fi
    if [ -d "$TMP_DL/Zunder.app" ]; then
      rm -rf "$HOME/Applications/Zunder.app"
      cp -R "$TMP_DL/Zunder.app" "$HOME/Applications/Zunder.app"
      xattr -dr com.apple.quarantine "$HOME/Applications/Zunder.app" 2>/dev/null || true
      /System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister -f "$HOME/Applications/Zunder.app"
    fi
    VSIX_PATH="vscode-extension/zunder-lang.vsix"
    if [ -d "vscode-extension" ] && [ -f scripts/pack_vsix.py ]; then
      python3 scripts/pack_vsix.py >/dev/null 2>&1 || true
    fi
    if [ ! -f "$VSIX_PATH" ]; then
VSIX_URL="https://github.com/Delirious-Wolfman2010/Zunder/releases/download/${ZUNDER_VERSION}/zunder-lang.vsix"
      if curl -fsSL "$VSIX_URL" -o "$TMP_DL/zunder-lang.vsix" 2>/dev/null; then
        VSIX_PATH="$TMP_DL/zunder-lang.vsix"
      fi
    fi
    if [ -f "$VSIX_PATH" ]; then
      for editor_bin in "$(command -v code || true)" "/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code" "$(command -v cursor || true)" "/Applications/Cursor.app/Contents/Resources/app/bin/cursor"; do
        [ -n "$editor_bin" ] && [ -x "$editor_bin" ] && "$editor_bin" --install-extension "$VSIX_PATH" --force >/dev/null 2>&1 || true
      done
    fi
    rm -rf "$TMP_DL"
    ensure_local_bin_path
    echo "Installed prebuilt Zunder (macos-arm64)!"
    exit 0
  fi
  rm -rf "$TMP_DL"
fi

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

if [[ "$OSTYPE" == "darwin"* ]] && { [ ! -f bin/zunder-runtime ] || [ src/runtime.swift -nt bin/zunder-runtime ] || [ "$1" = "--rebuild" ]; }; then
    if command -v swiftc >/dev/null 2>&1; then
        rm -f bin/zunder-runtime
        swiftc src/runtime.swift -o bin/zunder-runtime
    fi
fi
[ -f bin/zunder-runtime ] && chmod +x bin/zunder-runtime
if [[ "$OSTYPE" == "darwin"* ]] && [ -f bin/zunder-runtime ]; then
    RT_APP="bin/ZunderRuntime.app"
    mkdir -p "$RT_APP/Contents/MacOS" "$RT_APP/Contents/Resources"
    cp bin/zunder-runtime "$RT_APP/Contents/MacOS/zunder-runtime"
    chmod +x "$RT_APP/Contents/MacOS/zunder-runtime"
    [ -f src/assets/zunder.icns ] && cp src/assets/zunder.icns "$RT_APP/Contents/Resources/zunder.icns"
    cat > "$RT_APP/Contents/Info.plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>CFBundleExecutable</key><string>zunder-runtime</string>
  <key>CFBundleIdentifier</key><string>dev.zunder.runtime</string>
  <key>CFBundleIconFile</key><string>zunder</string>
  <key>CFBundleName</key><string>Zunder</string>
  <key>CFBundlePackageType</key><string>APPL</string>
</dict></plist>
PLIST
    if command -v codesign >/dev/null 2>&1; then
        codesign --force --sign - bin/zunder >/dev/null 2>&1 || true
        codesign --force --sign - bin/zunder-runtime >/dev/null 2>&1 || true
        codesign --force --deep --sign - "$RT_APP" >/dev/null 2>&1 || true
    fi
    /System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister -f "$RT_APP" >/dev/null 2>&1 || true
fi

if [ -d "vscode-extension" ]; then
    rm -rf "$HOME/.vscode/extensions/zunder-lang" "$HOME/.vscode/extensions/zunder-lang-dev"
    [ -f scripts/pack_vsix.py ] && python3 scripts/pack_vsix.py >/dev/null 2>&1 || true
    if [ -f vscode-extension/zunder-lang.vsix ]; then
        for editor_bin in "$(command -v code || true)" "/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code" "$(command -v cursor || true)" "/Applications/Cursor.app/Contents/Resources/app/bin/cursor"; do
            [ -n "$editor_bin" ] && [ -x "$editor_bin" ] && "$editor_bin" --install-extension vscode-extension/zunder-lang.vsix --force >/dev/null 2>&1 || true
        done
    fi
fi
echo "Installed Zunder CLI & VS Code Extension (v$(grep -oE "1\.0\.0-alpha\.[0-9]+" src/main.zig | head -n1))!"

if [ "$(uname -s)" = "Darwin" ] && command -v swiftc >/dev/null 2>&1; then
  APP="$HOME/Applications/Zunder.app"
  mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
  [ -f src/assets/zunder.icns ] && cp src/assets/zunder.icns "$APP/Contents/Resources/zunder.icns"
  cat > "$APP/Contents/Info.plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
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


ensure_local_bin_path
