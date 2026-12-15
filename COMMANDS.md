# Zunder Complete Command Syntax Reference

| Command | Library | Syntax | Description |
|---|---|---|---|
| `abs` | Core | `abs val` | Zunder `core` command: `abs val`. |
| `add` | Core | `add` | Zunder `core` command: `add`. |
| `ambientLight` | Core | `ambientLight col inten` | Zunder `core` command: `ambientLight col inten`. |
| `apiReply` | Core | `apiReply res_e` | Zunder `core` command: `apiReply res_e`. |
| `appendStr` | Core | `appendStr add_s` | Zunder `core` command: `appendStr add_s`. |
| `atan2` | Core | `atan2 y x` | Zunder `core` command: `atan2 y x`. |
| `badge` | Core | `badge txt col` | Zunder `core` command: `badge txt col`. |
| `beep` | `use "audio"` | `beep freq duration` | Play a clean sine wave beep. |
| `bg` | Core | `bg col` | Zunder `core` command: `bg col`. |
| `box` | Core | `box` | Zunder `core` command: `box`. |
| `break` | Core | `break` | Zunder `core` command: `break`. |
| `burst` | `use "particles"` | `burst canvasName cx cy count radius col` | Standard library `particles` function `burst`. |
| `button` | Core | `button lbl` | Zunder `core` command: `button lbl`. |
| `buzz` | `use "audio"` | `buzz freq duration` | Play a retro square/sawtooth buzzer tone. |
| `cToF` | `use "convert"` | `cToF outVar cVal` | Standard library `convert` function `cToF`. |
| `call` | Core | `call fnName arg1 arg2` | Invoke a function. |
| `callOut` | Core | `callOut outVar fnName arg1 arg2` | Invoke a function and store its return value. |
| `callRoute` | Core | `callRoute path_e` | Zunder `core` command: `callRoute path_e`. |
| `canvas` | Core | `canvas cw ch` | Zunder `core` command: `canvas cw ch`. |
| `card` | Core | `card` | Zunder `core` command: `card`. |
| `catch` | Core | `catch` | Zunder `core` command: `catch`. |
| `ceil` | Core | `ceil` | Zunder `core` command: `ceil`. |
| `charAt` | Core | `charAt s idx` | Zunder `core` command: `charAt s idx`. |
| `charCode` | Core | `charCode s` | Zunder `core` command: `charCode s`. |
| `checkBoxHit` | `use "physics"` | `checkBoxHit hitVar x1 y1 w1 h1 x2 y2 w2 h2` | Standard library `physics` function `checkBoxHit`. |
| `checkCircleHit` | `use "physics"` | `checkCircleHit hitVar x1 y1 r1 x2 y2 r2` | Standard library `physics` function `checkCircleHit`. |
| `checkHit3D` | Core | `checkHit3D ida idb md` | Zunder `core` command: `checkHit3D ida idb md`. |
| `checkTileHit` | `use "sprites"` | `checkTileHit hitVar x y tileSize targetCol targetRow` | Standard library `sprites` function `checkTileHit`. |
| `checkbox` | Core | `checkbox lbl` | Zunder `core` command: `checkbox lbl`. |
| `chord` | `use "audio"` | `chord "f1,f2,f3" duration` | Play multiple simultaneous harmonic notes. |
| `circle` | Core | `circle x y r col` | Zunder `core` command: `circle x y r col`. |
| `clamp` | Core | `clamp x mn mx` | Zunder `core` command: `clamp x mn mx`. |
| `clampNum` | `use "mathPlus"` | `clampNum outVar val minVal maxVal` | Standard library `mathPlus` function `clampNum`. |
| `clear` | Core | `clear` | Zunder `core` command: `clear`. |
| `clearCanvas` | Core | `clearCanvas` | Zunder `core` command: `clearCanvas`. |
| `clearList` | Core | `clearList` | Zunder `core` command: `clearList`. |
| `color` | Core | `color col` | Zunder `core` command: `color col`. |
| `compileZunder` | Core | `compileZunder pop` | Zunder `core` command: `compileZunder pop`. |
| `contains` | Core | `contains s sub` | Zunder `core` command: `contains s sub`. |
| `continue` | Core | `continue` | Zunder `core` command: `continue`. |
| `copy` | Core | `copy` | Zunder `core` command: `copy`. |
| `cos` | Core | `cos val` | Zunder `core` command: `cos val`. |
| `cube` | Core | `cube oid x y z sz col` | Zunder `core` command: `cube oid x y z sz col`. |
| `cursor` | Core | `cursor cur` | Zunder `core` command: `cursor cur`. |
| `dict` | Core | `dict` | Zunder `core` command: `dict`. |
| `dirLight` | Core | `dirLight lid x y z col inten` | Zunder `core` command: `dirLight lid x y z col inten`. |
| `div` | Core | `div` | Zunder `core` command: `div`. |
| `divider` | Core | `divider` | Zunder `core` command: `divider`. |
| `drawAnimSprite` | `use "sprites"` | `drawAnimSprite cn x y size frameIdx colorA colorB colorC` | Standard library `sprites` function `drawAnimSprite`. |
| `drawSprite` | `use "sprites"` | `drawSprite cn x y size bodyColor trimColor` | Standard library `sprites` function `drawSprite`. |
| `drawTileMap` | `use "sprites"` | `drawTileMap cn cols rows tileSize colorA colorB` | Standard library `sprites` function `drawTileMap`. |
| `each` | Core | `each item in listName ... end` | Iterate over every item in a list. |
| `easeInQuad` | `use "easing"` | `easeInQuad outVar t` | Standard library `easing` function `easeInQuad`. |
| `easeOutQuad` | `use "easing"` | `easeOutQuad outVar t` | Standard library `easing` function `easeOutQuad`. |
| `editor` | Core | `editor rows ph` | Zunder `core` command: `editor rows ph`. |
| `elif` | Core | `elif` | Zunder `core` command: `elif`. |
| `else` | Core | `else` | Zunder `core` command: `else`. |
| `end` | Core | `end` | Zunder `core` command: `end`. |
| `every` | Core | `every sec` | Zunder `core` command: `every sec`. |
| `execCmd` | Core | `execCmd cmd_s` | Zunder `core` command: `execCmd cmd_s`. |
| `exitApp` | Core | `exitApp` | Zunder `core` command: `exitApp`. |
| `fToC` | `use "convert"` | `fToC outVar fVal` | Standard library `convert` function `fToC`. |
| `fetchJson` | Core | `fetchJson url_e` | Zunder `core` command: `fetchJson url_e`. |
| `fileExists` | Core | `fileExists fp` | Zunder `core` command: `fileExists fp`. |
| `floor` | Core | `floor oid fw fd col` | Zunder `core` command: `floor oid fw fd col`. |
| `fn` | Core | `fn name arg1 arg2 ... end` | Define a reusable function. |
| `frame` | Core | `frame` | Zunder `core` command: `frame`. |
| `fullScene` | Core | `fullScene` | Zunder `core` command: `fullScene`. |
| `get` | Core | `get` | Zunder `core` command: `get`. |
| `getArgs` | Core | `getArgs` | Zunder `core` command: `getArgs`. |
| `getKey` | Core | `getKey k` | Zunder `core` command: `getKey k`. |
| `getPos3D` | Core | `getPos3D oid` | Zunder `core` command: `getPos3D oid`. |
| `goTo` | Core | `goTo` | Zunder `core` command: `goTo`. |
| `hasItem` | Core | `hasItem val` | Zunder `core` command: `hasItem val`. |
| `hasKey` | Core | `hasKey k` | Zunder `core` command: `hasKey k`. |
| `hasMinLength` | `use "validate"` | `hasMinLength outVar textVal minLen` | Standard library `validate` function `hasMinLength`. |
| `heading` | Core | `heading` | Zunder `core` command: `heading`. |
| `hud` | Core | `hud` | Zunder `core` command: `hud`. |
| `icon` | Core | `icon "path.png"` | Set the desktop application icon. |
| `if` | Core | `if condition ... elif cond ... else ... end` | Conditional branch block. |
| `image` | Core | `image src_e` | Zunder `core` command: `image src_e`. |
| `imageCanvas` | Core | `imageCanvas src_e x y iw ih` | Zunder `core` command: `imageCanvas src_e x y iw ih`. |
| `indexOf` | Core | `indexOf s sub` | Zunder `core` command: `indexOf s sub`. |
| `input` | Core | `input ph` | Zunder `core` command: `input ph`. |
| `isKeyDown` | Core | `isKeyDown ke` | Zunder `core` command: `isKeyDown ke`. |
| `joinStr` | Core | `joinStr sep` | Zunder `core` command: `joinStr sep`. |
| `keepInBounds` | `use "physics"` | `keepInBounds posVar minVal maxVal` | Standard library `physics` function `keepInBounds`. |
| `len` | Core | `len` | Zunder `core` command: `len`. |
| `lerp` | Core | `lerp a b t` | Zunder `core` command: `lerp a b t`. |
| `lerpNum` | `use "mathPlus"` | `lerpNum outVar a b t` | Standard library `mathPlus` function `lerpNum`. |
| `let` | Core | `let name = expr  |  let name to expr` | Create or assign a variable. |
| `line` | Core | `line x1 y1 x2 y2 col` | Zunder `core` command: `line x1 y1 x2 y2 col`. |
| `link` | Core | `link lbl href` | Zunder `core` command: `link lbl href`. |
| `list` | Core | `list` | Zunder `core` command: `list`. |
| `load` | Core | `load k` | Zunder `core` command: `load k`. |
| `lookAt` | Core | `lookAt x y z` | Zunder `core` command: `lookAt x y z`. |
| `max` | Core | `max` | Zunder `core` command: `max`. |
| `min` | Core | `min` | Zunder `core` command: `min`. |
| `mod` | Core | `mod` | Zunder `core` command: `mod`. |
| `moveObj` | Core | `moveObj name dx dy dz` | Zunder `core` command: `moveObj name dx dy dz`. |
| `mul` | Core | `mul` | Zunder `core` command: `mul`. |
| `navLink` | Core | `navLink lbl pid` | Zunder `core` command: `navLink lbl pid`. |
| `notify` | Core | `notify first body` | Zunder `core` command: `notify first body`. |
| `onCanvasClick` | Core | `onCanvasClick` | Zunder `core` command: `onCanvasClick`. |
| `onCanvasMove` | Core | `onCanvasMove` | Zunder `core` command: `onCanvasMove`. |
| `onClick` | Core | `onClick` | Zunder `core` command: `onClick`. |
| `onKeyDown` | Core | `onKeyDown k` | Zunder `core` command: `onKeyDown k`. |
| `onKeyUp` | Core | `onKeyUp k` | Zunder `core` command: `onKeyUp k`. |
| `onMove` | Core | `onMove` | Zunder `core` command: `onMove`. |
| `onRoute` | Core | `onRoute path_e` | Zunder `core` command: `onRoute path_e`. |
| `openFileDialog` | Core | `openFileDialog` | Zunder `core` command: `openFileDialog`. |
| `openUrl` | Core | `openUrl url_e` | Zunder `core` command: `openUrl url_e`. |
| `orbitCamera3D` | `use "camera3D"` | `orbitCamera3D angleRad radius height` | Standard library `camera3D` function `orbitCamera3D`. |
| `page` | Core | `page` | Zunder `core` command: `page`. |
| `parseJson` | Core | `parseJson js_s` | Zunder `core` command: `parseJson js_s`. |
| `paste` | Core | `paste` | Zunder `core` command: `paste`. |
| `piano` | `use "audio"` | `piano freq duration` | Play a warm multi-harmonic piano tone at freq Hz. |
| `pointLight` | Core | `pointLight oid x y z inten col` | Zunder `core` command: `pointLight oid x y z inten col`. |
| `poly` | Core | `poly x1 y1 x2 y2 x3 y3 col` | Zunder `core` command: `poly x1 y1 x2 y2 x3 y3 col`. |
| `pow` | Core | `pow` | Zunder `core` command: `pow`. |
| `printLine` | Core | `printLine msg` | Zunder `core` command: `printLine msg`. |
| `progress` | Core | `progress val mx` | Zunder `core` command: `progress val mx`. |
| `pulse` | Core | `pulse lo hi spd` | Zunder `core` command: `pulse lo hi spd`. |
| `push` | Core | `push` | Zunder `core` command: `push`. |
| `random` | Core | `random mn mx a b a` | Zunder `core` command: `random mn mx a b a`. |
| `readFile` | Core | `readFile fp` | Zunder `core` command: `readFile fp`. |
| `rect` | Core | `rect x y rw rh col` | Zunder `core` command: `rect x y rw rh col`. |
| `remove` | Core | `remove` | Zunder `core` command: `remove`. |
| `removeObj` | Core | `removeObj name` | Zunder `core` command: `removeObj name`. |
| `repeat` | Core | `repeat count ... end` | Repeat a block N times. |
| `replaceStr` | Core | `replaceStr s old_s new_s` | Zunder `core` command: `replaceStr s old_s new_s`. |
| `return` | Core | `return expr` | Return a value from a function. |
| `reverseList` | Core | `reverseList` | Zunder `core` command: `reverseList`. |
| `rotateObj` | Core | `rotateObj oid rx ry rz` | Zunder `core` command: `rotateObj oid rx ry rz`. |
| `round` | Core | `round` | Zunder `core` command: `round`. |
| `row` | Core | `row` | Zunder `core` command: `row`. |
| `save` | Core | `save k v` | Zunder `core` command: `save k v`. |
| `saveFileDialog` | Core | `saveFileDialog` | Zunder `core` command: `saveFileDialog`. |
| `scaleObj` | Core | `scaleObj oid sx sy sz` | Zunder `core` command: `scaleObj oid sx sy sz`. |
| `scene` | Core | `scene` | Zunder `core` command: `scene`. |
| `select` | Core | `select opt_expr` | Zunder `core` command: `select opt_expr`. |
| `setCamera` | Core | `setCamera x y z` | Zunder `core` command: `setCamera x y z`. |
| `setColor3D` | Core | `setColor3D oid col` | Zunder `core` command: `setColor3D oid col`. |
| `setFog` | Core | `setFog col near far` | Zunder `core` command: `setFog col near far`. |
| `setGlow` | Core | `setGlow oid col inten` | Zunder `core` command: `setGlow oid col inten`. |
| `setKey` | Core | `setKey k v` | Zunder `core` command: `setKey k v`. |
| `setPos` | Core | `setPos oid x y z` | Zunder `core` command: `setPos oid x y z`. |
| `setShadow` | Core | `setShadow oid en` | Zunder `core` command: `setShadow oid en`. |
| `setSky` | Core | `setSky top bot` | Zunder `core` command: `setSky top bot`. |
| `setTexture3D` | Core | `setTexture3D oid style c1 c2` | Zunder `core` command: `setTexture3D oid style c1 c2`. |
| `sfxCoin` | `use "sfx"` | `sfxCoin` | Standard library `sfx` function `sfxCoin`. |
| `sfxHit` | `use "sfx"` | `sfxHit` | Standard library `sfx` function `sfxHit`. |
| `sfxJump` | `use "sfx"` | `sfxJump` | Standard library `sfx` function `sfxJump`. |
| `sfxPowerup` | `use "sfx"` | `sfxPowerup` | Standard library `sfx` function `sfxPowerup`. |
| `sfxWin` | `use "sfx"` | `sfxWin` | Standard library `sfx` function `sfxWin`. |
| `shake` | Core | `shake amt` | Zunder `core` command: `shake amt`. |
| `sin` | Core | `sin val` | Zunder `core` command: `sin val`. |
| `slice` | Core | `slice s a b` | Zunder `core` command: `slice s a b`. |
| `slider` | Core | `slider mn mx` | Zunder `core` command: `slider mn mx`. |
| `sortList` | Core | `sortList` | Zunder `core` command: `sortList`. |
| `spacer` | `use "ui"` | `spacer heightPx` | Insert vertical empty space in pixels. |
| `sphere` | Core | `sphere oid x y z rad col` | Zunder `core` command: `sphere oid x y z rad col`. |
| `splitStr` | Core | `splitStr s sep` | Zunder `core` command: `splitStr s sep`. |
| `spring` | Core | `spring goal stiff damp` | Zunder `core` command: `spring goal stiff damp`. |
| `sqrt` | Core | `sqrt val` | Zunder `core` command: `sqrt val`. |
| `startsWith` | Core | `startsWith s pfx` | Zunder `core` command: `startsWith s pfx`. |
| `stopAudio` | `use "audio"` | `stopAudio` | Stop all currently playing audio oscillators. |
| `strokeRect` | Core | `strokeRect x y rw rh col lw` | Zunder `core` command: `strokeRect x y rw rh col lw`. |
| `sub` | Core | `sub` | Zunder `core` command: `sub`. |
| `subheading` | Core | `subheading` | Zunder `core` command: `subheading`. |
| `tan` | Core | `tan val` | Zunder `core` command: `tan val`. |
| `text` | Core | `text` | Zunder `core` command: `text`. |
| `textCanvas` | Core | `textCanvas txt x y sz col` | Zunder `core` command: `textCanvas txt x y sz col`. |
| `theme` | Core | `theme mode` | Zunder `core` command: `theme mode`. |
| `time` | Core | `time` | Zunder `core` command: `time`. |
| `title` | Core | `title "App Title"` | Set the application window and page title. |
| `toJson` | Core | `toJson obj_v` | Zunder `core` command: `toJson obj_v`. |
| `toLower` | Core | `toLower s` | Zunder `core` command: `toLower s`. |
| `toNum` | Core | `toNum val` | Zunder `core` command: `toNum val`. |
| `toStr` | Core | `toStr val` | Zunder `core` command: `toStr val`. |
| `toUpper` | Core | `toUpper s` | Zunder `core` command: `toUpper s`. |
| `tone` | `use "audio"` | `tone freq duration wave` | Play a tone with wave (sine, square, sawtooth, triangle). |
| `trimStr` | Core | `trimStr s` | Zunder `core` command: `trimStr s`. |
| `try` | Core | `try` | Zunder `core` command: `try`. |
| `tween` | Core | `tween goal speed` | Zunder `core` command: `tween goal speed`. |
| `typeOf` | Core | `typeOf val` | Zunder `core` command: `typeOf val`. |
| `use` | Core | `use "lib"` | Import a built-in module or standard library. |
| `wait` | Core | `wait` | Zunder `core` command: `wait`. |
| `watch` | Core | `watch varName` | Render reactive text that updates automatically when varName changes. |
| `while` | Core | `while condition ... end` | Loop while condition is true. |
| `windowTitle` | Core | `windowTitle wt` | Zunder `core` command: `windowTitle wt`. |
| `writeFile` | Core | `writeFile fp data` | Zunder `core` command: `writeFile fp data`. |
