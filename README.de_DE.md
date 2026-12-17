# Programmiersprache Zunder (`v1.0.0-alpha.83`)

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
| `colors` | Zunder-Lib | See `COMMANDS.md` |
| `physics` | Zunder-Lib | See `COMMANDS.md` |
