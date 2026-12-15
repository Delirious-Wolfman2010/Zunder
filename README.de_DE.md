# Programmiersprache Zunder (`v1.0.0-alpha.79.1`)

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
| `zunder devBuild` | `-dB` | Update, Testreihe und Zunder Studio ausführen |
| `zunder clean` | `-C` | Erzeugte HTML-Dateien entfernen |
| `zunder version` | `-v` | Installierte Zunder-Version anzeigen |
| `zunder help [--lang de_DE]` | `-h` | CLI-Hilfe anzeigen (`en_US` oder `de_DE`) |

## Kernbefehle der Sprache (Immer verfügbar)
* **Importe & Metadaten:** `use "lib"`, `title "Titel"`, `icon "logo.png"`
* **Variablen & Reaktive UI:** `let x = 10` (oder `let x to 10`), `watch x`, `"hallo {x}"` (`\{` zum Maskieren)
* **Mathematik:** `add x 5`, `sub x 2`, `mul x 3`, `div x 2`, `mod x 2`, `pow x 3`, `floor x`, `ceil x`, `round x`
* **Listen:** `list items`, `push items wert`, `get out items idx`, `remove items idx`, `len out items`, `clearList items`
* **Kontrollfluss & Funktionen:** `if bed` / `if !flag` `... elif bed2 ... else ... end`, `repeat n ... end`, `while bed ... end`, `each item in list ... end`, `fn name arg1 arg2 ... end`, `call name 1 2`, `return wert`

## Standardbibliotheken (`use "..."`)

| Bibliothek | Typ | Enthaltene Befehle & Konstanten |
| :--- | :--- | :--- |
| `ui` | Integriert | `heading`, `subheading`, `text`, `box`, `card`, `row`, `hud`, `page`, `navLink`, `goTo`, `button`, `input`, `editor`, `frame`, `slider`, `select`, `checkbox`, `image`, `link`, `color`, `bg`, `cursor`, `clear`, `windowTitle`, `progress`, `divider`, `badge`, `theme` |
| `canvas` | Integriert | `canvas`, `rect`, `circle`, `imageCanvas`, `line`, `poly`, `clearCanvas`, `textCanvas`, `strokeRect` |
| `threeD` | Integriert | `scene`, `fullScene`, `cube`, `sphere`, `floor`, `pointLight`, `setPos`, `moveObj`, `rotateObj`, `scaleObj`, `checkHit3D`, `setCamera`, `lookAt`, `removeObj`, `setColor3D`, `getPos3D`, `ambientLight`, `dirLight`, `setShadow`, `setTexture3D`, `setFog`, `setSky`, `setGlow` |
| `input` | Integriert | `onKeyDown`, `onKeyUp`, `isKeyDown`, `onClick`, `onMove`, `onCanvasClick`, `onCanvasMove`, `every`, `wait` |
| `audio` | Integriert | `beep`, `buzz`, `tone`, `stopAudio` |
| `net` | Integriert | `save`, `load`, `fetchJson`, `parseJson`, `toJson`, `copy`, `paste`, `compileZunder`, `openUrl`, `notify`, `time`, `onRoute`, `apiReply`, `callRoute` |
| `str` | Integriert | `charAt`, `slice`, `startsWith`, `indexOf`, `charCode`, `appendStr`, `splitStr`, `trimStr`, `toLower`, `toUpper`, `replaceStr`, `contains`, `joinStr` |
| `fs` | Integriert | `readFile`, `writeFile`, `fileExists`, `openFileDialog`, `saveFileDialog` |
| `sys` | Integriert | `getArgs`, `execCmd`, `printLine`, `exitApp` |
| `math` | Integriert | `random`, `min`, `max`, `abs`, `sqrt`, `sin`, `cos`, `tan`, `atan2`, `clamp`, `lerp` |
| `anim` | Built-in | `tween`, `pulse`, `spring`, `shake` |
| `colors` | Zunder-Lib | `colorSky`, `colorEmerald`, `colorRose`, `colorAmber`, `colorViolet`, `colorSlate`, `colorGold`, `colorOrange` |
| `physics` | Zunder-Lib | `checkBoxHit`, `checkCircleHit`, `keepInBounds` |
| `sfx` | Zunder-Lib | `sfxCoin`, `sfxHit`, `sfxJump`, `sfxPowerup`, `sfxWin` |
| `camera3D` | Zunder-Lib | `orbitCamera3D` |
| `convert` | Zunder-Lib | `cToF`, `fToC` |
| `validate` | Zunder-Lib | `hasMinLength` |
| `mathPlus` | Zunder-Lib | `clampNum`, `lerpNum` |
| `easing` | Zunder-Lib | `easeInQuad`, `easeOutQuad` |
| `particles` | Zunder-Lib | `burst` |
| `sprites` | Zunder Lib | `drawSprite`, `drawAnimSprite`, `drawTileMap`, `checkTileHit` |
