# Zunder Programming Language (`v1.0.0-alpha.100`)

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
| `zunder autoUpdate [enable\|disable\|status\|run]` | `-aU` | Schedule daily 6:00 AM updates from GitHub (auto-locates Zunder folder) |
| `zunder devBuild` | `-dB` | Run update, test suite, and launch Zunder Studio |
| `zunder clean` | `-C` | Remove generated HTML files |
| `zunder version` | `-v` | Print installed Zunder version |
| `zunder help [--lang de_DE]` | `-h` | Show CLI help (`en_US` or `de_DE`) |

- Run `zunder -e drums` to launch the 16-step, 6-track drum machine (`30`–`300` BPM with `±1`, `±5`, `±10`, and `±25` controls).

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
* **Control Flow & Functions:** `if cond` / `if !flag` `... elif cond2 ... else ... end`, `repeat n [as i] ... end`, `useCanvas`, `assertEq`, `assertTrue`, `while cond ... end`, `each item in list ... end`, `break`, `continue`, `try ... catch ... end`, `fn name arg1 arg2 ... end`, `call name 1 2`, `callOut out fn 1 2`, `return val`, `toNum`, `toStr`, `typeOf`

## Standard Libraries (`use "..."`)

| Library | Type | Commands & Constants Included |
| :--- | :--- | :--- |
| `ui` | Built-in | `alertBox`, `avatar`, `badge`, `bg`, `box`, `button`, `card`, `checkbox`, `clear`, `closeModal`, `codeBlock`, `color`, `colorInput`, `cursor`, `dateInput`, `divider`, `editor`, `focus`, `frame`, `goTo`, `heading`, `hide`, `hud`, `image`, `input`, `link`, `modal`, `navLink`, `numberInput`, `page`, `progress`, `row`, `scrollTo`, `select`, `show`, `slider`, `spacer`, `spinner`, `subheading`, `text`, `textarea`, `theme`, `toggle`, `windowTitle` |
| `canvas` | Built-in | `arc`, `burst`, `canvas`, `checkTileHit`, `circle`, `clearCanvas`, `clearShadow2D`, `drawAnimSprite`, `drawGrid`, `drawSprite`, `drawTileMap`, `ellipse`, `imageCanvas`, `line`, `poly`, `rect`, `restoreCanvas`, `rotateCanvas`, `roundRect`, `saveCanvas`, `scaleCanvas`, `setAlpha`, `setLineWidth`, `setShadow2D`, `star`, `strokeRect`, `textCanvas`, `translateCanvas`, `triangle` |
| `threeD` | Built-in | `ambientLight`, `capsule`, `checkHit3D`, `cloneObj`, `cone`, `cube`, `cylinder`, `dirLight`, `distance3D`, `followObj3D`, `fullScene`, `getPos3D`, `hemiLight`, `hideObj`, `lookAt`, `lookAtObj`, `moveObj`, `orbitCamera3D`, `plane`, `pointLight`, `removeObj`, `ring3D`, `rotateObj`, `scaleObj`, `scene`, `setCamera`, `setColor3D`, `setFog`, `setGlow`, `setOpacity3D`, `setPos`, `setShadow`, `setSky`, `setTexture3D`, `setWireframe`, `shakeCamera3D`, `showObj`, `sphere`, `spotLight`, `torus` |
| `input` | Built-in | `every`, `getMousePos`, `getWindowSize`, `isKeyDown`, `isMouseDown`, `onCanvasClick`, `onCanvasMove`, `onClick`, `onDoubleClick`, `onKeyDown`, `onKeyUp`, `onMouseDown`, `onMouseUp`, `onMove`, `onResize`, `onRightClick`, `onWheel`, `vibrate`, `wait` |
| `audio` | Built-in | `audioTime`, `beep`, `buzz`, `chord`, `clap`, `rim`, `tom`, `hihat`, `kick`, `muteAudio`, `noise`, `piano`, `playFreq`, `playMelody`, `setVolume`, `sfxCoin`, `sfxExplosion`, `sfxHit`, `sfxJump`, `sfxLaser`, `sfxPowerup`, `sfxWin`, `snare`, `stopAudio , stopVoice`, `sweep`, `tone`, `unmuteAudio` |
| `net` | Built-in | `apiReply`, `base64Decode`, `base64Encode`, `callRoute`, `compileZunder`, `copy`, `delCookie`, `fetchJson`, `formatDate`, `getCookie`, `hashStr`, `httpGet`, `httpPost`, `load`, `notify`, `nowISO`, `onRoute`, `openUrl`, `parseJson`, `paste`, `queryParam`, `save`, `setCookie`, `time`, `toJson`, `urlDecode`, `urlEncode`, `uuid` |
| `str` | Built-in | `appendStr`, `camelCase`, `capitalize`, `charAt`, `charCode`, `contains`, `countSubstr`, `endsWith`, `formatNum`, `hasMinLength`, `indexOf`, `isAlnum`, `isAlpha`, `isDigit`, `isEmail`, `isUrl`, `joinStr`, `kebabCase`, `lines`, `padEnd`, `padStart`, `regexMatch`, `regexReplace`, `repeatStr`, `replaceStr`, `reverseStr`, `slice`, `snakeCase`, `splitStr`, `startsWith`, `stripHtml`, `titleCase`, `toLower`, `toUpper`, `trimStr`, `words` |
| `fs` | Built-in | `appendFile`, `deleteFile`, `fileExists`, `openFileDialog`, `pathBase`, `pathDir`, `pathExt`, `pathJoin`, `readFile`, `readJson`, `saveFileDialog`, `writeFile`, `writeJson` |
| `sys` | Built-in | `execCmd`, `exitApp`, `getArgs`, `getLanguage`, `getPlatform`, `getUserAgent`, `isOnline`, `printLine`, `screenHeight`, `screenWidth` |
| `math` | Built-in | `abs`, `acos`, `angle2D`, `asin`, `atan`, `atan2`, `cToF`, `clamp`, `clampNum`, `cos`, `cosh`, `degToRad`, `dist2D`, `dist3D`, `exp`, `fToC`, `factorial`, `gcd`, `hypot`, `invLerp`, `isPrime`, `kgToLb`, `kmToMi`, `lbToKg`, `lcm`, `lerp`, `lerpNum`, `log`, `log10`, `log2`, `max`, `miToKm`, `min`, `radToDeg`, `random`, `randomFloat`, `randomInt`, `remap`, `sign`, `sin`, `sinh`, `sqrt`, `tan`, `tanh` |
| `anim` | Built-in | `damp`, `easeInCubic`, `easeInElastic`, `easeInOutCubic`, `easeInOutQuad`, `easeInQuad`, `easeOutBounce`, `easeOutCubic`, `easeOutElastic`, `easeOutQuad`, `moveTowards`, `pingPong`, `pulse`, `shake`, `smootherstep`, `smoothstep`, `spring`, `tween`, `wave` |
| `colors` | Zunder Lib | `colorAmber`, `colorBlack`, `colorCrimson`, `colorCyan`, `colorEmerald`, `colorGold`, `colorIndigo`, `colorLime`, `colorOrange`, `colorPink`, `colorRose`, `colorSky`, `colorSlate`, `colorTeal`, `colorViolet`, `colorWhite` |
| `physics` | Zunder Lib | `applyDrag`, `applyGravity`, `bounceBounds`, `checkBoxHit`, `checkCircleHit`, `keepInBounds`, `pointInBox`, `pointInCircle` |

## Attribution

Copyright (c) 2026 StriderTheLiar (Delirious-Wolfman2010)

- Run `zunder -e calculator` to launch the **Zunder ZG-1** graphing calculator running **ZunderOS 1.0** (`DEG`/`RAD` trig, `A`–`Z` `STO▸`/`RCL` registers, `DEC-10`/`FIX4`/`SCI` display modes, and `FN=`/`TRACE` plotting).
