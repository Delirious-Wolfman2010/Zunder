## [1.0.0-beta.2] - 2026-12-22
### Hinzugefügt
- **Datenstrukturen & Punktzugriff**: `struct`, `make`, `setField` und verketteter Punktzugriff (`player.pos.x`) in Ausdrücken und `{obj.field}`-String-Interpolation hinzugefügt.
- **Erweiterte Fehlerdiagnose**: Levenshtein-Tippfehlervorschläge („Meintest du...?“) sowie exakte Quellzeile und `^`-Spaltenzeiger ergänzt.
- **Native macOS-Fenstersteuerung**: `setWindowSize`, `centerWindow`, `setFullscreen`, `setAlwaysOnTop` und natives Drag-and-Drop (`onFileDrop`) in `runtime.swift` integriert.
- **Neue Standardbibliotheken (`db`, `charts`, `gamepad`)**: Persistente Speicherung (`dbOpen`/`dbSet`/`dbGet`), Canvas-Diagramme (`barChart`/`lineChart`/`pieChart`/`sparkline`) und Controller-Unterstützung hinzugefügt.
- **Zunder Studio & VS Code**: Neue Vorlagen (`Charts & DB`, `File Drop`), aktualisierte Befehlsreferenz (`437` Befehle) sowie aktualisierte VS-Code-Syntax und Snippets.

## [v1.0.0-beta.1] - 2026-12-21
- **Erster oeffentlicher Beta-Meilenstein (`v1.0.0-beta.1`):** Nativer Zig-Compiler, 415 dokumentierte Befehle, Headless-Runtime-Shims, eigenstaendiger HTML-Bundle-Export und VS-Code-Erweiterung (`0.2.1`) verifiziert.
- Native macOS-Vollbild-Unterstuetzung (`ZUNDER_FULLSCREEN=1` / `--fullscreen`) in `zunder-runtime` hinzugefuegt.
- Plattformuebergreifenden taeglichen **6:00-Uhr**-GitHub-Auto-Updater (`zunder autoUpdate` / `-aU` ueber `scripts/auto_update.py`) mit automatischer Suche nach dem `Zunder`-Ordner auf dem gesamten Computer und Schutz vor ungesicherten lokalen Aenderungen hinzugefuegt.

## [v1.0.0-alpha.100] - 2026-12-21
- 100. Alpha-Meilenstein: Nativer Compiler, 414 dokumentierte Befehle, Headless-Runtime-Shims, VS-Code-Erweiterung und eigenstaendiger Bundle-Export verifiziert.

## [v1.0.0-alpha.99] - 2026-12-21
- scripts/release.py mit bump_version.py und pack_vsix.py vereinheitlicht und den eigenstaendigen HTML-Bundle-Export verifiziert.

## [v1.0.0-alpha.98] - 2026-12-21
- `vscode-extension/command_docs.json`, `COMMANDS.md` und `vscode-extension/README.md` mit allen 414 Dokumentations-Eintraegen aus `src/command_docs.zig` synchronisiert.
- `vscode-extension/zunder-lang.vsix` (`0.1.98`) mit aktualisierter Befehlsreferenz neu paketiert.

## [v1.0.0-alpha.97] - 2026-12-21
- Pruefung `docs:no_placeholder_stubs` und zusaetzliche zeilengenaue Negativtests (`stray_else`, `unclosed_while`) zu `zunder test` (`-t`) hinzugefuegt.
- Headless-UI-Widget-Tests (`card`, `heading`, `text`, `watch`, `button`) in `scripts/test_beta_readiness.zndr` ergaenzt.

## [v1.0.0-alpha.96] - 2026-12-21
- `scripts/bump_version.py` auf `src/VERSION` aktualisiert (unterstuetzt Alpha- und Beta-Tags).
- `scripts/test_beta_readiness.zndr` um End-to-End-Tests fuer `str`, `math` und `fs` erweitert.

## v1.0.0-alpha.95 (2026-12-21)

### Zunder ZG-1 Taschenrechner (ZunderOS 1.0)
- Gehäuse und Beschriftung auf `Zunder ZG-1` mit `ZunderOS 1.0` sowie den Tasten `FN=`, `HUB` und `RUN` umgestellt.
- `DEG`/`RAD`-Trigonometrie, `A`–`Z`-Registerspeicher (`STO▸`) und Abruf (`RCL` über `2nd` + `STO▸`) sowie Live-Umschaltung zwischen `DEC-10`, `FIX4` und `SCI` in `MODE` ergänzt.
- `FN=`-Kurvendarstellung und `TRACE`-Auswertung über `window.__ti84Eval` vereinheitlicht und `scripts/test_zg1_firmware.mjs` hinzugefügt.

- `call` vor eingebauten Standardbibliotheks-Befehlen (`cToF`, `fToC`, `sfxCoin`, `orbitCamera3D` usw.) wird automatisch direkt aufgelöst.
- Dateipfade ohne `.zndr`- oder `.zunder`-Endung werden in den CLI-Dateibefehlen (`-r`, `-b`, `-c`, `-B`, `-eA`) automatisch gefunden.

## v1.0.0-alpha.93 (2026-12-21)

- `zunder -e` / `zunder examples` findet Beispiele jetzt anhand des Namens mit oder ohne `.zndr`- / `.zunder`-Endung.
- Redundante Test- und Demo-Beispiele sowie `game3d` vorerst entfernt.
- Beispiel `focus_timer` in `alarm` umbenannt.

## `v1.0.0-alpha.87` (`2026-12-19`)

## `v1.0.0-alpha.92`

- useCanvas clear, VS-Code-Snippet für useCanvas, Beispieltest canvas_reset und aktualisiertes VSIX-Paket ergänzt.

## `v1.0.0-alpha.91`

- useCanvas none, Studio-Button Assert Demo sowie Versions- und Grammatikprüfungen in zunder doctor ergänzt.

## `v1.0.0-alpha.90`

- Scrollen durch Leertaste und Pfeiltasten außerhalb editierbarer Eingabefelder deaktiviert.

## `v1.0.0-alpha.89`

- VS-Code-Grammatik/Snippets und COMMANDS.md abgeglichen sowie smoke_asserts.zndr und negative assertEq/assertTrue-Tests ergänzt.

## `v1.0.0-alpha.88`

- Zentrale src/VERSION, signaturbasierte Fehlerhinweise, Inline-Aufrufe, Klammer-Indexierung, repeat-as, useCanvas, clap/tom/rim, audioTime und Assertions ergänzt.

- `examples/drums.zndr` hinzugefügt: ein 16-Step-Drum-Sequencer mit 6 Spuren (`KICK`, `SNARE`, `HIHAT`, `CLAP`, `TOM`, `RIM`), anklickbaren Canvas-Pads und `Space` für Play/Pause.
- Live-BPM-Steuerung von `30`–`300` BPM mit `-25`, `-10`, `-5`, `-1`, `+1`, `+5`, `+10` und `+25` Tasten ergänzt.

## `v1.0.0-alpha.86` (`2026-12-19`)

- `zunder examples` / `zunder -e` filtert nun nach `.zunder`- und `.zndr`-Dateien und erkennt Beispielnamen sowie Dateinamen unabhängig von Groß-/Kleinschreibung.
- Alle Zunder-CLI-Unterbefehle bevorzugen nun das lokale Repository-Verzeichnis (`.`), sobald `examples` oder `src/lib` im aktuellen Arbeitsordner vorhanden ist.

## Polyphone Piano-Stimmen & chromatisches Klavier (`2026-12-19`)

- Optionale `voiceId`-Unterstützung für `piano freq dur [voiceId]` sowie `stopVoice id` mit ca. `0.5s` Ausklingzeit beim Loslassen einzelner Tasten hinzugefügt.
- `examples/piano.zndr` mit chromatischer Oktave (`C` bis `C+`, `S D F G H J K L` und `E R Y U I`), `ShiftLeft`/`ShiftRight`-Oktavumschaltung, Live-Tastenhervorhebung im Tastatur-Canvas, Anzeige aller aktuell gespielten Noten und `Space`-Sustain-Umschaltung ergänzt.

## v1.0.0-alpha.82 (2026-12-15)
- GitHub Actions Trusted Publishing-Workflow (`.github/workflows/publish-marketplace.yml`) für automatische VS Code Marketplace-Releases auf `main` hinzugefügt.
- Zunder Studio `Command Docs` um Live-Suchleiste und Kategorie-Filterbuttons (`All`, `Core`, `UI`, `Canvas`, `3D`, `Input`, `Audio`, `Net`, `Str/FS/Sys`, `Math/Anim`) erweitert.

## v1.0.0-alpha.81 (2026-12-15)
- Intelligente VS Code-Syntaxdiagnose mit konkreten Erklärungen und Ein-Klick-Quick-Fixes (`Cmd+.`) für Tippfehler, fehlende `use`-Importe, falsche Argumentanzahl und offene Blöcke hinzugefügt.
- `vscode-extension/README.md` (`0.1.81`) mit `v1.0.0-alpha.81` synchronisiert.

## v1.0.0-alpha.81 (2026-12-15)
- `vscode-extension/README.md` (`0.1.81`) mit `v1.0.0-alpha.81` synchronisiert und kontextbezogene Autovervollständigung, Tab-Stopp-Snippets sowie Live-Signaturhilfe dokumentiert.

## v1.0.0-alpha.80 (2026-12-15)
- `v1.0.0-alpha.80` (VS Code Marketplace `0.1.80`) mit kontextbezogener Argument-Autovervollständigung, Tab-Stopp-Snippets und 192-Befehle-Syntaxdokumentation veröffentlicht.

## v1.0.0-alpha.79 (2026-12-15)
- Ein-Befehl-Publisher für den VS Code Marketplace ohne externe Abhängigkeiten (`scripts/publish_marketplace.py`) hinzugefügt.

## v1.0.0-alpha.78 (2026-12-15)
- VS Code-Erweiterung um kontextbezogene Autovervollständigung für Argumente (`use "canv"` -> `canvas`, Wellenformen, Themes, 3D-Texturen, Cursor, Tasten), Dateisymbol-Vorschläge (Variablen, Funktionen, 3D-Objekt-IDs, Seiten-IDs) und Tab-Stopp-Snippets für alle 192 Befehle erweitert.

## v1.0.0-alpha.77 (2026-12-15)
- Vollständige Syntax-Dokumentation für alle 192 Befehle in VS Code (Hover, SignatureHelp, IntelliSense), Zunder Studio (`Command Docs`), `zunder docs` (`-D`) und `COMMANDS.md` hinzugefügt.
- Mehrstimmigen `chord`-Audio-Befehl, `spacer`-UI-Befehl und native macOS-Menüleiste hinzugefügt.

# Änderungsprotokoll (Changelog)

## v1.0.0-alpha.76

- `ambientLight`, `dirLight` (Weiche Schatten), `setShadow` und prozedurales `setTexture3D` (`checker`, `grid`, `stripes`, `noise`) zu `threeD` hinzugefügt.
- Standardbibliothek `sprites` (`drawSprite`, `drawTileMap`, `checkTileHit`) und dynamische Canvas-Auflösung in Hilfsfunktionen hinzugefügt.
- **HTML/JS prüfen**-Umschalter in Zunder Studio (`studio.zunder`) für Live-Inspektion der kompilierten Ausgabe hinzugefügt.

## v1.0.0-alpha.75

- `badge` und `progress` in `src/compiler.zig` reaktiv für `{var}`-Bindungen gemacht.
- `examples/synth_studio.zndr` mit Live-Badges für Welle & Oktave sowie 8-Step-Fortschrittsbalken aktualisiert.

## v1.0.0-alpha.74

- Großes Standardbibliotheks-Update: `progress`, `divider`, `badge`, `theme` (`ui`); `textCanvas`, `strokeRect` (`canvas`); `setColor3D`, `getPos3D` (`threeD`); `clamp`, `lerp` (`math`).
- `zunder exportApp` mit einheitlichen Dock- und Finder-Icons sowie `NSHighResolutionCapable` verbessert.

## v1.0.0-alpha.73

- `tone freq duration wave` (`sine`, `square`, `sawtooth`, `triangle`) zu `audio` und `windowTitle text` zu `ui` hinzugefügt (aktualisiert Tab-Titel und natives macOS-`NSWindow.title`).
- Live-Restzeit (`{display} — Focus Timer`) in `examples/focus_timer.zndr` in Fenster- und Dock-Titel eingeblendet.
- `windowTitle`, `tone`, `buzz` und `stopAudio` in `README.md`, `README.de_DE.md` und der VS-Code-Erweiterung dokumentiert.

## v1.0.0-alpha.72

- `bin/ZunderRuntime.app` (`dev.zunder.runtime`) in `install.sh` gebündelt (inkl. automatischem Neubau bei Änderungen an `src/runtime.swift`) und aus `zunder run` / `zunder studio` gestartet, damit macOS-Mitteilungen über anderen Apps und minimierten Fenstern erscheinen.
- `ZunderAppDelegate` um `UNUserNotificationCenterDelegate` (`willPresent` -> `[.banner, .sound]`) erweitert.

## v1.0.0-alpha.71

- `!important`-Sichtbarkeit für In-App-Toasts bei `notify` erzwungen, damit `.toast`-CSS-Übergänge sie nicht ausblenden.
- `zunderNotify` in `src/runtime.swift` registriert (`UNUserNotificationCenter` für `.app`-Bundles und `osascript` `display notification` für ungebündelte `zunder run`-Binaries).

## v1.0.0-alpha.70

- `buzz freq duration` (Rechteckwelle mit 55-Hz-AM-Rattern) zu `audio` hinzugefügt und `Breach` in `examples/focus_timer.zndr` auf 4x `880 Hz` (`0.15s`) umgestellt.
- Sichtbarkeit von `.toast` (`toast show`) korrigiert und `zunderNotify` in `src/runtime.swift` an macOS `UNUserNotificationCenter` angebunden.

## v1.0.0-alpha.69

- `notify`-`.toast` fest oben rechts in Zunder-Dark-Farben positioniert (`3.5s`) und `webkit.messageHandlers.zunderNotify`-Hook ergänzt.
- Schnelles, hohes Alarm-Preset `Breach` (insgesamt 8) zu `examples/focus_timer.zndr` hinzugefügt.

## v1.0.0-alpha.68

- `stopAudio` (`window._zOscs`, gemeinsamer `AudioContext`) und 1-/2-Argument-`notify` (In-App-Toast + `Notification`) tatsächlich in `src/compiler.zig` umgesetzt (korrigiert `.66`/`.67`).

## v1.0.0-alpha.67

- `stopAudio` (`window._zOscs`) und optionales 2-Argument-`notify title body` in `src/compiler.zig` umgesetzt (22/22 Tests bestehen).

## v1.0.0-alpha.66

- Aktive Oszillatoren in `window._zOscs` verfolgen und `stopAudio` zu `audio` hinzugefügt, damit Alarme mitten im Ton stoppen.
- Optionales `notify title body` mit 2 Argumenten zusätzlich zu `notify message` unterstützt.
- `Marimba`, `Radar` und `Fanfare` (insgesamt 7 Klingeltöne) in `examples/focus_timer.zndr` mit `stopAudio` und 2-Argument-`notify` ergänzt.

## v1.0.0-alpha.65

- Einzelne Nachricht an `notify` in `examples/focus_timer.zndr` übergeben, sodass alle 22 Tests bestehen.

## v1.0.0-alpha.64

- `beep`-Dauer in `examples/focus_timer.zndr` korrigiert (Sekunden statt Millisekunden), damit der Alarm nicht über 4 Minuten hängt.
- 4 mehrtönige Klingelton-Presets (`Chime`, `Pulse`, `Arcade`, `Gentle`), `Preview`, stoppbare Wiederholung (`Stop Alarm`) und Desktop-`notify` bei Ablauf ergänzt.

## v1.0.0-alpha.63

- Frequenz und Dauer (`beep 880 250`) in `examples/focus_timer.zndr` übergeben, damit `beep` nicht das folgende `end` liest (22/22 Tests bestehen).

## v1.0.0-alpha.62

- `toNum`-Anweisungssyntax in `examples/focus_timer.zndr` korrigiert (`toNum parsed customMins`), sodass alle 22 Tests bestehen.

## v1.0.0-alpha.61

- `"floor"` aus `three_cmds` in `src/compiler.zig` entfernt, damit mathematisches `floor x` ohne `use "threeD"` funktioniert, während 3D-`floor "id" ...` erhalten bleibt.
- `examples/focus_timer.zndr` mit `30:00`-Standard, `card`/`row`-Layout, Presets (`15m`, `30m`, `45m`, `5s`), `+/-1m`-Schritten, Minuten-Eingabe, `00:00`-Formatierung und Abschluss-`beep` neu aufgebaut.

## v1.0.0-alpha.60

- `examples/focus_timer.zndr` auf `every 1` (Sekunden statt Millisekunden) korrigiert, damit der Countdown sekündlich läuft.
- Mathematisches `floor x` ohne `use "threeD"` erlaubt.
- `interp:basic` an `parseComp` (`is` wird zu `==`) angepasst, sodass alle 22 Tests bestehen.

## v1.0.0-alpha.59

- `window._zDyn`-Updater in `updateBindings()` aufrufen, damit interpolierte `heading`-, `subheading`-, `text`- und `button`-Elemente bei Zustandsänderungen live aktualisieren.
- Unäres `not` in `parseNot` über Vergleiche verschoben, sodass `not a is b` zu `(!(a === b))` wird.
- `examples/focus_timer.zndr` auf `mm:ss`-Countdown mit Start/Pause-Umschalter umgestellt.

## v1.0.0-alpha.58

- `SyntaxError` (leeres Fenster) bei interpolierten `button`-Beschriftungen behoben, indem `heading`, `subheading`, `text` und `button` per DOM-API erzeugt werden.
- `window._zDyn`-Updater in `updateBindings()` eingebunden, damit interpolierte `heading`-, `subheading`-, `text`- und `button`-Texte live aktualisiert werden.
- Unäres `not` in `parseFactor` ergänzt und `examples/focus_timer.zndr` entsprechend aktualisiert.

## v1.0.0-alpha.57

- `examples/focus_timer.zndr` für `and`/`or`-Bedingungen, interpolierte UI-Elemente und `watch` ergänzt.
- `interp:basic` in `src/main.zig` um `${`-Maskierung, Abweisung ungültiger Pfade (`.foo`, `items[a]`, `items[]`, `user.`, `user..name`) sowie `and`/`or` außerhalb von Anführungszeichen erweitert.

## v1.0.0-alpha.56

- Selbstgehosteten Compiler (`src/compiler.zndr`) und `scripts/check_selfhost.sh` entfernt; `src/compiler.zig` ist jetzt der einzige Compiler.

## v1.0.0-alpha.55

- Ungültige Interpolationspfade (`.foo`, `items[a]`, `items[]`) in `interpStr` in `src/compiler.zndr` abgewiesen.
- `interpArg` in `heading`, `subheading` und `text` in `src/compiler.zndr` eingebunden.
- UI-Interpolation und ungültige Pfade in `scripts/check_selfhost.sh` geprüft.

## v1.0.0-alpha.54

- Literale `${`-Sequenzen in `interpolateString` in `src/compiler.zig` maskiert und `${10}`-Parität in `interp:basic` geprüft.
- Gemeinsame Hilfsfunktion `interpArg` in `src/compiler.zndr` extrahiert und `button`-Beschriftungen darüber geleitet.
- `button`-Interpolation in `scripts/check_selfhost.sh` geprüft.

## v1.0.0-alpha.53

- Bezeichner- und Pfadzeichen in `interpStr` in `src/compiler.zndr` geprüft, sodass Ausdrücke wie `{a+b}` literal bleiben.
- `interpStr` in `button`-Beschriftungen in `src/compiler.zndr` eingebunden.
- Literales `${` in `interpolateString` in `src/compiler.zig` maskiert und `${10}`-Parität in `interp:basic` geprüft.

## v1.0.0-alpha.52

- `interpStr` in `printLine`-Literale in `src/compiler.zndr` eingebunden.
- Literale `${`-Sequenzen in interpolierten Template-Strings in `src/compiler.zig` maskiert.
- Positive und negative `interpStr`-Fälle in `scripts/check_selfhost.sh` über Stufe 2 kompiliert und geprüft.

## v1.0.0-alpha.51

- Backticks und literale `${`-Sequenzen in `interpStr` in `src/compiler.zndr` maskiert.
- `interpStr` auf `printLine`-Literale in `src/compiler.zndr` angewendet.
- `interpStr`-Smoke-Test zu `scripts/check_selfhost.sh` hinzugefügt.

## v1.0.0-alpha.50

- Nicht geschlossene `[`-Klammern bei `{var}`-String-Interpolation in `src/compiler.zig` abgelehnt und in `interp:basic` geprüft.
- `interpStr` in `src/compiler.zndr` für `heading`-, `subheading`- und `text`-Literale samt Klammerprüfung ergänzt.

## v1.0.0-alpha.49

- Numerischen Indexzugriff (`{items[0]}`) bei der String-Interpolation in `src/compiler.zig` unterstützt.
- Indizierte Interpolationspfade in `vscode-extension/syntaxes/zunder.tmLanguage.json` hervorgehoben.
- Quarantäne entfernen und vorgefertigte `macos-arm64`-Binaries in `install.sh` ad-hoc signieren.
- Standard-`ZUNDER_VERSION` in `install.sh` über `scripts/bump_version.py` synchron halten.

## v1.0.0-alpha.48

- Punktpfade (`{user.name}`) bei der String-Interpolation in `src/compiler.zig` unterstützt.
- `interp:basic` in `zunder test` um Punktpfad-Interpolation erweitert.
- `{var}`-String-Interpolation in `README.md` und `README.de_DE.md` dokumentiert.
- Punktpfade wie `{user.name}` in `vscode-extension/syntaxes/zunder.tmLanguage.json` hervorgehoben.

## v1.0.0-alpha.47

- `{var}`-String-Interpolation in `src/compiler.zig` ergänzt (mit `\{`-Maskierung und JSON-sicherem Bezeichner-Abgleich).
- Interpolation und Maskierung mit `interp:basic` in `zunder test` abgedeckt.
- Für `elif` und `else` in `src/compiler.zndr` einen umschließenden `if`-Block voraussetzen.
- `elif_in_while`-, `else_in_while`-Prüfungen und `ZUNDER_BIN`-Auflösung für den Fixpunkt in `scripts/check_selfhost.sh` ergänzt.
- `scripts/check_selfhost.sh` unter `macos-latest` in `.github/workflows/ci.yml` ausführen.
- `{var}`-Interpolation in doppelt angeführten Strings in `vscode-extension/syntaxes/zunder.tmLanguage.json` hervorheben.

## v1.0.0-alpha.46

- Exit-Codes von Kindprozessen in `zunder runScript` (`-rS`) durchreichen.
- `elif`-Zweige im Zig- und im Self-Hosted-Compiler ergänzt.
- Alleinstehendes `elif` ablehnen und mit `negative:stray_elif` in `zunder test` prüfen.
- `elif`-Hervorhebung in `vscode-extension/syntaxes/zunder.tmLanguage.json` ergänzt.
- Negative Exit-Code-Tests für den Self-Hosted-Compiler in `scripts/check_selfhost.sh` ergänzt.

## v1.0.0-alpha.45 (2026-12-12)
- Offene Blöcke melden die Startzeile; überzählige `end`/`else`/`catch` werden abgewiesen.
- `zunder check` beendet sich bei Fehlern sauber mit Status 1 ohne Stacktrace.
- Zeilenprüfende Negativtests in `zunder test` ergänzt (20/20 bestanden).
- `zunder libs` mit allen Built-in-Modulen und Zunder-Bibliotheken abgeglichen.
- Autovervollständigung in der VS-Code-Erweiterung ergänzt und `VSIX_URL` in `install.sh` korrigiert.
- `scripts/bump_version.py` für konsistente Alpha-Versionssprünge hinzugefügt.


## v1.0.0-alpha.44
- Native macOS-Dialoge zum Öffnen/Speichern (`NSOpenPanel` / `NSSavePanel`) in Zunder Studio.
- Doppelklick-Start für `.zndr` / `.zunder` über `Zunder.app` (macOS) und Registry-Zuordnungen (Windows).
- Vorgefertigte Release-Pakete für macOS `arm64` und Windows `x86_64`.

Alle wichtigen Änderungen der **Zunder** Alpha-Versionen (`v1.0.0-alpha.1` bis `v1.0.0-alpha.43`) sind hier dokumentiert.

## v1.0.0-alpha.43 (2026-12-11)

- 100 % Abdeckung der Built-in-Bibliotheken im Self-Hosted-Compiler `src/compiler.zndr` (inkl. `threeD`-Befehlen, Render-Loop sowie `openFileDialog` / `saveFileDialog`).
- `src/lib/*.zunder`-Module bei `use` einbetten und `_zKeys`-Listener für Headless `-rS` absichern.
- `[data-bind]`, `#ed-*`, `[data-ph]` und `#frame-*` in `updateBindings()` synchronisieren.

## `v1.0.0-alpha.43` — Universelle Standardbefehle & Vollständige Dateiprüfung
* **Universelle Befehle der Top-5-Programmiersprachen:** `mod`, `pow`, `floor`, `ceil`, `break`, `continue`, `try ... catch ... end`, `sortList`, `reverseList`, `hasItem`, `toNum`, `toStr`, `typeOf`, `toLower`, `toUpper`, `replaceStr`, `contains`, `joinStr`, `parseJson` und `toJson` hinzugefügt.
* **Änderungsprotokoll & Datei-Audit:** `CHANGELOG.md` und `CHANGELOG.de_DE.md` erstellt und alle `.zunder`- sowie `.zndr`-Dateien im gesamten Repository geprüft.

## `v1.0.0-alpha.41` — Einheitliches Zunder-Dark-Design
* **Einheitliche Optik:** `src/style.css`, **Zunder Studio**, alle Beispielprogramme und den selbstgehosteten Compiler auf das offizielle **Zunder Dark**-Farbschema (`#141414`, `#1f1f1f`, `#f97316`, `#f59e0b`) abgestimmt.

## `v1.0.0-alpha.40` — Installation ohne Zig & Native Dateidialoge
* **Endanwender-Installation ohne Zig:** `install.sh` nutzt vorkompilierte `bin/zunder`- und `bin/zunder-runtime`-Dateien direkt, ohne dass Zig installiert sein muss.
* **Datei öffnen & speichern in Zunder Studio:** `openFileDialog` und `saveFileDialog` mit nativen macOS-Dateidialogen integriert.

## `v1.0.0-alpha.39` — Headless-Skriptausführung & Selbstgehosteter Compiler (`src/compiler.zndr`)
* **Terminal-Ausführung (`zunder runScript` / `-rS`):** Führt `.zndr`- und `.zunder`-Skripte direkt im Terminal ohne Fenster aus.
* **Selbstgehosteter Compiler:** `src/compiler.zndr` kompiliert Zunder-Programme direkt in Zunder selbst.

## `v1.0.0-alpha.38` — Grundlagen für Self-Hosting (`str`, `fs`, `sys`, `dict`, `callOut`)
* **Zeichenketten (`use "str"`):** `charAt`, `slice`, `startsWith`, `indexOf`, `charCode`, `appendStr`, `splitStr`, `trimStr`.
* **Wörterbücher & Rückgabewerte:** `dict`, `setKey`, `getKey`, `hasKey` und `callOut`.
* **Dateisystem & System (`use "fs"`, `use "sys"`):** `readFile`, `writeFile`, `fileExists`, `getArgs`, `execCmd`, `printLine`, `exitApp`.

## `v1.0.0-alpha.30` – `v1.0.0-alpha.37` — Nativer Zig-Compiler, Zweisprachigkeit (`en_US` & `de_DE`) & Studio-Live-Vorschau
* **Nativer Zunder Compiler & CLI:** Vollständig nativer Zig-Compiler (`src/main.zig` + `src/compiler.zig`) mit `.icns`-App-Export (`exportApp`), Projekt-Generator (`new`) und Live-Vorschau in Zunder Studio.
* **Zweisprachige Oberfläche & Dokumentation:** Lokalisierte CLI-Hilfe, Fehlermeldungen, `README.de_DE.md`, `LICENSE.de_DE` und Live-Sprachumschalter in Zunder Studio.

## `v1.0.0-alpha.1` – `v1.0.0-alpha.29` — Kernsprache, macOS-Runtime, 2D/3D-Engine & VS Code Erweiterung
* **Kernsprache & Runtime:** Entwicklung der Zunder-Syntax, der nativen Cocoa/WebKit-Laufzeitumgebung (`src/runtime.swift`), 16 Standardbibliotheken und der VS Code Erweiterung.
