# Programmiersprache Zunder (`v1.0.0-alpha.100`)

> **Sprache / Language:** [English (`en_US`)](README.md) · [Deutsch (`de_DE`)](README.de_DE.md)

**Zunder** ist eine schnelle, leicht lesbare Programmiersprache zum Erstellen von Desktop-Oberflächen, 2D-Canvas-Spielen und 3D-WebGL-Szenen – angetrieben vom nativen **Zunder Compiler**. Unterstützt sowohl `.zunder`- als auch `.zndr`-Dateien.

## Installation
```bash
./install.sh
```

## CLI-Befehle (`zunder`)

| Befehl | Kürzel | Beschreibung |
| :--- | :--- | :--- |
| `zunder new <name>` | `-n` | Neuen Zunder-Projektordner mit `app.zndr` erstellen |
| `zunder run [datei]` | `-r` | Kompilieren und in einem nativen Desktop-Fenster starten |
| `zunder runScript <datei>` | `-rS` | Ein `.zndr`/`.zunder`-Skript direkt im Terminal ausführen |
| `zunder build [datei]` | `-b` | In `index.html` kompilieren |
| `zunder bundle <datei> [ziel]` | `-B` | Eigenständige Einzeldatei-HTML exportieren |
| `zunder exportApp <datei> [Name]` | `-eA` | Natives Desktop-Programm mit eigenem Symbol erstellen |
| `zunder studio` | `-s` | Natives Zunder Studio mit Live-Vorschau starten |
| `zunder examples [name]` | `-e` | Enthaltene Beispielprogramme auflisten oder starten |
| `zunder libs` | `-l` | Alle integrierten und Zunder-Bibliotheken auflisten |
| `zunder check [datei]` | `-c` | Syntax prüfen, ohne HTML zu schreiben |
| `zunder test` | `-t` | Automatisierte Tests für alle Bibliotheken & Beispiele ausführen |
| `zunder doctor` | `-d` | Compiler-, Laufzeit- und VS-Code-Status prüfen |
| `zunder update` | `-u` | Aktualisierungen abrufen und Zunder CLI neu bauen |
| `zunder autoUpdate [enable\|disable\|status\|run]` | `-aU` | Taegliche 6:00-Uhr-Updates von GitHub einrichten (findet Zunder-Ordner automatisch) |
| `zunder devBuild` | `-dB` | Update, Testreihe und Zunder Studio ausführen |
| `zunder clean` | `-C` | Erzeugte HTML-Dateien entfernen |
| `zunder version` | `-v` | Installierte Zunder-Version anzeigen |
| `zunder help [--lang de_DE]` | `-h` | CLI-Hilfe anzeigen (`en_US` oder `de_DE`) |

## Kernbefehle der Sprache (Immer verfügbar)
* **Importe & Metadaten:** `use "lib"`, `title "Titel"`, `icon "logo.png"`
* **Variablen & Reaktive UI:** `let x = 10` (oder `let x to 10`), `watch x`, `"hallo {x}"` (`\{` zum Maskieren)
* **Mathematik:** `add x 5`, `sub x 2`, `mul x 3`, `div x 2`, `mod x 2`, `pow x 3`, `floor x`, `ceil x`, `round x`
* **Listen:** `list items`, `push items wert`, `get out items idx`, `remove items idx`, `len out items`, `clearList items`
* **Kontrollfluss & Funktionen:** `if bed` / `if !flag` `... elif bed2 ... else ... end`, `repeat n [as i] ... end`, `useCanvas`, `assertEq`, `assertTrue`, `while bed ... end`, `each item in list ... end`, `fn name arg1 arg2 ... end`, `call name 1 2`, `return wert`

## Standardbibliotheken (`use "..."`)

| Bibliothek | Typ | Enthaltene Befehle & Konstanten |
| :--- | :--- | :--- |
| `ui` | Integriert | `alertBox`, `avatar`, `badge`, `bg`, `box`, `button`, `card`, `checkbox`, `clear`, `closeModal`, `codeBlock`, `color`, `colorInput`, `cursor`, `dateInput`, `divider`, `editor`, `focus`, `frame`, `goTo`, `heading`, `hide`, `hud`, `image`, `input`, `link`, `modal`, `navLink`, `numberInput`, `page`, `progress`, `row`, `scrollTo`, `select`, `show`, `slider`, `spacer`, `spinner`, `subheading`, `text`, `textarea`, `theme`, `toggle`, `windowTitle` |
| `canvas` | Integriert | `arc`, `burst`, `canvas`, `checkTileHit`, `circle`, `clearCanvas`, `clearShadow2D`, `drawAnimSprite`, `drawGrid`, `drawSprite`, `drawTileMap`, `ellipse`, `imageCanvas`, `line`, `poly`, `rect`, `restoreCanvas`, `rotateCanvas`, `roundRect`, `saveCanvas`, `scaleCanvas`, `setAlpha`, `setLineWidth`, `setShadow2D`, `star`, `strokeRect`, `textCanvas`, `translateCanvas`, `triangle` |
| `threeD` | Integriert | `ambientLight`, `capsule`, `checkHit3D`, `cloneObj`, `cone`, `cube`, `cylinder`, `dirLight`, `distance3D`, `followObj3D`, `fullScene`, `getPos3D`, `hemiLight`, `hideObj`, `lookAt`, `lookAtObj`, `moveObj`, `orbitCamera3D`, `plane`, `pointLight`, `removeObj`, `ring3D`, `rotateObj`, `scaleObj`, `scene`, `setCamera`, `setColor3D`, `setFog`, `setGlow`, `setOpacity3D`, `setPos`, `setShadow`, `setSky`, `setTexture3D`, `setWireframe`, `shakeCamera3D`, `showObj`, `sphere`, `spotLight`, `torus` |
| `input` | Integriert | `every`, `getMousePos`, `getWindowSize`, `isKeyDown`, `isMouseDown`, `onCanvasClick`, `onCanvasMove`, `onClick`, `onDoubleClick`, `onKeyDown`, `onKeyUp`, `onMouseDown`, `onMouseUp`, `onMove`, `onResize`, `onRightClick`, `onWheel`, `vibrate`, `wait` |
| `audio` | Integriert | `audioTime`, `beep`, `buzz`, `chord`, `clap`, `rim`, `tom`, `hihat`, `kick`, `muteAudio`, `noise`, `piano`, `playFreq`, `playMelody`, `setVolume`, `sfxCoin`, `sfxExplosion`, `sfxHit`, `sfxJump`, `sfxLaser`, `sfxPowerup`, `sfxWin`, `snare`, `stopAudio , stopVoice`, `sweep`, `tone`, `unmuteAudio` |
| `net` | Integriert | `apiReply`, `base64Decode`, `base64Encode`, `callRoute`, `compileZunder`, `copy`, `delCookie`, `fetchJson`, `formatDate`, `getCookie`, `hashStr`, `httpGet`, `httpPost`, `load`, `notify`, `nowISO`, `onRoute`, `openUrl`, `parseJson`, `paste`, `queryParam`, `save`, `setCookie`, `time`, `toJson`, `urlDecode`, `urlEncode`, `uuid` |
| `str` | Integriert | `appendStr`, `camelCase`, `capitalize`, `charAt`, `charCode`, `contains`, `countSubstr`, `endsWith`, `formatNum`, `hasMinLength`, `indexOf`, `isAlnum`, `isAlpha`, `isDigit`, `isEmail`, `isUrl`, `joinStr`, `kebabCase`, `lines`, `padEnd`, `padStart`, `regexMatch`, `regexReplace`, `repeatStr`, `replaceStr`, `reverseStr`, `slice`, `snakeCase`, `splitStr`, `startsWith`, `stripHtml`, `titleCase`, `toLower`, `toUpper`, `trimStr`, `words` |
| `fs` | Integriert | `appendFile`, `deleteFile`, `fileExists`, `openFileDialog`, `pathBase`, `pathDir`, `pathExt`, `pathJoin`, `readFile`, `readJson`, `saveFileDialog`, `writeFile`, `writeJson` |
| `sys` | Integriert | `execCmd`, `exitApp`, `getArgs`, `getLanguage`, `getPlatform`, `getUserAgent`, `isOnline`, `printLine`, `screenHeight`, `screenWidth` |
| `math` | Integriert | `abs`, `acos`, `angle2D`, `asin`, `atan`, `atan2`, `cToF`, `clamp`, `clampNum`, `cos`, `cosh`, `degToRad`, `dist2D`, `dist3D`, `exp`, `fToC`, `factorial`, `gcd`, `hypot`, `invLerp`, `isPrime`, `kgToLb`, `kmToMi`, `lbToKg`, `lcm`, `lerp`, `lerpNum`, `log`, `log10`, `log2`, `max`, `miToKm`, `min`, `radToDeg`, `random`, `randomFloat`, `randomInt`, `remap`, `sign`, `sin`, `sinh`, `sqrt`, `tan`, `tanh` |
| `anim` | Integriert | `damp`, `easeInCubic`, `easeInElastic`, `easeInOutCubic`, `easeInOutQuad`, `easeInQuad`, `easeOutBounce`, `easeOutCubic`, `easeOutElastic`, `easeOutQuad`, `moveTowards`, `pingPong`, `pulse`, `shake`, `smootherstep`, `smoothstep`, `spring`, `tween`, `wave` |
| `colors` | Zunder-Lib | `colorAmber`, `colorBlack`, `colorCrimson`, `colorCyan`, `colorEmerald`, `colorGold`, `colorIndigo`, `colorLime`, `colorOrange`, `colorPink`, `colorRose`, `colorSky`, `colorSlate`, `colorTeal`, `colorViolet`, `colorWhite` |
| `physics` | Zunder-Lib | `applyDrag`, `applyGravity`, `bounceBounds`, `checkBoxHit`, `checkCircleHit`, `keepInBounds`, `pointInBox`, `pointInCircle` |

- Starte `zunder -e drums` für die 16-Step-Drum-Machine mit 6 Spuren (`30`–`300` BPM mit `±1`, `±5`, `±10` und `±25`).

- Mit `zunder -e calculator` startet der Grafikrechner **Zunder ZG-1** mit **ZunderOS 1.0** (`DEG`/`RAD`-Trigonometrie, `A`–`Z`-Register mit `STO▸`/`RCL`, `DEC-10`/`FIX4`/`SCI`-Anzeigemodi sowie `FN=`/`TRACE`-Plots).
