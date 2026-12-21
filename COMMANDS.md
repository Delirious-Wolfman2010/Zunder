# Zunder Command Reference (407 Commands)

## `core` (75)

| Command | Syntax | Description |
|---|---|---|
| `add` | `add varName amount` | Add amount to varName. |
| `assert` | `assert cond` | Built-in `core` command (cond). |
| `avgList` | `avgList outVar lst` | Built-in `core` command (outVar, lst). |
| `break` | `break` | Exit the innermost loop immediately. |
| `call` | `call fn_name` | Built-in `core` command (fn_name). |
| `callOut` | `callOut outVar functionName arg1 arg2` | Call a function and store its return value in outVar. |
| `catch` | `catch` | Handle errors thrown in a try block. |
| `ceil` | `ceil varName` | Round varName up to the nearest integer. |
| `clearList` | `clearList listName` | Remove all elements from listName. |
| `clone` | `clone outVar src_e` | Built-in `core` command (outVar, src_e). |
| `coalesce` | `coalesce outVar a b` | Built-in `core` command (outVar, a, b). |
| `continue` | `continue` | Skip to the next iteration of the current loop. |
| `countItem` | `countItem outVar lst value` | Built-in `core` command (outVar, lst, value). |
| `dec` | `dec varName` | Built-in `core` command (varName). |
| `delKey` | `delKey d k` | Built-in `core` command (d, k). |
| `dict` | `dict dictName` | Initialize an empty key-value dictionary. |
| `div` | `div varName divisor` | Divide varName by divisor. |
| `each` | `each item in listName ... end` | Iterate over every element in a list. |
| `elif` | `elif condition` | Else-if branch inside an if block. |
| `else` | `else` | Fallback branch inside an if block. |
| `end` | `end` | Close a block (if, repeat, while, each, fn, card, row, box, button, page, try). |
| `fillList` | `fillList outVar n value` | Built-in `core` command (outVar, n, value). |
| `floor` | `floor objId fw fd color` | Built-in `core` command (objId, fw, fd, color). |
| `fn` | `fn functionName arg1 arg2 ... end` | Define a reusable function with optional parameters. |
| `for` | `for ...` | Built-in `core` command. |
| `get` | `get outVar listName index` | Read element at index from listName into outVar. |
| `getKey` | `getKey outVar d k` | Built-in `core` command (outVar, d, k). |
| `hasItem` | `hasItem outVar l value` | Built-in `core` command (outVar, l, value). |
| `hasKey` | `hasKey outVar d k` | Built-in `core` command (outVar, d, k). |
| `icon` | `icon` | Built-in `core` command (no arguments). |
| `if` | `if cond elif_cond` | Built-in `core` command (cond, elif_cond). |
| `inc` | `inc varName` | Built-in `core` command (varName). |
| `indexOfItem` | `indexOfItem outVar lst item` | Built-in `core` command (outVar, lst, item). |
| `isBool` | `isBool outVar x` | Built-in `core` command (outVar, x). |
| `isDict` | `isDict outVar x` | Built-in `core` command (outVar, x). |
| `isEmpty` | `isEmpty outVar x` | Built-in `core` command (outVar, x). |
| `isList` | `isList outVar x` | Built-in `core` command (outVar, x). |
| `isNumber` | `isNumber outVar x` | Built-in `core` command (outVar, x). |
| `isString` | `isString outVar x` | Built-in `core` command (outVar, x). |
| `joinList` | `joinList outVar lst sep` | Built-in `core` command (outVar, lst, sep). |
| `keys` | `keys outVar d` | Built-in `core` command (outVar, d). |
| `len` | `len outVar listOrString` | Store the length of a list or string in outVar. |
| `let` | `let varName = value  |  let varName to value` | Create or update a variable. |
| `list` | `list listName` | Initialize an empty list. |
| `maxList` | `maxList outVar lst` | Built-in `core` command (outVar, lst). |
| `mergeDict` | `mergeDict dst src_e` | Built-in `core` command (dst, src_e). |
| `minList` | `minList outVar lst` | Built-in `core` command (outVar, lst). |
| `mod` | `mod varName divisor` | Set varName to varName modulo divisor. |
| `mul` | `mul varName factor` | Multiply varName by factor. |
| `pow` | `pow varName exponent` | Raise varName to exponent. |
| `push` | `push l` | Built-in `core` command (l). |
| `rangeList` | `rangeList outVar a b` | Built-in `core` command (outVar, a, b). |
| `remove` | `remove listName index` | Remove element at index from listName. |
| `repeat` | `repeat count ... end` | Repeat a block a fixed number of times. |
| `return` | `return value` | Return a value from the current function. |
| `reverseList` | `reverseList listName` | Reverse the order of elements in listName. |
| `round` | `round varName` | Round varName to the nearest integer. |
| `setKey` | `setKey d k varName` | Built-in `core` command (d, k, varName). |
| `shuffleList` | `shuffleList lst` | Built-in `core` command (lst). |
| `sleep` | `sleep milliseconds` | Built-in `core` command (milliseconds). |
| `sliceList` | `sliceList outVar lst a b` | Built-in `core` command (outVar, lst, a, b). |
| `sortList` | `sortList listName` | Sort listName in ascending order. |
| `sub` | `sub varName amount` | Subtract amount from varName. |
| `sumList` | `sumList outVar lst` | Built-in `core` command (outVar, lst). |
| `swap` | `swap a b` | Built-in `core` command (a, b). |
| `title` | `title` | Built-in `core` command (no arguments). |
| `toNum` | `toNum outVar value` | Built-in `core` command (outVar, value). |
| `toStr` | `toStr outVar value` | Convert a number or value to a string. |
| `try` | `try` | Built-in `core` command (no arguments). |
| `typeOf` | `typeOf outVar value` | Store the runtime type name of value in outVar. |
| `uniqueList` | `uniqueList outVar lst` | Built-in `core` command (outVar, lst). |
| `use` | `use ...` | Built-in `core` command. |
| `values` | `values outVar d` | Built-in `core` command (outVar, d). |
| `watch` | `watch varName` | Render reactive text that updates automatically when varName changes. |
| `while` | `while condition ... end` | Loop while condition evaluates to true. |

## `ui` (44)

| Command | Syntax | Description |
|---|---|---|
| `alertBox` | `alertBox txt color` | Built-in `ui` command (txt, color). |
| `avatar` | `avatar url size` | Built-in `ui` command (url, size). |
| `badge` | `badge txt color` | Built-in `ui` command (txt, color). |
| `bg` | `bg color` | Built-in `ui` command (color). |
| `box` | `box` | Built-in `ui` command (no arguments). |
| `button` | `button label` | Built-in `ui` command (label). |
| `card` | `card ...` | Built-in `ui` command. |
| `checkbox` | `checkbox varName label` | Built-in `ui` command (varName, label). |
| `clear` | `clear` | Clear dynamic UI elements. |
| `closeModal` | `closeModal` | Built-in `ui` command (no arguments). |
| `codeBlock` | `codeBlock txt` | Built-in `ui` command (txt). |
| `color` | `color color` | Built-in `ui` command (color). |
| `colorInput` | `colorInput varName` | Built-in `ui` command (varName). |
| `cursor` | `cursor cur` | Built-in `ui` command (cur). |
| `dateInput` | `dateInput varName` | Built-in `ui` command (varName). |
| `divider` | `divider` | Render a horizontal divider line. |
| `editor` | `editor varName rows placeholder` | Built-in `ui` command (varName, rows, placeholder). |
| `focus` | `focus selector` | Built-in `ui` command (selector). |
| `frame` | `frame frameId htmlVar` | Render an isolated live HTML preview frame. |
| `goTo` | `goTo` | Built-in `ui` command (no arguments). |
| `heading` | `heading ...` | Built-in `ui` command. |
| `hide` | `hide selector` | Built-in `ui` command (selector). |
| `hud` | `hud ... end` | Render a floating heads-up display overlay. |
| `image` | `image src_e` | Built-in `ui` command (src_e). |
| `input` | `input varName placeholder` | Built-in `ui` command (varName, placeholder). |
| `link` | `link label href` | Built-in `ui` command (label, href). |
| `modal` | `modal title body` | Built-in `ui` command (title, body). |
| `navLink` | `navLink label pid` | Built-in `ui` command (label, pid). |
| `numberInput` | `numberInput varName placeholder` | Built-in `ui` command (varName, placeholder). |
| `page` | `page` | Built-in `ui` command (no arguments). |
| `progress` | `progress value max` | Render a horizontal progress bar. |
| `row` | `row ...` | Built-in `ui` command. |
| `scrollTo` | `scrollTo y` | Built-in `ui` command (y). |
| `select` | `select varName optionsList` | Render a dropdown selector bound to varName. |
| `show` | `show selector` | Built-in `ui` command (selector). |
| `slider` | `slider varName min max` | Render an interactive numeric range slider. |
| `spacer` | `spacer heightPx` | Insert vertical spacing in pixels. |
| `spinner` | `spinner` | Built-in `ui` command (no arguments). |
| `subheading` | `subheading ...` | Built-in `ui` command. |
| `text` | `text ...` | Built-in `ui` command. |
| `textarea` | `textarea varName placeholder` | Built-in `ui` command (varName, placeholder). |
| `theme` | `theme mode` | Built-in `ui` command (mode). |
| `toggle` | `toggle varName label` | Built-in `ui` command (varName, label). |
| `windowTitle` | `windowTitle wt` | Built-in `ui` command (wt). |

## `canvas` (29)

| Command | Syntax | Description |
|---|---|---|
| `arc` | `arc canvasId x y r startAngle endAngle color` | Built-in `canvas` command (canvasId, x, y, r, startAngle, endAngle, color). |
| `burst` | `burst canvasId cx cy count radius color` | Built-in `canvas` command (canvasId, cx, cy, count, radius, color). |
| `canvas` | `canvas canvasId width height` | Create a 2D drawing canvas. |
| `checkTileHit` | `checkTileHit outVar x y tileSize targetCol targetRow` | Built-in `canvas` command (outVar, x, y, tileSize, targetCol, targetRow). |
| `circle` | `circle canvasId x y r color` | Built-in `canvas` command (canvasId, x, y, r, color). |
| `clearCanvas` | `clearCanvas canvasId` | Clear all drawings on canvasId. |
| `clearShadow2D` | `clearShadow2D canvasId` | Built-in `canvas` command (canvasId). |
| `drawAnimSprite` | `drawAnimSprite canvasId x y size frame color1 color2 color3` | Built-in `canvas` command (canvasId, x, y, size, frame, color1, color2, color3). |
| `drawGrid` | `drawGrid canvasId step color` | Built-in `canvas` command (canvasId, step, color). |
| `drawSprite` | `drawSprite canvasId x y size color1 color2` | Built-in `canvas` command (canvasId, x, y, size, color1, color2). |
| `drawTileMap` | `drawTileMap canvasId cols rows tileSize color1 color2` | Built-in `canvas` command (canvasId, cols, rows, tileSize, color1, color2). |
| `ellipse` | `ellipse canvasId x y radiusX radiusY color` | Built-in `canvas` command (canvasId, x, y, radiusX, radiusY, color). |
| `imageCanvas` | `imageCanvas canvasId src_e x y iw ih` | Built-in `canvas` command (canvasId, src_e, x, y, iw, ih). |
| `line` | `line id x1 y1 x2 y2 color` | Built-in `canvas` command (id, x1, y1, x2, y2, color). |
| `poly` | `poly id x1 y1 x2 y2 x3 y3 color` | Built-in `canvas` command (id, x1, y1, x2, y2, x3, y3, color). |
| `rect` | `rect canvasId x y width height color` | Built-in `canvas` command (canvasId, x, y, width, height, color). |
| `restoreCanvas` | `restoreCanvas canvasId` | Built-in `canvas` command (canvasId). |
| `rotateCanvas` | `rotateCanvas canvasId r` | Built-in `canvas` command (canvasId, r). |
| `roundRect` | `roundRect canvasId x y w h r color` | Built-in `canvas` command (canvasId, x, y, w, h, r, color). |
| `saveCanvas` | `saveCanvas canvasId` | Built-in `canvas` command (canvasId). |
| `scaleCanvas` | `scaleCanvas canvasId sx sy` | Built-in `canvas` command (canvasId, sx, sy). |
| `setAlpha` | `setAlpha canvasId a` | Built-in `canvas` command (canvasId, a). |
| `setLineWidth` | `setLineWidth canvasId w` | Built-in `canvas` command (canvasId, w). |
| `setShadow2D` | `setShadow2D canvasId blur color` | Built-in `canvas` command (canvasId, blur, color). |
| `star` | `star canvasId cx cy points innerRadius outerRadius color` | Built-in `canvas` command (canvasId, cx, cy, points, innerRadius, outerRadius, color). |
| `strokeRect` | `strokeRect canvasId x y width height color lineWidth` | Built-in `canvas` command (canvasId, x, y, width, height, color, lineWidth). |
| `textCanvas` | `textCanvas canvasId txt x y size color` | Built-in `canvas` command (canvasId, txt, x, y, size, color). |
| `translateCanvas` | `translateCanvas canvasId x y` | Built-in `canvas` command (canvasId, x, y). |
| `triangle` | `triangle canvasId x1 y1 x2 y2 x3 y3 color` | Built-in `canvas` command (canvasId, x1, y1, x2, y2, x3, y3, color). |

## `threeD` (40)

| Command | Syntax | Description |
|---|---|---|
| `ambientLight` | `ambientLight color intensity` | Built-in `threeD` command (color, intensity). |
| `capsule` | `capsule objId x y z r length color` | Built-in `threeD` command (objId, x, y, z, r, length, color). |
| `checkHit3D` | `checkHit3D heightVar ida idb md` | Built-in `threeD` command (heightVar, ida, idb, md). |
| `cloneObj` | `cloneObj srcId dstId` | Built-in `threeD` command (srcId, dstId). |
| `cone` | `cone objId x y z r h color` | Built-in `threeD` command (objId, x, y, z, r, h, color). |
| `cube` | `cube objId x y z size color` | Built-in `threeD` command (objId, x, y, z, size, color). |
| `cylinder` | `cylinder objId x y z r h color` | Built-in `threeD` command (objId, x, y, z, r, h, color). |
| `dirLight` | `dirLight lightId x y z color intensity` | Built-in `threeD` command (lightId, x, y, z, color, intensity). |
| `distance3D` | `distance3D outVar a b` | Built-in `threeD` command (outVar, a, b). |
| `followObj3D` | `followObj3D objId offsetX offsetY offsetZ` | Built-in `threeD` command (objId, offsetX, offsetY, offsetZ). |
| `fullScene` | `fullScene` | Initialize a full-window 3D WebGL scene. |
| `getPos3D` | `getPos3D offsetX offsetY offsetZ objId` | Built-in `threeD` command (offsetX, offsetY, offsetZ, objId). |
| `hemiLight` | `hemiLight skyColor groundColor intensity` | Built-in `threeD` command (skyColor, groundColor, intensity). |
| `hideObj` | `hideObj objId` | Built-in `threeD` command (objId). |
| `lookAt` | `lookAt x y z` | Aim the 3D camera at (x, y, z). |
| `lookAtObj` | `lookAtObj objId x y z` | Built-in `threeD` command (objId, x, y, z). |
| `moveObj` | `moveObj name dx dy dz` | Built-in `threeD` command (name, dx, dy, dz). |
| `orbitCamera3D` | `orbitCamera3D angle radius h` | Built-in `threeD` command (angle, radius, h). |
| `plane` | `plane objId x y z w d color` | Built-in `threeD` command (objId, x, y, z, w, d, color). |
| `pointLight` | `pointLight objId x y z intensity color` | Built-in `threeD` command (objId, x, y, z, intensity, color). |
| `removeObj` | `removeObj name` | Built-in `threeD` command (name). |
| `ring3D` | `ring3D objId x y z innerRadius outerRadius color` | Built-in `threeD` command (objId, x, y, z, innerRadius, outerRadius, color). |
| `rotateObj` | `rotateObj objId radiusX radiusY rz` | Built-in `threeD` command (objId, radiusX, radiusY, rz). |
| `scaleObj` | `scaleObj objId sx sy size` | Built-in `threeD` command (objId, sx, sy, size). |
| `scene` | `scene width height` | Initialize an embedded 3D WebGL scene. |
| `setCamera` | `setCamera x y z` | Set the 3D camera position. |
| `setColor3D` | `setColor3D objId color` | Built-in `threeD` command (objId, color). |
| `setFog` | `setFog color near far` | Built-in `threeD` command (color, near, far). |
| `setGlow` | `setGlow objId color intensity` | Built-in `threeD` command (objId, color, intensity). |
| `setOpacity3D` | `setOpacity3D objId opacity` | Built-in `threeD` command (objId, opacity). |
| `setPos` | `setPos objId x y z` | Built-in `threeD` command (objId, x, y, z). |
| `setShadow` | `setShadow objId en` | Built-in `threeD` command (objId, en). |
| `setSky` | `setSky top bot` | Built-in `threeD` command (top, bot). |
| `setTexture3D` | `setTexture3D objId style color1 color2` | Built-in `threeD` command (objId, style, color1, color2). |
| `setWireframe` | `setWireframe objId wireframe` | Built-in `threeD` command (objId, wireframe). |
| `shakeCamera3D` | `shakeCamera3D amount` | Built-in `threeD` command (amount). |
| `showObj` | `showObj objId` | Built-in `threeD` command (objId). |
| `sphere` | `sphere objId x y z radius color` | Built-in `threeD` command (objId, x, y, z, radius, color). |
| `spotLight` | `spotLight lightId x y z color intensity` | Built-in `threeD` command (lightId, x, y, z, color, intensity). |
| `torus` | `torus objId x y z r tube color` | Built-in `threeD` command (objId, x, y, z, r, tube, color). |

## `input` (19)

| Command | Syntax | Description |
|---|---|---|
| `every` | `every seconds ... end` | Run a repeating timer loop every N seconds. |
| `getMousePos` | `getMousePos xVar yVar` | Built-in `input` command (xVar, yVar). |
| `getWindowSize` | `getWindowSize widthVar heightVar` | Built-in `input` command (widthVar, heightVar). |
| `isKeyDown` | `isKeyDown bv ke` | Built-in `input` command (bv, ke). |
| `isMouseDown` | `isMouseDown outVar` | Built-in `input` command (outVar). |
| `onCanvasClick` | `onCanvasClick canvasId xVar yVar` | Built-in `input` command (canvasId, xVar, yVar). |
| `onCanvasMove` | `onCanvasMove canvasId outX outY ... end` | Track pointer movement inside canvasId. |
| `onClick` | `onClick ... end` | Run a block on global pointer click. |
| `onDoubleClick` | `onDoubleClick     ... end` | Built-in `input` command (no arguments). |
| `onKeyDown` | `onKeyDown k` | Built-in `input` command (k). |
| `onKeyUp` | `onKeyUp k` | Built-in `input` command (k). |
| `onMouseDown` | `onMouseDown     ... end` | Built-in `input` command (no arguments). |
| `onMouseUp` | `onMouseUp     ... end` | Built-in `input` command (no arguments). |
| `onMove` | `onMove outX outY ... end` | Run a block on global pointer move with coordinates. |
| `onResize` | `onResize     ... end` | Built-in `input` command (no arguments). |
| `onRightClick` | `onRightClick     ... end` | Built-in `input` command (no arguments). |
| `onWheel` | `onWheel deltaYVar     ... end` | Built-in `input` command (deltaYVar). |
| `vibrate` | `vibrate milliseconds` | Built-in `input` command (milliseconds). |
| `wait` | `wait` | Built-in `input` command (no arguments). |

## `audio` (23)

| Command | Syntax | Description |
|---|---|---|
| `beep` | `beep freqHz durationSec` | Play a clean sine wave beep. |
| `buzz` | `buzz freqHz durationSec` | Play a retro square/sawtooth buzzer tone. |
| `chord` | `chord freqs d` | Built-in `audio` command (freqs, d). |
| `hihat` | `hihat` | Built-in `audio` command (no arguments). |
| `kick` | `kick` | Built-in `audio` command (no arguments). |
| `muteAudio` | `muteAudio` | Built-in `audio` command (no arguments). |
| `noise` | `noise d` | Built-in `audio` command (d). |
| `piano` | `piano freqHz durationSec` | Play a warm multi-harmonic piano note. |
| `playFreq` | `playFreq f d` | Built-in `audio` command (f, d). |
| `playMelody` | `playMelody notes tempo` | Built-in `audio` command (notes, tempo). |
| `setVolume` | `setVolume varName` | Built-in `audio` command (varName). |
| `sfxCoin` | `sfxCoin` | Built-in `audio` command (no arguments). |
| `sfxExplosion` | `sfxExplosion` | Built-in `audio` command (no arguments). |
| `sfxHit` | `sfxHit` | Built-in `audio` command (no arguments). |
| `sfxJump` | `sfxJump` | Built-in `audio` command (no arguments). |
| `sfxLaser` | `sfxLaser` | Built-in `audio` command (no arguments). |
| `sfxPowerup` | `sfxPowerup` | Built-in `audio` command (no arguments). |
| `sfxWin` | `sfxWin` | Built-in `audio` command (no arguments). |
| `snare` | `snare` | Built-in `audio` command (no arguments). |
| `stopAudio` | `stopAudio` | Immediately stop all active audio oscillators. |
| `sweep` | `sweep f1 f2 d` | Built-in `audio` command (f1, f2, d). |
| `tone` | `tone f d w` | Built-in `audio` command (f, d, w). |
| `unmuteAudio` | `unmuteAudio` | Built-in `audio` command (no arguments). |

## `net` (28)

| Command | Syntax | Description |
|---|---|---|
| `apiReply` | `apiReply res_e` | Built-in `net` command (res_e). |
| `base64Decode` | `base64Decode outVar text` | Built-in `net` command (outVar, text). |
| `base64Encode` | `base64Encode outVar text` | Built-in `net` command (outVar, text). |
| `callRoute` | `callRoute outVar path pay_e` | Built-in `net` command (outVar, path, pay_e). |
| `compileZunder` | `compileZunder codeVar htmlOutVar showErrors` | Compile Zunder source code dynamically into HTML. |
| `copy` | `copy text` | Copy text to the system clipboard. |
| `delCookie` | `delCookie k` | Built-in `net` command (k). |
| `fetchJson` | `fetchJson outVar url` | Built-in `net` command (outVar, url). |
| `formatDate` | `formatDate outVar milliseconds` | Built-in `net` command (outVar, milliseconds). |
| `getCookie` | `getCookie outVar k` | Built-in `net` command (outVar, k). |
| `hashStr` | `hashStr outVar text` | Built-in `net` command (outVar, text). |
| `httpGet` | `httpGet outVar url` | Built-in `net` command (outVar, url). |
| `httpPost` | `httpPost outVar url body` | Built-in `net` command (outVar, url, body). |
| `load` | `load k varName` | Built-in `net` command (k, varName). |
| `notify` | `notify first body` | Built-in `net` command (first, body). |
| `nowISO` | `nowISO outVar` | Built-in `net` command (outVar). |
| `onRoute` | `onRoute path req_v` | Built-in `net` command (path, req_v). |
| `openUrl` | `openUrl url` | Built-in `net` command (url). |
| `parseJson` | `parseJson outVar jsonString` | Parse a JSON string into a Zunder dict/list. |
| `paste` | `paste outVar` | Read text from the system clipboard into outVar. |
| `queryParam` | `queryParam outVar k` | Built-in `net` command (outVar, k). |
| `save` | `save k varName` | Built-in `net` command (k, varName). |
| `setCookie` | `setCookie k varName` | Built-in `net` command (k, varName). |
| `time` | `time outVar` | Get current Unix timestamp in milliseconds. |
| `toJson` | `toJson outVar value` | Serialize a Zunder value to a JSON string. |
| `urlDecode` | `urlDecode outVar x` | Built-in `net` command (outVar, x). |
| `urlEncode` | `urlEncode outVar x` | Built-in `net` command (outVar, x). |
| `uuid` | `uuid outVar` | Built-in `net` command (outVar). |

## `math` (44)

| Command | Syntax | Description |
|---|---|---|
| `abs` | `abs outVar value` | Store the absolute value in outVar. |
| `acos` | `acos ...` | Built-in `math` command. |
| `angle2D` | `angle2D varName x1 y1 x2 y2` | Built-in `math` command (varName, x1, y1, x2, y2). |
| `asin` | `asin ...` | Built-in `math` command. |
| `atan` | `atan ...` | Built-in `math` command. |
| `atan2` | `atan2 outVar y x` | Store angle in radians from (x, y) in outVar. |
| `cToF` | `cToF varName c` | Built-in `math` command (varName, c). |
| `clamp` | `clamp outVar value min max` | Clamp value between min and max into outVar. |
| `clampNum` | `clampNum varName x min max` | Built-in `math` command (varName, x, min, max). |
| `cos` | `cos outVar radians` | Store cosine of radians in outVar. |
| `cosh` | `cosh ...` | Built-in `math` command. |
| `degToRad` | `degToRad varName d` | Built-in `math` command (varName, d). |
| `dist2D` | `dist2D varName x1 y1 x2 y2` | Built-in `math` command (varName, x1, y1, x2, y2). |
| `dist3D` | `dist3D varName x1 y1 z1 x2 y2 z2` | Built-in `math` command (varName, x1, y1, z1, x2, y2, z2). |
| `exp` | `exp ...` | Built-in `math` command. |
| `fToC` | `fToC varName f` | Built-in `math` command (varName, f). |
| `factorial` | `factorial varName n` | Built-in `math` command (varName, n). |
| `gcd` | `gcd varName a b` | Built-in `math` command (varName, a, b). |
| `hypot` | `hypot varName a b` | Built-in `math` command (varName, a, b). |
| `invLerp` | `invLerp varName a b value` | Built-in `math` command (varName, a, b, value). |
| `isPrime` | `isPrime varName n` | Built-in `math` command (varName, n). |
| `kgToLb` | `kgToLb varName kg` | Built-in `math` command (varName, kg). |
| `kmToMi` | `kmToMi varName km` | Built-in `math` command (varName, km). |
| `lbToKg` | `lbToKg varName lb` | Built-in `math` command (varName, lb). |
| `lcm` | `lcm varName a b` | Built-in `math` command (varName, a, b). |
| `lerp` | `lerp outVar a b t` | Linearly interpolate between a and b by t (0..1). |
| `lerpNum` | `lerpNum varName a b t` | Built-in `math` command (varName, a, b, t). |
| `log` | `log ...` | Built-in `math` command. |
| `log10` | `log10 ...` | Built-in `math` command. |
| `log2` | `log2 ...` | Built-in `math` command. |
| `max` | `max outVar a b` | Store the larger of a and b in outVar. |
| `miToKm` | `miToKm varName mi` | Built-in `math` command (varName, mi). |
| `min` | `min outVar a b` | Store the smaller of a and b in outVar. |
| `radToDeg` | `radToDeg varName r` | Built-in `math` command (varName, r). |
| `random` | `random outVar min max` | Generate a random number between min and max. |
| `randomFloat` | `randomFloat varName min max` | Built-in `math` command (varName, min, max). |
| `randomInt` | `randomInt varName min max` | Built-in `math` command (varName, min, max). |
| `remap` | `remap varName value inMin inMax outMin outMax` | Built-in `math` command (varName, value, inMin, inMax, outMin, outMax). |
| `sign` | `sign ...` | Built-in `math` command. |
| `sin` | `sin outVar radians` | Store sine of radians in outVar. |
| `sinh` | `sinh ...` | Built-in `math` command. |
| `sqrt` | `sqrt outVar value` | Store the square root of value in outVar. |
| `tan` | `tan outVar radians` | Store tangent of radians in outVar. |
| `tanh` | `tanh ...` | Built-in `math` command. |

## `str` (36)

| Command | Syntax | Description |
|---|---|---|
| `appendStr` | `appendStr varName add_s` | Built-in `str` command (varName, add_s). |
| `camelCase` | `camelCase varName text` | Built-in `str` command (varName, text). |
| `capitalize` | `capitalize varName text` | Built-in `str` command (varName, text). |
| `charAt` | `charAt outVar s idx` | Built-in `str` command (outVar, s, idx). |
| `charCode` | `charCode outVar s` | Built-in `str` command (outVar, s). |
| `contains` | `contains outVar s sub` | Built-in `str` command (outVar, s, sub). |
| `countSubstr` | `countSubstr varName text sub` | Built-in `str` command (varName, text, sub). |
| `endsWith` | `endsWith varName text sfx` | Built-in `str` command (varName, text, sfx). |
| `formatNum` | `formatNum varName number decimals` | Built-in `str` command (varName, number, decimals). |
| `hasMinLength` | `hasMinLength varName text n` | Built-in `str` command (varName, text, n). |
| `indexOf` | `indexOf outVar s sub` | Built-in `str` command (outVar, s, sub). |
| `isAlnum` | `isAlnum varName text` | Built-in `str` command (varName, text). |
| `isAlpha` | `isAlpha varName text` | Built-in `str` command (varName, text). |
| `isDigit` | `isDigit varName text` | Built-in `str` command (varName, text). |
| `isEmail` | `isEmail varName text` | Built-in `str` command (varName, text). |
| `isUrl` | `isUrl varName text` | Built-in `str` command (varName, text). |
| `joinStr` | `joinStr outVar l sep` | Built-in `str` command (outVar, l, sep). |
| `kebabCase` | `kebabCase varName text` | Built-in `str` command (varName, text). |
| `lines` | `lines varName text` | Built-in `str` command (varName, text). |
| `padEnd` | `padEnd varName text n ch` | Built-in `str` command (varName, text, n, ch). |
| `padStart` | `padStart varName text n ch` | Built-in `str` command (varName, text, n, ch). |
| `regexMatch` | `regexMatch varName text pattern` | Built-in `str` command (varName, text, pattern). |
| `regexReplace` | `regexReplace varName text pattern replacement` | Built-in `str` command (varName, text, pattern, replacement). |
| `repeatStr` | `repeatStr varName text n` | Built-in `str` command (varName, text, n). |
| `replaceStr` | `replaceStr outVar s old_s new_s` | Built-in `str` command (outVar, s, old_s, new_s). |
| `reverseStr` | `reverseStr varName text` | Built-in `str` command (varName, text). |
| `slice` | `slice outVar s a b` | Built-in `str` command (outVar, s, a, b). |
| `snakeCase` | `snakeCase varName text` | Built-in `str` command (varName, text). |
| `splitStr` | `splitStr out_l s sep` | Built-in `str` command (out_l, s, sep). |
| `startsWith` | `startsWith outVar s pfx` | Built-in `str` command (outVar, s, pfx). |
| `stripHtml` | `stripHtml varName text` | Built-in `str` command (varName, text). |
| `titleCase` | `titleCase varName text` | Built-in `str` command (varName, text). |
| `toLower` | `toLower outVar s` | Built-in `str` command (outVar, s). |
| `toUpper` | `toUpper outVar s` | Built-in `str` command (outVar, s). |
| `trimStr` | `trimStr outVar str` | Trim leading and trailing whitespace. |
| `words` | `words varName text` | Built-in `str` command (varName, text). |

## `fs` (13)

| Command | Syntax | Description |
|---|---|---|
| `appendFile` | `appendFile path data` | Built-in `fs` command (path, data). |
| `deleteFile` | `deleteFile path` | Built-in `fs` command (path). |
| `fileExists` | `fileExists outVar fp` | Built-in `fs` command (outVar, fp). |
| `openFileDialog` | `openFileDialog outPathVar` | Open native file picker and store chosen path. |
| `pathBase` | `pathBase outVar path` | Built-in `fs` command (outVar, path). |
| `pathDir` | `pathDir outVar path` | Built-in `fs` command (outVar, path). |
| `pathExt` | `pathExt outVar path` | Built-in `fs` command (outVar, path). |
| `pathJoin` | `pathJoin outVar a b` | Built-in `fs` command (outVar, a, b). |
| `readFile` | `readFile outVar fp` | Built-in `fs` command (outVar, fp). |
| `readJson` | `readJson outVar path` | Built-in `fs` command (outVar, path). |
| `saveFileDialog` | `saveFileDialog in_code cur_path` | Built-in `fs` command (in_code, cur_path). |
| `writeFile` | `writeFile fp data` | Built-in `fs` command (fp, data). |
| `writeJson` | `writeJson path obj` | Built-in `fs` command (path, obj). |

## `sys` (10)

| Command | Syntax | Description |
|---|---|---|
| `execCmd` | `execCmd outVar cmd_s` | Built-in `sys` command (outVar, cmd_s). |
| `exitApp` | `exitApp` | Terminate the running application immediately. |
| `getArgs` | `getArgs outList` | Read command-line arguments into outList. |
| `getLanguage` | `getLanguage outVar` | Built-in `sys` command (outVar). |
| `getPlatform` | `getPlatform outVar` | Built-in `sys` command (outVar). |
| `getUserAgent` | `getUserAgent outVar` | Built-in `sys` command (outVar). |
| `isOnline` | `isOnline outVar` | Built-in `sys` command (outVar). |
| `printLine` | `printLine` | Built-in `sys` command (no arguments). |
| `screenHeight` | `screenHeight outVar` | Built-in `sys` command (outVar). |
| `screenWidth` | `screenWidth outVar` | Built-in `sys` command (outVar). |

## `anim` (19)

| Command | Syntax | Description |
|---|---|---|
| `damp` | `damp varName a b lam dt` | Built-in `anim` command (varName, a, b, lam, dt). |
| `easeInCubic` | `easeInCubic varName t` | Built-in `anim` command (varName, t). |
| `easeInElastic` | `easeInElastic varName t` | Built-in `anim` command (varName, t). |
| `easeInOutCubic` | `easeInOutCubic varName t` | Built-in `anim` command (varName, t). |
| `easeInOutQuad` | `easeInOutQuad varName t` | Built-in `anim` command (varName, t). |
| `easeInQuad` | `easeInQuad varName t` | Built-in `anim` command (varName, t). |
| `easeOutBounce` | `easeOutBounce varName t` | Built-in `anim` command (varName, t). |
| `easeOutCubic` | `easeOutCubic varName t` | Built-in `anim` command (varName, t). |
| `easeOutElastic` | `easeOutElastic varName t` | Built-in `anim` command (varName, t). |
| `easeOutQuad` | `easeOutQuad varName t` | Built-in `anim` command (varName, t). |
| `moveTowards` | `moveTowards varName cur tgt_e step` | Built-in `anim` command (varName, cur, tgt_e, step). |
| `pingPong` | `pingPong varName t length` | Built-in `anim` command (varName, t, length). |
| `pulse` | `pulse varName min max speed` | Oscillate varName smoothly between min and max. |
| `shake` | `shake varName amount` | Apply random screen-shake offset to varName. |
| `smootherstep` | `smootherstep varName e0 e1 x` | Built-in `anim` command (varName, e0, e1, x). |
| `smoothstep` | `smoothstep varName e0 e1 x` | Built-in `anim` command (varName, e0, e1, x). |
| `spring` | `spring varName velVar target stiffness damping` | Advance spring physics simulation on varName. |
| `tween` | `tween varName target speed` | Smoothly move varName toward target. |
| `wave` | `wave varName t amp freqHz` | Built-in `anim` command (varName, t, amp, freqHz). |

## `colors` (16)

| Command | Syntax | Description |
|---|---|---|
| `colorAmber` | `colorAmber` | Standard library `colors` item. |
| `colorBlack` | `colorBlack` | Standard library `colors` item. |
| `colorCrimson` | `colorCrimson` | Standard library `colors` item. |
| `colorCyan` | `colorCyan` | Standard library `colors` item. |
| `colorEmerald` | `colorEmerald` | Standard library `colors` item. |
| `colorGold` | `colorGold` | Standard library `colors` item. |
| `colorIndigo` | `colorIndigo` | Standard library `colors` item. |
| `colorLime` | `colorLime` | Standard library `colors` item. |
| `colorOrange` | `colorOrange` | Standard library `colors` item. |
| `colorPink` | `colorPink` | Standard library `colors` item. |
| `colorRose` | `colorRose` | Standard library `colors` item. |
| `colorSky` | `colorSky` | Standard library `colors` item. |
| `colorSlate` | `colorSlate` | Standard library `colors` item. |
| `colorTeal` | `colorTeal` | Standard library `colors` item. |
| `colorViolet` | `colorViolet` | Standard library `colors` item. |
| `colorWhite` | `colorWhite` | Standard library `colors` item. |

## `physics` (11)

| Command | Syntax | Description |
|---|---|---|
| `applyDrag` | `applyDrag velVar factor` | Standard library `physics` item. |
| `applyGravity` | `applyGravity velVar grav dt` | Standard library `physics` item. |
| `bounceBounds` | `bounceBounds posVar velVar minVal maxVal bounce` | Standard library `physics` item. |
| `checkBoxHit` | `checkBoxHit hitVar x1 y1 w1 h1 x2 y2 w2 h2` | Standard library `physics` item. |
| `checkCircleHit` | `checkCircleHit hitVar x1 y1 r1 x2 y2 r2` | Standard library `physics` item. |
| `hitVar` | `hitVar` | Standard library `physics` item. |
| `keepInBounds` | `keepInBounds posVar minVal maxVal` | Standard library `physics` item. |
| `outVar` | `outVar` | Standard library `physics` item. |
| `pointInBox` | `pointInBox outVar px py bx by bw bh` | Standard library `physics` item. |
| `pointInCircle` | `pointInCircle outVar px py cx cy r` | Standard library `physics` item. |
| `posVar` | `posVar` | Standard library `physics` item. |

### `piano` & `stopVoice` (`audio`)

- `piano freq dur [voiceId]` — Play a 4-partial piano voice at `freq` Hz for `dur` seconds. Passing an optional `voiceId` registers a polyphonic voice handle so multiple held keys ring together.
- `stopVoice id` — Fade out a single active `piano` voice using a ~`0.5s` damper release tail without cutting off other held voices.

## Recent Commands
- `audioTime outVar` — Read current hardware audio clock time in seconds.
- `clap` / `tom` / `rim` — Built-in percussion hits (`audio`).
- `useCanvas canvasId` — Set active default canvas target (`canvas`).
- `assertEq actual expected` / `assertTrue cond` — Runtime assertions (`core`).

## Built-in Examples
- `zunder -e calculator` — Launch the **Zunder ZG-1** graphing calculator (**ZunderOS 1.0**) with `DEG`/`RAD` trig, `A`–`Z` `STO▸`/`RCL` registers, `DEC-10`/`FIX4`/`SCI` display modes, and `FN=`/`TRACE` plotting.
