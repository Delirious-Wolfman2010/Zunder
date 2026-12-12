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
