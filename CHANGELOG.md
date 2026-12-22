## [1.0.0-beta.2] - 2026-12-22
### Added
- **Data Structures & Dot-Access**: Added `struct`, `make`, `setField`, and chained dot-access (`player.pos.x`) across expressions and `{obj.field}` string interpolation.
- **Rich Source Error Diagnostics**: Added Levenshtein `"Did you mean...?"` typo suggestions and exact source line + `^` caret column pointers in CLI compiler errors.
- **Native macOS Desktop Controls**: Added `setWindowSize`, `centerWindow`, `setFullscreen`, `setAlwaysOnTop`, and native drag-and-drop `onFileDrop` in `runtime.swift` and `sys`.
- **New Standard Libraries (`db`, `charts`, `gamepad`)**: Added `dbOpen`/`dbSet`/`dbGet`/`dbHas`/`dbDelete`/`dbKeys`/`dbClear`, `barChart`/`lineChart`/`pieChart`/`sparkline`, and `gamepadConnected`/`gamepadAxis`/`gamepadButton`/`onGamepadButton`.
- **Zunder Studio & VS Code Sync**: Added `Charts & DB` and `File Drop` templates, updated command docs filter (`437` commands), and updated TextMate grammar + snippets.

## [v1.0.0-beta.1] - 2026-12-21
- **First Public Beta Milestone (`v1.0.0-beta.1`):** Verified native Zig compiler, 415 documented commands, headless runtime shims, standalone HTML bundle export, and VS Code extension (`0.2.1`).
- Added native macOS fullscreen launch support (`ZUNDER_FULLSCREEN=1` / `--fullscreen`) in `zunder-runtime`.
- Added cross-platform daily **6:00 AM** GitHub auto-updater (`zunder autoUpdate` / `-aU` via `scripts/auto_update.py`) with full-computer `Zunder` folder discovery and dirty-working-tree protection.

## [v1.0.0-alpha.100] - 2026-12-21
- 100th Alpha milestone: verified native compiler, 414 documented commands, headless runtime shims, VS Code extension packaging, and standalone bundle export.

## [v1.0.0-alpha.99] - 2026-12-21
- Unified scripts/release.py around bump_version.py and pack_vsix.py and verified standalone HTML bundle export.

## [v1.0.0-alpha.98] - 2026-12-21
- Synchronized `vscode-extension/command_docs.json`, `COMMANDS.md`, and `vscode-extension/README.md` with all 414 enriched entries in `src/command_docs.zig`.
- Rebuilt `vscode-extension/zunder-lang.vsix` (`0.1.98`) with updated command docs and `--no-bump` version alignment.

## [v1.0.0-alpha.97] - 2026-12-21
- Added `docs:no_placeholder_stubs` validation and extra line-accurate negative syntax tests (`stray_else`, `unclosed_while`) to `zunder test` (`-t`).
- Added headless UI widget smoke assertions (`card`, `heading`, `text`, `watch`, `button`) to `scripts/test_beta_readiness.zndr`.

## [v1.0.0-alpha.96] - 2026-12-21
- Updated `scripts/bump_version.py` to target `src/VERSION` directly and support both alpha and beta tags.
- Expanded `scripts/test_beta_readiness.zndr` with end-to-end headless assertions for `str`, `math`, and `fs` modules.

## v1.0.0-alpha.95 (2026-12-21)

### Zunder ZG-1 Calculator (ZunderOS 1.0)
- Rebranded faceplate and bezel to `Zunder ZG-1` running `ZunderOS 1.0` with `FN=`, `HUB`, and `RUN` keys.
- Added `DEG`/`RAD` trig evaluation, `A`–`Z` register storage (`STO▸`) and recall (`RCL` via `2nd` + `STO▸`), and live `DEC-10` / `FIX4` / `SCI` cycling in `MODE`.
- Unified `FN=` curve plotting and `TRACE` evaluation through `window.__ti84Eval`, plus added `scripts/test_zg1_firmware.mjs`.

- Auto-unwrap `call` when invoked before built-in stdlib commands (`cToF`, `fToC`, `sfxCoin`, `orbitCamera3D`, etc.).
- Resolve extensionless `.zndr` and `.zunder` source paths automatically across CLI file commands (`-r`, `-b`, `-c`, `-B`, `-eA`).

## v1.0.0-alpha.93 (2026-12-21)

- Match `zunder -e` / `zunder examples` by stem with or without `.zndr` / `.zunder` extensions.
- Pruned redundant scratch/demo examples and removed `game3d` for now.
- Renamed `focus_timer` example to `alarm`.

# Changelog

## `v1.0.0-alpha.92`

- Added useCanvas clear alias, VS Code useCanvas snippet, canvas_reset example test, and repackaged VSIX.

## `v1.0.0-alpha.91`

- Added useCanvas none reset, Studio Assert Demo button, doctor version/grammar checks, and synced VS Code grammar.

## `v1.0.0-alpha.90`

- Prevented Space and Arrow keys from scrolling pages outside editable inputs.

## `v1.0.0-alpha.89`

- Synced VS Code grammar/snippets and COMMANDS.md, added smoke_asserts.zndr, and added negative assertEq/assertTrue runScript checks.

## `v1.0.0-alpha.88`

- Added single-source src/VERSION, signature-aware error hints, inline calls, bracket indexing, repeat-as, useCanvas, clap/tom/rim, audioTime, and assertions.

## `v1.0.0-alpha.87` (`2026-12-19`)

- Added `examples/drums.zndr`, a 16-step, 6-track drum machine sequencer (`KICK`, `SNARE`, `HIHAT`, `CLAP`, `TOM`, `RIM`) with clickable canvas pads and `Space` play/pause toggle.
- Added live BPM tempo controls spanning `30`–`300` BPM with `-25`, `-10`, `-5`, `-1`, `+1`, `+5`, `+10`, and `+25` step buttons.

## `v1.0.0-alpha.86` (`2026-12-19`)

- Fixed `zunder examples` / `zunder -e` to filter for `.zunder` and `.zndr` files and match example names or filenames case-insensitively.
- Preferred the local repository root (`.`) across Zunder CLI subcommands whenever `examples` or `src/lib` exists in the working directory.

## Polyphonic Piano Voices & Chromatic Piano (`2026-12-19`)

- Added optional `voiceId` support to `piano freq dur [voiceId]` and `stopVoice id` with a ~`0.5s` damper release tail when releasing individual keys.
- Added `examples/piano.zndr` with a chromatic octave (`C` to `C+`, `S D F G H J K L` and `E R Y U I`), `ShiftLeft`/`ShiftRight` octave switching, live keycap highlighting on the keyboard canvas, a live readout of currently playing notes, and a `Space` tap-toggle sustain pedal.

## v1.0.0-alpha.82 (2026-12-15)
- Added GitHub Actions OIDC Trusted Publishing workflow (`.github/workflows/publish-marketplace.yml`) for automatic VS Code Marketplace updates on `main`.
- Upgraded Zunder Studio `Command Docs` with live keyword search and one-click category filter pills (`All`, `Core`, `UI`, `Canvas`, `3D`, `Input`, `Audio`, `Net`, `Str/FS/Sys`, `Math/Anim`).

## v1.0.0-alpha.81 (2026-12-15)
- Added smart VS Code syntax diagnostics with actionable explanations and one-click Quick Fixes (`Cmd+.`) for typos, missing `use` imports, argument count mismatches, unclosed quotes, and unclosed/stray blocks.
- Synced `vscode-extension/README.md` (`0.1.81`) with `v1.0.0-alpha.81`.

## v1.0.0-alpha.81 (2026-12-15)
- Synced `vscode-extension/README.md` (`0.1.81`) with `v1.0.0-alpha.81` and documented context-aware argument autofill, Tab-stop snippets, and live Signature Help.

## v1.0.0-alpha.80 (2026-12-15)
- Released `v1.0.0-alpha.80` (VS Code Marketplace `0.1.80`) with context-aware argument autofill, Tab-stop snippets, and 192-command syntax docs.

## v1.0.0-alpha.79 (2026-12-15)
- Added one-command zero-dependency VS Code Marketplace publisher (`scripts/publish_marketplace.py`).

## v1.0.0-alpha.78 (2026-12-15)
- Upgraded VS Code extension with context-aware quoted argument autofill (`use "canv"` -> `canvas`, waveforms, themes, 3D textures, cursors, keys), live file symbol suggestions (variables, functions, 3D object IDs, page IDs), and Tab-stop argument snippets for all 192 commands.

## v1.0.0-alpha.77 (2026-12-15)
- Added universal 192-command syntax usage, library tags, and examples across VS Code Hover, SignatureHelp, IntelliSense, Zunder Studio (`Command Docs`), `zunder docs` (`-D`), and `COMMANDS.md`.
- Added harmonic multi-note `chord` audio command, `spacer` UI layout command, and native macOS menu bar (`Edit`, `Reload`, `Quit`).

## v1.0.0-alpha.76

- Add `ambientLight`, `dirLight` (soft shadows), `setShadow`, and procedural `setTexture3D` (`checker`, `grid`, `stripes`, `noise`) to `threeD`.
- Add `sprites` standard library (`drawSprite`, `drawTileMap`, `checkTileHit`) and dynamic string canvas resolution in helper functions.
- Add **Inspect HTML/JS** toggle to Zunder Studio (`studio.zunder`) for live compiled output inspection.

## v1.0.0-alpha.75

- Make `badge` and `progress` reactive to `{var}` bindings via `window._zDyn` in `src/compiler.zig`.
- Update `examples/synth_studio.zndr` with live `Wave` and `Octave` badges plus an 8-step sequencer progress bar.

## v1.0.0-alpha.74

- Major stdlib overhaul: `progress`, `divider`, `badge`, `theme` (`ui`); `textCanvas`, `strokeRect` (`canvas`); `setColor3D`, `getPos3D` (`threeD`); `clamp`, `lerp` (`math`).
- Upgrade `zunder exportApp` with matching Dock + Finder icons and `NSHighResolutionCapable`.

## v1.0.0-alpha.73

- Add `tone freq duration wave` (`sine`, `square`, `sawtooth`, `triangle`) to `audio` and `windowTitle text` to `ui` (updating both browser tab title and native macOS `NSWindow.title`).
- Show live remaining time (`{display} — Focus Timer`) in the macOS window and Dock title in `examples/focus_timer.zndr`.
- Document `windowTitle`, `tone`, `buzz`, and `stopAudio` across `README.md`, `README.de_DE.md`, and the VS Code extension (syntax highlighting + hover docs).

## v1.0.0-alpha.72

- Bundle `bin/ZunderRuntime.app` (`dev.zunder.runtime`) in `install.sh` (auto-rebuilding when `src/runtime.swift` changes) and launch it from `zunder run` / `zunder studio` so macOS Notification Center delivers real system banners over other apps and minimized windows.
- Conform `ZunderAppDelegate` to `UNUserNotificationCenterDelegate` (`willPresent` -> `[.banner, .sound]`).

## v1.0.0-alpha.71

- Force `!important` visibility on `notify` in-app toasts so `.toast` CSS transitions never hide them.
- Register `zunderNotify` in `src/runtime.swift` using `UNUserNotificationCenter` for bundled `.app` builds and `osascript` `display notification` for unbundled `zunder run` binaries.

## v1.0.0-alpha.70

- Add `buzz freq duration` (square wave with 55 Hz AM rattle) to `audio` and use 4x `880 Hz` `0.15s` bursts for `Breach` in `examples/focus_timer.zndr`.
- Fix `.toast` visibility (`toast show`) and bridge `zunderNotify` to macOS `UNUserNotificationCenter` in `src/runtime.swift`.

## v1.0.0-alpha.69

- Position `notify` `.toast` fixed top-right in Zunder Dark colors (`3.5s`) and emit `webkit.messageHandlers.zunderNotify` hook.
- Add `Breach` fast high-pitch alarm preset (8 total) to `examples/focus_timer.zndr`.

## v1.0.0-alpha.68

- Actually land `stopAudio` (`window._zOscs`, shared `AudioContext`) and 1- or 2-arg `notify` (in-app toast + `Notification`) in `src/compiler.zig`, fixing the missed patches from `.66`/`.67`.

## v1.0.0-alpha.67

- Land `stopAudio` (`window._zOscs`) and optional 2-arg `notify title body` in `src/compiler.zig`, bringing tests back to 22/22.

## v1.0.0-alpha.66

- Track active oscillators in `window._zOscs` and add `stopAudio` to `audio` so alarms stop mid-note.
- Support optional 2-arg `notify title body` alongside single-arg `notify message`.
- Add `Marimba`, `Radar`, and `Fanfare` ringtones (7 total) in `examples/focus_timer.zndr` using `stopAudio` and 2-arg `notify`.

## v1.0.0-alpha.65

- Pass a single message string to `notify` in `examples/focus_timer.zndr` so all 22 tests pass.

## v1.0.0-alpha.64

- Fix `beep` duration in `examples/focus_timer.zndr` (seconds, not milliseconds) so alarms don't hang for 4+ minutes.
- Add 4 multi-note alarm ringtone presets (`Chime`, `Pulse`, `Arcade`, `Gentle`), `Preview`, stoppable repeating playback (`Stop Alarm`), and desktop `notify` on completion.

## v1.0.0-alpha.63

- Pass frequency and duration (`beep 880 250`) in `examples/focus_timer.zndr` so `beep` does not consume the following `end`, bringing tests back to 22/22.

## v1.0.0-alpha.62

- Fix `toNum` statement syntax in `examples/focus_timer.zndr` (`toNum parsed customMins`) so all 22 tests pass.

## v1.0.0-alpha.61

- Remove `"floor"` from `three_cmds` in `src/compiler.zig` so math `floor x` works without `use "threeD"` while 3D `floor "id" ...` keeps working.
- Redesign `examples/focus_timer.zndr` with a `30:00` default, `card`/`row` layout, presets (`15m`, `30m`, `45m`, `5s`), `+/-1m` nudges, custom-minutes input, `00:00` padding, and completion `beep`.

## v1.0.0-alpha.60

- Fix `examples/focus_timer.zndr` to use `every 1` (seconds, not milliseconds) so the countdown ticks every second.
- Allow math `floor x` without requiring `use "threeD"`.
- Align `interp:basic` with `parseComp` (`is` lowers to `==`) so all 22 tests pass.

## v1.0.0-alpha.59

- Run `window._zDyn` updaters inside `updateBindings()` so interpolated `heading`, `subheading`, `text`, and `button` elements actually refresh on state changes.
- Move unary `not` into `parseNot` above comparisons so `not a is b` lowers to `(!(a === b))`.
- Upgrade `examples/focus_timer.zndr` to `mm:ss` countdown with a Start/Pause toggle.

## v1.0.0-alpha.58

- Fix blank-window `SyntaxError` on interpolated `button` labels by creating `heading`, `subheading`, `text`, and `button` via DOM APIs instead of nested template strings.
- Register `window._zDyn` updaters in `updateBindings()` so interpolated `heading`, `subheading`, `text`, and `button` labels update live.
- Add unary `not` in `parseFactor` and update `examples/focus_timer.zndr` to use it.

## v1.0.0-alpha.57

- Add `examples/focus_timer.zndr` exercising `and`/`or` conditions, interpolated UI elements, and `watch`.
- Expand `interp:basic` in `src/main.zig` to verify `${` escaping, malformed path rejection (`.foo`, `items[a]`, `items[]`, `user.`, `user..name`), and `and`/`or` lowering outside quotes.

## v1.0.0-alpha.56

- Remove the self-hosted compiler (`src/compiler.zndr`) and `scripts/check_selfhost.sh`; `src/compiler.zig` is now the sole compiler.

## v1.0.0-alpha.55

- Reject malformed interpolation paths (`.foo`, `items[a]`, `items[]`) in `interpStr` in `src/compiler.zndr`.
- Wire `interpArg` into `heading`, `subheading`, and `text` in `src/compiler.zndr`.
- Smoke-test UI command interpolation and malformed paths in `scripts/check_selfhost.sh`.

## v1.0.0-alpha.54

- Escape literal `${` sequences in `interpolateString` in `src/compiler.zig` and assert `${10}` parity in `interp:basic`.
- Extract a shared `interpArg` helper in `src/compiler.zndr` and wire quoted `button` labels through it.
- Assert `button` interpolation in `scripts/check_selfhost.sh`.

## v1.0.0-alpha.53

- Validate identifier/path characters in `interpStr` in `src/compiler.zndr` so expressions like `{a+b}` stay literal.
- Wire `interpStr` into quoted `button` labels in `src/compiler.zndr`.
- Escape literal `${` in `interpolateString` in `src/compiler.zig` and assert `${10}` parity in `interp:basic`.

## v1.0.0-alpha.52

- Wire `interpStr` into `printLine` literals in `src/compiler.zndr`.
- Escape literal `${` sequences in interpolated template strings in `src/compiler.zig`.
- Compile and assert positive and negative `interpStr` cases through stage 2 in `scripts/check_selfhost.sh`.

## v1.0.0-alpha.51

- Escape backticks and literal `${` sequences in `interpStr` in `src/compiler.zndr`.
- Apply `interpStr` to quoted `printLine` literals in `src/compiler.zndr`.
- Add an `interpStr` smoke check to `scripts/check_selfhost.sh`.

## v1.0.0-alpha.50

- Reject unclosed `[` brackets in `{var}` string interpolation in `src/compiler.zig` and verify with `interp:basic`.
- Add `interpStr` to `src/compiler.zndr` for `heading`, `subheading`, and `text` literals, including bracket balance checks.

## v1.0.0-alpha.49

- Support numeric index access (`{items[0]}`) in string interpolation in `src/compiler.zig`.
- Highlight indexed interpolation paths in `vscode-extension/syntaxes/zunder.tmLanguage.json`.
- Strip quarantine and ad-hoc sign prebuilt `macos-arm64` binaries in `install.sh`.
- Keep `install.sh`'s default `ZUNDER_VERSION` in sync via `scripts/bump_version.py`.

## v1.0.0-alpha.48

- Support dotted paths (`{user.name}`) in string interpolation in `src/compiler.zig`.
- Expand `interp:basic` in `zunder test` to verify dotted path interpolation.
- Document `{var}` string interpolation in `README.md` and `README.de_DE.md`.
- Highlight dotted `{user.name}` interpolation in `vscode-extension/syntaxes/zunder.tmLanguage.json`.

## v1.0.0-alpha.47

- Add `{var}` string interpolation in `src/compiler.zig` (with `\{` escaping and JSON-safe identifier matching).
- Cover interpolation and escaping with `interp:basic` in `zunder test`.
- Require an enclosing `if` block for `elif` and `else` in `src/compiler.zndr`.
- Add `elif_in_while` and `else_in_while` checks and `ZUNDER_BIN` fixed-point resolution to `scripts/check_selfhost.sh`.
- Run `scripts/check_selfhost.sh` on `macos-latest` in `.github/workflows/ci.yml`.
- Highlight `{var}` interpolation inside double-quoted strings in `vscode-extension/syntaxes/zunder.tmLanguage.json`.

## v1.0.0-alpha.46

- Propagate child exit codes from `zunder runScript` (`-rS`).
- Add `elif` branches to both the Zig and self-hosted compilers.
- Reject stray `elif` keywords and cover them with `negative:stray_elif` in `zunder test`.
- Add `elif` highlighting in `vscode-extension/syntaxes/zunder.tmLanguage.json`.
- Add self-hosted negative exit-code checks to `scripts/check_selfhost.sh`.

## v1.0.0-alpha.45 (2026-12-12)
- Report opening line for unclosed blocks and reject stray `end`/`else`/`catch`.
- Exit cleanly with status 1 on `zunder check` errors without a stack trace.
- Add line-verified negative syntax tests to `zunder test` (20/20 passing).
- Sync `zunder libs` with all built-in modules and pure-Zunder libraries.
- Add keyword completion in the VS Code extension and fix `VSIX_URL` in `install.sh`.
- Add `scripts/bump_version.py` for atomic alpha version bumps.


## v1.0.0-alpha.44
- Native macOS Open/Save dialogs (`NSOpenPanel` / `NSSavePanel`) in Zunder Studio.
- Double-click `.zndr` / `.zunder` support via `Zunder.app` (macOS) and registry associations (Windows).
- Prebuilt macOS `arm64` and Windows `x86_64` release artifacts.

All notable changes across the **Zunder** alpha releases (`v1.0.0-alpha.1` through `v1.0.0-alpha.43`) are documented in this file.

## v1.0.0-alpha.43 (2026-12-11)

- Reach 100% built-in library command coverage in self-hosted `src/compiler.zndr` (including `threeD` commands, render loop, and `openFileDialog` / `saveFileDialog`).
- Inline `src/lib/*.zunder` modules on `use` and guard `_zKeys` listeners for headless `-rS`.
- Sync `[data-bind]`, `#ed-*`, `[data-ph]`, and `#frame-*` targets in `updateBindings()`.

## `v1.0.0-alpha.43` — Universal Standard Commands & Full Repo Verification
* **Top-5-Language Universal Commands:** Added `mod`, `pow`, `floor`, `ceil`, `break`, `continue`, `try ... catch ... end`, `sortList`, `reverseList`, `hasItem`, `toNum`, `toStr`, `typeOf`, `toLower`, `toUpper`, `replaceStr`, `contains`, `joinStr`, `parseJson`, and `toJson`.
* **Changelog & Full File Audit:** Added `CHANGELOG.md` and `CHANGELOG.de_DE.md` and verified every `.zunder` and `.zndr` file across the repository.

## `v1.0.0-alpha.41` — Unified Zunder Dark Theme
* **Consistent Visual Identity:** Unified `src/style.css`, **Zunder Studio**, all showcase examples, and the self-hosted compiler template with the official **Zunder Dark** charcoal (`#141414`), elevated card (`#1f1f1f`), flame orange (`#f97316`), and amber gold (`#f59e0b`) theme from the VS Code extension.

## `v1.0.0-alpha.40` — Zero-Zig End-User Install & Native File Dialogs
* **Zero-Zig Installation:** Updated `install.sh` to install precompiled `bin/zunder` and `bin/zunder-runtime` binaries directly when present without requiring end users to install Zig.
* **Zunder Studio Open & Save:** Added `openFileDialog` and `saveFileDialog` with native macOS file pickers (**Open File** / **Save File** in English and German).

## `v1.0.0-alpha.39` — Headless Script Runner & Self-Hosted Compiler (`src/compiler.zndr`)
* **Headless CLI Execution (`zunder runScript` / `-rS`):** Added native macOS JXA headless script execution so `.zndr` / `.zunder` tools run directly from Terminal without opening a GUI window.
* **Self-Hosted Compiler:** Created `src/compiler.zndr`, a working Zunder compiler written in Zunder itself that compiles `.zndr` source files into standalone HTML.

## `v1.0.0-alpha.38` — Self-Hosting Primitives (`str`, `fs`, `sys`, `dict`, `callOut`)
* **String & Character Slicing (`use "str"`):** Added `charAt`, `slice`, `startsWith`, `indexOf`, `charCode`, `appendStr`, `splitStr`, and `trimStr`.
* **Structured Data & Return Assignment:** Added `dict`, `setKey`, `getKey`, `hasKey`, and `callOut`.
* **Filesystem & Process Bridge (`use "fs"`, `use "sys"`):** Added `readFile`, `writeFile`, `fileExists`, `getArgs`, `execCmd`, `printLine`, and `exitApp`, plus `examples/selfhost_compiler.zndr`.

## `v1.0.0-alpha.37` — Project Scaffolding (`zunder new` / `-n`)
* **Clean Project Creation:** Added `zunder new <projectName>` (`-n`) to scaffold a dedicated project folder with `app.zndr` and `.gitignore`.

## `v1.0.0-alpha.35` – `v1.0.0-alpha.36` — Bilingual Localization (`en_US` & `de_DE`) & Topic Help
* **Bilingual Toolchain:** Kept Zunder programming syntax universal while translating CLI help, compiler errors, `README.md` / `README.de_DE.md`, and `LICENSE` / `LICENSE.de_DE` into German (`--lang de_DE` / `LANG=de_DE`).
* **Zunder Studio Live Locale Toggle:** Added a reactive **English / Deutsch** toggle button and dynamic editor placeholders (`Write Zunder code...` ↔ `Zunder-Code schreiben...`).
* **Topic Help:** Restored `zunder help <command>` (`-h <topic>`) for CLI commands and language keywords.

## `v1.0.0-alpha.33` – `v1.0.0-alpha.34` — Live Studio Preview, `.icns` Icon Bundling, & Calculator Showcase
* **Native Zig Studio Bridge:** Added the local TCP HTTP compiler bridge (`127.0.0.1:8420`) with full `Content-Length` reads and `WKWebView` universal file access so **Run Side-by-Side** and **Open in New Window** compile live inside Zunder Studio.
* **Custom App Icon Bundling:** Upgraded `zunder exportApp` (`-eA`) to automatically generate multi-resolution `.icns` icons from `src/assets/default-icon.png` or a custom PNG.
* **2D/3D Expansion & Showcases:** Added `imageCanvas`, `scaleObj`, new `sfx` presets (`sfxJump`, `sfxPowerup`, `sfxWin`), and `examples/calculator.zndr`.

## `v1.0.0-alpha.30` – `v1.0.0-alpha.32.1` — Native Zig Compiler & Multi-Window Architecture
* **100% Native Zig Compiler (`src/main.zig` + `src/compiler.zig`):** Replaced the Python compiler with a zero-dependency native Zig compiler and CLI (`Zunder CLI` / `Zunder Compiler`).
* **Non-Blocking Window Spawning:** Switched `run`, `examples`, `studio`, and `devBuild` to spawn detached background windows without locking the terminal.
* **Language v2 Overhaul:** Standardized `camelCase` commands, `-cCR` shorthands, `"Did you mean...?"` command suggestions, and dual `.zunder` / `.zndr` extension support.

## `v1.0.0-alpha.20` – `v1.0.0-alpha.29` — Zunder Studio, Standard Library, & VS Code Extension
* **Zunder Studio (`studio.zunder`):** Built the native split-pane IDE with templates, clipboard actions, and live compilation.
* **Standard Library Expansion:** Added 7 built-in modules (`ui`, `canvas`, `threeD`, `input`, `audio`, `net`, `math`) and 9 pure-Zunder libraries (`colors`, `physics`, `sfx`, `camera3D`, `convert`, `validate`, `mathPlus`, `easing`, `particles`).
* **VS Code Extension:** Created the **Zunder Dark** theme, TextMate syntax grammar, and merged **Seti + Zunder Flame** file icon theme.

## `v1.0.0-alpha.1` – `v1.0.0-alpha.19` — Core Language, Cocoa/WebKit Runtime, & 2D/3D Engine
* **Language Foundation:** Designed Zunder's readable block syntax (`let`, `watch`, `if/else/end`, `repeat`, `while`, `each`, `fn/call/return`, `every`, `wait`).
* **Native macOS Runtime (`src/runtime.swift`):** Built the lightweight Cocoa + `WKWebView` desktop window host with custom rounded Zunder flame app icons.
* **2D Canvas, 3D WebGL, & Web Audio:** Added hardware-accelerated 2D canvas drawing, Three.js 3D scene primitives, keyboard/mouse input, and Web Audio synthesizer beeps.
