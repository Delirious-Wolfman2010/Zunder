# Zunder Language for VS Code (`v1.0.0-alpha.81` / Extension `0.1.81`)

Official VS Code extension for the **Zunder Programming Language** (`.zunder` & `.zndr`) — featuring:
- **Smart Syntax Diagnostics & One-Click Quick Fixes (`Cmd+.`)**: Explains *why* a line is broken (misspelled commands with typo suggestions, missing `use "..."` imports, wrong argument counts, unclosed `if`/`fn`/`card` blocks, stray `end`, unclosed quotes) and offers instant auto-fixes.
- **Context-Aware Argument Autofill**: Type `use "canv"` + `Tab` → `"canvas"` (across all 21 built-in & standard libraries, plus `tone` waves, `theme` modes, `setTexture3D` styles, `cursor` styles, keys, variables, functions, 3D object IDs, and page IDs).
- **Tab-Stop Command Snippets & Live Signature Help**: Select any of the **192 Zunder commands** to jump across parameters with `Tab` while viewing live parameter hints and full examples on hover.
- **Zunder Studio Live Preview (`Cmd+Shift+P` → `Zunder: Open Live Preview`)** & custom Zunder themes + file icons.

---

# Zunder Programming Language (`v1.0.0-alpha.81`)

> **Sprache / Language:** [English (`en_US`)](README.md) · [Deutsch (`de_DE`)](README.de_DE.md)

**Zunder** (*"tinder"* in German) is a fast, readable programming language for building desktop UI apps, 2D canvas games, and 3D WebGL scenes—powered by the native **Zunder Compiler**. Supports both `.zunder` and `.zndr` source files.

## Installation
```bash
./install.sh
```

## CLI Commands (`zunder`)

| Command | Shorthand | Description |
| :--- | :--- | :--- |
| `zunder new <name>` | `-n` | Create a new Zunder project folder with `app.zndr` |
| `zunder run [file]` | `-r` | Compile and launch in a native desktop window |
| `zunder runScript <file>` | `-rS` | Run a `.zndr`/`.zunder` script headlessly in Terminal |
| `zunder build [file]` | `-b` | Compile to `index.html` |
| `zunder bundle <file> [out]` | `-B` | Export a standalone single-file HTML bundle |
| `zunder exportApp <file> [Name]` | `-eA` | Build a native desktop executable with custom icon |
| `zunder studio` | `-s` | Launch native Zunder Studio with live preview |
| `zunder examples [name]` | `-e` | List or run built-in example apps |
| `zunder libs` | `-l` | List all built-in and standard library modules |
| `zunder docs [cmd\|lib]` | `-D` | Show exact syntax usage, library, and examples for any command (see [COMMANDS.md](COMMANDS.md)) |
| `zunder check [file]` | `-c` | Validate syntax without writing HTML |
| `zunder test` | `-t` | Run automated tests across all libraries & examples |
| `zunder doctor` | `-d` | Verify compiler, runtime, and VS Code health |
| `zunder update` | `-u` | Pull updates and rebuild Zunder CLI & extension |
| `zunder devBuild` | `-dB` | Run update, test suite, and launch Zunder Studio |
| `zunder clean` | `-C` | Remove generated HTML files |
| `zunder version` | `-v` | Print installed Zunder version |
| `zunder help [--lang de_DE]` | `-h` | Show CLI help (`en_US` or `de_DE`) |

## Zunder Studio

Launch with `zunder studio` (or `zunder -s`).

- Edit `.zndr` / `.zunder` code on the left and check live output on the right.
- Pick a starter template to bootstrap UI, 2D canvas, or 3D scenes.
- Click **Open File** to pick a `.zndr` or `.zunder` file from the native file picker (no path typing); it loads into the editor and updates the preview.
- Click **Save File** to choose a folder and filename in the native save dialog (defaults to the current file, or `app.zndr` for unsaved code).
- Shortcuts: `Cmd+C/V/X/A` on macOS, `Ctrl+C/V/X/A` on Windows/Linux.

## Core Language Commands (Always Available)
* **Imports & Metadata:** `use "lib"`, `title "Title"`, `icon "logo.png"`
* **Variables & Reactive UI:** `let x = 10` (or `let x to 10`), `watch x`, `"hi {x}"` (`\{` to escape)
* **Math & Operators:** `+`, `-`, `*`, `/`, `%`, `+=`, `-=`, `*=`, `/=`, `%=`, `!`, `add x 5`, `sub x 2`, `mul x 3`, `div x 2`, `mod x 2`, `pow x 3`, `floor x`, `ceil x`, `round x`
* **Lists:** `list items`, `push items val`, `get out items idx`, `remove items idx`, `len out items`, `clearList items`, `sortList items`, `reverseList items`, `hasItem out items val`, `dict d`, `setKey d k v`, `getKey out d k`, `hasKey out d k`
* **Control Flow & Functions:** `if cond` / `if !flag` `... elif cond2 ... else ... end`, `repeat n ... end`, `while cond ... end`, `each item in list ... end`, `break`, `continue`, `try ... catch ... end`, `fn name arg1 arg2 ... end`, `call name 1 2`, `callOut out fn 1 2`, `return val`, `toNum`, `toStr`, `typeOf`

## Standard Libraries (`use "..."`)

| Library | Type | Commands & Constants Included |
| :--- | :--- | :--- |
| `ui` | Built-in | `heading`, `subheading`, `text`, `box`, `card`, `row`, `hud`, `page`, `navLink`, `goTo`, `button`, `input`, `editor`, `frame`, `slider`, `select`, `checkbox`, `image`, `link`, `color`, `bg`, `cursor`, `clear`, `windowTitle`, `progress`, `divider`, `badge`, `theme` |
| `canvas` | Built-in | `canvas`, `rect`, `circle`, `imageCanvas`, `line`, `poly`, `clearCanvas`, `textCanvas`, `strokeRect` |
| `threeD` | Built-in | `scene`, `fullScene`, `cube`, `sphere`, `floor`, `pointLight`, `setPos`, `moveObj`, `rotateObj`, `scaleObj`, `checkHit3D`, `setCamera`, `lookAt`, `removeObj`, `setColor3D`, `getPos3D`, `ambientLight`, `dirLight`, `setShadow`, `setTexture3D`, `setFog`, `setSky`, `setGlow` |
| `input` | Built-in | `onKeyDown`, `onKeyUp`, `isKeyDown`, `onClick`, `onMove`, `onCanvasClick`, `onCanvasMove`, `every`, `wait` |
| `audio` | Built-in | `beep`, `buzz`, `tone`, `stopAudio` |
| `net` | Built-in | `save`, `load`, `fetchJson`, `parseJson`, `toJson`, `copy`, `paste`, `compileZunder`, `openUrl`, `notify`, `time`, `onRoute`, `apiReply`, `callRoute` |
| `str` | Built-in | `charAt`, `slice`, `startsWith`, `indexOf`, `charCode`, `appendStr`, `splitStr`, `trimStr`, `toLower`, `toUpper`, `replaceStr`, `contains`, `joinStr` |
| `fs` | Built-in | `readFile`, `writeFile`, `fileExists`, `openFileDialog`, `saveFileDialog` |
| `sys` | Built-in | `getArgs`, `execCmd`, `printLine`, `exitApp` |
| `math` | Built-in | `random`, `min`, `max`, `abs`, `sqrt`, `sin`, `cos`, `tan`, `atan2`, `clamp`, `lerp` |
| `anim` | Built-in | `tween`, `pulse`, `spring`, `shake` |
| `colors` | Zunder Lib | `colorSky`, `colorEmerald`, `colorRose`, `colorAmber`, `colorViolet`, `colorSlate`, `colorGold`, `colorOrange` |
| `physics` | Zunder Lib | `checkBoxHit`, `checkCircleHit`, `keepInBounds` |
| `sfx` | Zunder Lib | `sfxCoin`, `sfxHit`, `sfxJump`, `sfxPowerup`, `sfxWin` |
| `camera3D` | Zunder Lib | `orbitCamera3D` |
| `convert` | Zunder Lib | `cToF`, `fToC` |
| `validate` | Zunder Lib | `hasMinLength` |
| `mathPlus` | Zunder Lib | `clampNum`, `lerpNum` |
| `easing` | Zunder Lib | `easeInQuad`, `easeOutQuad` |
| `particles` | Zunder Lib | `burst` |
| `sprites` | Zunder Lib | `drawSprite`, `drawAnimSprite`, `drawTileMap`, `checkTileHit` |

## Attribution

Copyright (c) 2026 StriderTheLiar (Delirious-Wolfman2010)
