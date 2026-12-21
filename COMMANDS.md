# Zunder Command Reference (`v1.0.0-alpha.100`)

Complete reference for all **414** core commands and standard library modules (`zunder docs <command>` / `zunder -D`).

## `math` (44)

| Command | Syntax | Description | Example |
| --- | --- | --- | --- |
| `abs` | `abs outVar value` | Store the absolute value in outVar. | `abs d -5` |
| `acos` | `acos outVar value` | Compute the arccosine (in radians) of value. | `acos angle 0.5` |
| `angle2D` | `angle2D varName x1 y1 x2 y2` | Built-in `math` command (varName, x1, y1, x2, y2). | `angle2D 10 10 10 10 10` |
| `asin` | `asin outVar value` | Compute the arcsine (in radians) of value. | `asin angle 0.5` |
| `atan` | `atan outVar value` | Compute the arctangent (in radians) of value. | `atan angle 1.0` |
| `atan2` | `atan2 outVar y x` | Store angle in radians from (x, y) in outVar. | `atan2 ang dy dx` |
| `cToF` | `cToF varName c` | Built-in `math` command (varName, c). | `cToF 10 10` |
| `clamp` | `clamp outVar value min max` | Clamp value between min and max into outVar. | `clamp hp hp 0 100` |
| `clampNum` | `clampNum varName x min max` | Built-in `math` command (varName, x, min, max). | `clampNum 10 10 10 10` |
| `cos` | `cos outVar radians` | Store cosine of radians in outVar. | `cos x angle` |
| `cosh` | `cosh outVar value` | Compute the hyperbolic cosine of value. | `cosh res 1.0` |
| `degToRad` | `degToRad varName d` | Built-in `math` command (varName, d). | `degToRad 10 10` |
| `dist2D` | `dist2D varName x1 y1 x2 y2` | Built-in `math` command (varName, x1, y1, x2, y2). | `dist2D 10 10 10 10 10` |
| `dist3D` | `dist3D varName x1 y1 z1 x2 y2 z2` | Built-in `math` command (varName, x1, y1, z1, x2, y2, z2). | `dist3D 10 10 10 10 10 10 10` |
| `exp` | `exp outVar value` | Compute e raised to the power of value. | `exp res 2` |
| `fToC` | `fToC varName f` | Built-in `math` command (varName, f). | `fToC 10 10` |
| `factorial` | `factorial varName n` | Built-in `math` command (varName, n). | `factorial 10 10` |
| `gcd` | `gcd varName a b` | Built-in `math` command (varName, a, b). | `gcd 10 10 10` |
| `hypot` | `hypot varName a b` | Built-in `math` command (varName, a, b). | `hypot 10 10 10` |
| `invLerp` | `invLerp varName a b value` | Built-in `math` command (varName, a, b, value). | `invLerp 10 10 10 10` |
| `isPrime` | `isPrime varName n` | Built-in `math` command (varName, n). | `isPrime 10 10` |
| `kgToLb` | `kgToLb varName kg` | Built-in `math` command (varName, kg). | `kgToLb 10 10` |
| `kmToMi` | `kmToMi varName km` | Built-in `math` command (varName, km). | `kmToMi 10 10` |
| `lbToKg` | `lbToKg varName lb` | Built-in `math` command (varName, lb). | `lbToKg 10 10` |
| `lcm` | `lcm varName a b` | Built-in `math` command (varName, a, b). | `lcm 10 10 10` |
| `lerp` | `lerp outVar a b t` | Linearly interpolate between a and b by t (0..1). | `lerp x 0 100 0.5` |
| `lerpNum` | `lerpNum varName a b t` | Built-in `math` command (varName, a, b, t). | `lerpNum 10 10 10 10` |
| `log` | `log outVar value` | Compute the natural logarithm (base e) of value. | `log res 10` |
| `log10` | `log10 outVar value` | Compute the base-10 logarithm of value. | `log10 res 100` |
| `log2` | `log2 outVar value` | Compute the base-2 logarithm of value. | `log2 res 8` |
| `max` | `max outVar a b` | Store the larger of a and b in outVar. | `max m 10 20` |
| `miToKm` | `miToKm varName mi` | Built-in `math` command (varName, mi). | `miToKm 10 10` |
| `min` | `min outVar a b` | Store the smaller of a and b in outVar. | `min m 10 20` |
| `radToDeg` | `radToDeg varName r` | Built-in `math` command (varName, r). | `radToDeg 10 10` |
| `random` | `random outVar min max` | Generate a random number between min and max. | `random r 1 100` |
| `randomFloat` | `randomFloat varName min max` | Built-in `math` command (varName, min, max). | `randomFloat 10 10 10` |
| `randomInt` | `randomInt varName min max` | Built-in `math` command (varName, min, max). | `randomInt 10 10 10` |
| `remap` | `remap varName value inMin inMax outMin outMax` | Built-in `math` command (varName, value, inMin, inMax, outMin, outMax). | `remap 10 10 10 10 10 10` |
| `sign` | `sign outVar value` | Return -1, 0, or 1 matching the sign of value. | `sign s -42` |
| `sin` | `sin outVar radians` | Store sine of radians in outVar. | `sin y angle` |
| `sinh` | `sinh outVar value` | Compute the hyperbolic sine of value. | `sinh res 1.0` |
| `sqrt` | `sqrt outVar value` | Store the square root of value in outVar. | `sqrt hyp 25` |
| `tan` | `tan outVar radians` | Store tangent of radians in outVar. | `tan t angle` |
| `tanh` | `tanh outVar value` | Compute the hyperbolic tangent of value. | `tanh res 0.5` |

## `core` (77)

| Command | Syntax | Description | Example |
| --- | --- | --- | --- |
| `add` | `add varName amount` | Add amount to varName. | `add score 10` |
| `assert` | `assert cond` | Built-in `core` command (cond). | `assert 10` |
| `avgList` | `avgList outVar lst` | Built-in `core` command (outVar, lst). | `avgList res 10` |
| `break` | `break` | Exit the innermost loop immediately. | `break` |
| `call` | `call fn_name` | Built-in `core` command (fn_name). | `call 10` |
| `callOut` | `callOut outVar functionName arg1 arg2` | Call a function and store its return value in outVar. | `callOut total addNums 4 5` |
| `catch` | `catch` | Handle errors thrown in a try block. | `catch` |
| `ceil` | `ceil varName` | Round varName up to the nearest integer. | `ceil x` |
| `clearList` | `clearList listName` | Remove all elements from listName. | `clearList items` |
| `clone` | `clone outVar src_e` | Built-in `core` command (outVar, src_e). | `clone res 10` |
| `coalesce` | `coalesce outVar a b` | Built-in `core` command (outVar, a, b). | `coalesce res 10 10` |
| `continue` | `continue` | Skip to the next iteration of the current loop. | `continue` |
| `countItem` | `countItem outVar lst value` | Built-in `core` command (outVar, lst, value). | `countItem res 10 10` |
| `dec` | `dec varName` | Built-in `core` command (varName). | `dec 10` |
| `delKey` | `delKey d k` | Built-in `core` command (d, k). | `delKey 10 10` |
| `dict` | `dict dictName` | Initialize an empty key-value dictionary. | `dict user` |
| `div` | `div varName divisor` | Divide varName by divisor. | `div total 2` |
| `each` | `each item in listName ... end` | Iterate over every element in a list. | `each item in items /     printLine item / end` |
| `elif` | `elif condition` | Else-if branch inside an if block. | `elif score == 10` |
| `else` | `else` | Fallback branch inside an if block. | `else` |
| `end` | `end` | Close a block (if, repeat, while, each, fn, card, row, box, button, page, try). | `end` |
| `fillList` | `fillList outVar n value` | Built-in `core` command (outVar, n, value). | `fillList res 10 10` |
| `floor` | `floor objId fw fd color` | Built-in `core` command (objId, fw, fd, color). | `floor "demo" 10 10 "#f97316"` |
| `fn` | `fn functionName arg1 arg2 ... end` | Define a reusable function with optional parameters. | `fn greet person /     printLine person / end` |
| `for` | `for i from start to endVal ... end` | Loop over a numeric range from start to endVal. | `for i from 1 to 5 /     printLine i / end` |
| `get` | `get outVar listName index` | Read element at index from listName into outVar. | `get first items 0` |
| `getKey` | `getKey outVar d k` | Built-in `core` command (outVar, d, k). | `getKey res 10 10` |
| `hasItem` | `hasItem outVar l value` | Built-in `core` command (outVar, l, value). | `hasItem res 10 10` |
| `hasKey` | `hasKey outVar d k` | Built-in `core` command (outVar, d, k). | `hasKey res 10 10` |
| `assertEq` | `assertEq actual expected` | Throw AssertionError if actual !== expected. | `assertEq 2 2` |
| `assertTrue` | `assertTrue cond` | Throw AssertionError if condition is false. | `assertTrue 1 == 1` |
| `icon` | `icon` | Built-in `core` command (no arguments). | `icon` |
| `if` | `if cond elif_cond` | Built-in `core` command (cond, elif_cond). | `if 10 10` |
| `inc` | `inc varName` | Built-in `core` command (varName). | `inc 10` |
| `indexOfItem` | `indexOfItem outVar lst item` | Built-in `core` command (outVar, lst, item). | `indexOfItem res 10 10` |
| `isBool` | `isBool outVar x` | Built-in `core` command (outVar, x). | `isBool res 10` |
| `isDict` | `isDict outVar x` | Built-in `core` command (outVar, x). | `isDict res 10` |
| `isEmpty` | `isEmpty outVar x` | Built-in `core` command (outVar, x). | `isEmpty res 10` |
| `isList` | `isList outVar x` | Built-in `core` command (outVar, x). | `isList res 10` |
| `isNumber` | `isNumber outVar x` | Built-in `core` command (outVar, x). | `isNumber res 10` |
| `isString` | `isString outVar x` | Built-in `core` command (outVar, x). | `isString res 10` |
| `joinList` | `joinList outVar lst sep` | Built-in `core` command (outVar, lst, sep). | `joinList res 10 10` |
| `keys` | `keys outVar d` | Built-in `core` command (outVar, d). | `keys res 10` |
| `len` | `len outVar listOrString` | Store the length of a list or string in outVar. | `len count items` |
| `let` | `let varName = value  \|  let varName to value` | Create or update a variable. | `let score = 0` |
| `list` | `list listName` | Initialize an empty list. | `list items` |
| `maxList` | `maxList outVar lst` | Built-in `core` command (outVar, lst). | `maxList res 10` |
| `mergeDict` | `mergeDict dst src_e` | Built-in `core` command (dst, src_e). | `mergeDict 10 10` |
| `minList` | `minList outVar lst` | Built-in `core` command (outVar, lst). | `minList res 10` |
| `mod` | `mod varName divisor` | Set varName to varName modulo divisor. | `mod idx 4` |
| `mul` | `mul varName factor` | Multiply varName by factor. | `mul score 2` |
| `pow` | `pow varName exponent` | Raise varName to exponent. | `pow n 2` |
| `push` | `push l` | Built-in `core` command (l). | `push 10` |
| `rangeList` | `rangeList outVar a b` | Built-in `core` command (outVar, a, b). | `rangeList res 10 10` |
| `remove` | `remove listName index` | Remove element at index from listName. | `remove items 0` |
| `repeat` | `repeat count ... end` | Repeat a block a fixed number of times. | `repeat 5 /     beep 440 0.1 / end` |
| `return` | `return value` | Return a value from the current function. | `return total` |
| `reverseList` | `reverseList listName` | Reverse the order of elements in listName. | `reverseList items` |
| `round` | `round varName` | Round varName to the nearest integer. | `round x` |
| `setKey` | `setKey d k varName` | Built-in `core` command (d, k, varName). | `setKey 10 10 10` |
| `shuffleList` | `shuffleList lst` | Built-in `core` command (lst). | `shuffleList 10` |
| `sleep` | `sleep milliseconds` | Built-in `core` command (milliseconds). | `sleep 10` |
| `sliceList` | `sliceList outVar lst a b` | Built-in `core` command (outVar, lst, a, b). | `sliceList res 10 10 10` |
| `sortList` | `sortList listName` | Sort listName in ascending order. | `sortList items` |
| `sub` | `sub varName amount` | Subtract amount from varName. | `sub hp 5` |
| `sumList` | `sumList outVar lst` | Built-in `core` command (outVar, lst). | `sumList res 10` |
| `swap` | `swap a b` | Built-in `core` command (a, b). | `swap 10 10` |
| `title` | `title` | Built-in `core` command (no arguments). | `title` |
| `toNum` | `toNum outVar value` | Built-in `core` command (outVar, value). | `toNum res 10` |
| `toStr` | `toStr outVar value` | Convert a number or value to a string. | `toStr s 42` |
| `try` | `try` | Built-in `core` command (no arguments). | `try` |
| `typeOf` | `typeOf outVar value` | Store the runtime type name of value in outVar. | `typeOf t score` |
| `uniqueList` | `uniqueList outVar lst` | Built-in `core` command (outVar, lst). | `uniqueList res 10` |
| `use` | `use "module"` | Import a built-in or pure-Zunder library module. | `use "math"` |
| `values` | `values outVar d` | Built-in `core` command (outVar, d). | `values res 10` |
| `watch` | `watch varName` | Render reactive text that updates automatically when varName changes. | `watch score` |
| `while` | `while condition ... end` | Loop while condition evaluates to true. | `while x < 10 /     add x 1 / end` |

## `ui` (44)

| Command | Syntax | Description | Example |
| --- | --- | --- | --- |
| `alertBox` | `alertBox txt color` | Built-in `ui` command (txt, color). | `alertBox 10 "#f97316"` |
| `avatar` | `avatar url size` | Built-in `ui` command (url, size). | `avatar "demo" 10` |
| `badge` | `badge txt color` | Built-in `ui` command (txt, color). | `badge 10 "#f97316"` |
| `bg` | `bg color` | Built-in `ui` command (color). | `bg "#f97316"` |
| `box` | `box` | Built-in `ui` command (no arguments). | `box` |
| `button` | `button label` | Built-in `ui` command (label). | `button "demo"` |
| `card` | `card ... end` | Group UI elements inside a styled surface container. | `card /     text "Hello" / end` |
| `checkbox` | `checkbox varName label` | Built-in `ui` command (varName, label). | `checkbox 10 "demo"` |
| `clear` | `clear` | Clear dynamic UI elements. | `clear` |
| `closeModal` | `closeModal` | Built-in `ui` command (no arguments). | `closeModal` |
| `codeBlock` | `codeBlock txt` | Built-in `ui` command (txt). | `codeBlock 10` |
| `color` | `color color` | Built-in `ui` command (color). | `color "#f97316"` |
| `colorInput` | `colorInput varName` | Built-in `ui` command (varName). | `colorInput 10` |
| `cursor` | `cursor cur` | Built-in `ui` command (cur). | `cursor 10` |
| `dateInput` | `dateInput varName` | Built-in `ui` command (varName). | `dateInput 10` |
| `divider` | `divider` | Render a horizontal divider line. | `divider` |
| `editor` | `editor varName rows placeholder` | Built-in `ui` command (varName, rows, placeholder). | `editor 10 10 "demo"` |
| `focus` | `focus selector` | Built-in `ui` command (selector). | `focus "demo"` |
| `frame` | `frame frameId htmlVar` | Render an isolated live HTML preview frame. | `frame preview htmlOut` |
| `goTo` | `goTo` | Built-in `ui` command (no arguments). | `goTo` |
| `heading` | `heading "Title"` | Render a large primary heading. | `heading "Welcome"` |
| `hide` | `hide selector` | Built-in `ui` command (selector). | `hide "demo"` |
| `hud` | `hud ... end` | Render a floating heads-up display overlay. | `hud /     watch score / end` |
| `image` | `image src_e` | Built-in `ui` command (src_e). | `image 10` |
| `input` | `input varName placeholder` | Built-in `ui` command (varName, placeholder). | `input 10 "demo"` |
| `link` | `link label href` | Built-in `ui` command (label, href). | `link "demo" 10` |
| `modal` | `modal title body` | Built-in `ui` command (title, body). | `modal "demo" 10` |
| `navLink` | `navLink label pid` | Built-in `ui` command (label, pid). | `navLink "demo" 10` |
| `numberInput` | `numberInput varName placeholder` | Built-in `ui` command (varName, placeholder). | `numberInput 10 "demo"` |
| `page` | `page` | Built-in `ui` command (no arguments). | `page` |
| `progress` | `progress value max` | Render a horizontal progress bar. | `progress hp 100` |
| `row` | `row ... end` | Arrange child UI elements horizontally in a row. | `row /     button "A" /     button "B" / end` |
| `scrollTo` | `scrollTo y` | Built-in `ui` command (y). | `scrollTo 10` |
| `select` | `select varName optionsList` | Render a dropdown selector bound to varName. | `select choice options` |
| `show` | `show selector` | Built-in `ui` command (selector). | `show "demo"` |
| `slider` | `slider varName min max` | Render an interactive numeric range slider. | `slider volume 0 100` |
| `spacer` | `spacer heightPx` | Insert vertical spacing in pixels. | `spacer 16` |
| `spinner` | `spinner` | Built-in `ui` command (no arguments). | `spinner` |
| `subheading` | `subheading "Subtitle"` | Render a secondary section heading. | `subheading "Settings"` |
| `text` | `text "Message"` | Render body text with automatic variable interpolation. | `text "Score: {score}"` |
| `textarea` | `textarea varName placeholder` | Built-in `ui` command (varName, placeholder). | `textarea 10 "demo"` |
| `theme` | `theme mode` | Built-in `ui` command (mode). | `theme 10` |
| `toggle` | `toggle varName label` | Built-in `ui` command (varName, label). | `toggle 10 "demo"` |
| `windowTitle` | `windowTitle wt` | Built-in `ui` command (wt). | `windowTitle 10` |

## `threeD` (40)

| Command | Syntax | Description | Example |
| --- | --- | --- | --- |
| `ambientLight` | `ambientLight color intensity` | Built-in `threeD` command (color, intensity). | `ambientLight "#f97316" 10` |
| `capsule` | `capsule objId x y z r length color` | Built-in `threeD` command (objId, x, y, z, r, length, color). | `capsule "demo" 10 10 10 10 10 "#f97316"` |
| `checkHit3D` | `checkHit3D heightVar ida idb md` | Built-in `threeD` command (heightVar, ida, idb, md). | `checkHit3D res 10 10 10` |
| `cloneObj` | `cloneObj srcId dstId` | Built-in `threeD` command (srcId, dstId). | `cloneObj "demo" "demo"` |
| `cone` | `cone objId x y z r h color` | Built-in `threeD` command (objId, x, y, z, r, h, color). | `cone "demo" 10 10 10 10 10 "#f97316"` |
| `cube` | `cube objId x y z size color` | Built-in `threeD` command (objId, x, y, z, size, color). | `cube "demo" 10 10 10 10 "#f97316"` |
| `cylinder` | `cylinder objId x y z r h color` | Built-in `threeD` command (objId, x, y, z, r, h, color). | `cylinder "demo" 10 10 10 10 10 "#f97316"` |
| `dirLight` | `dirLight lightId x y z color intensity` | Built-in `threeD` command (lightId, x, y, z, color, intensity). | `dirLight "demo" 10 10 10 "#f97316" 10` |
| `distance3D` | `distance3D outVar a b` | Built-in `threeD` command (outVar, a, b). | `distance3D res 10 10` |
| `followObj3D` | `followObj3D objId offsetX offsetY offsetZ` | Built-in `threeD` command (objId, offsetX, offsetY, offsetZ). | `followObj3D "demo" 10 10 10` |
| `fullScene` | `fullScene` | Initialize a full-window 3D WebGL scene. | `fullScene` |
| `getPos3D` | `getPos3D offsetX offsetY offsetZ objId` | Built-in `threeD` command (offsetX, offsetY, offsetZ, objId). | `getPos3D 10 10 10 "demo"` |
| `hemiLight` | `hemiLight skyColor groundColor intensity` | Built-in `threeD` command (skyColor, groundColor, intensity). | `hemiLight "#f97316" "#f97316" 10` |
| `hideObj` | `hideObj objId` | Built-in `threeD` command (objId). | `hideObj "demo"` |
| `lookAt` | `lookAt x y z` | Aim the 3D camera at (x, y, z). | `lookAt 0 1 0` |
| `lookAtObj` | `lookAtObj objId x y z` | Built-in `threeD` command (objId, x, y, z). | `lookAtObj "demo" 10 10 10` |
| `moveObj` | `moveObj name dx dy dz` | Built-in `threeD` command (name, dx, dy, dz). | `moveObj 10 10 10 10` |
| `orbitCamera3D` | `orbitCamera3D angle radius h` | Built-in `threeD` command (angle, radius, h). | `orbitCamera3D 10 10 10` |
| `plane` | `plane objId x y z w d color` | Built-in `threeD` command (objId, x, y, z, w, d, color). | `plane "demo" 10 10 10 10 10 "#f97316"` |
| `pointLight` | `pointLight objId x y z intensity color` | Built-in `threeD` command (objId, x, y, z, intensity, color). | `pointLight "demo" 10 10 10 10 "#f97316"` |
| `removeObj` | `removeObj name` | Built-in `threeD` command (name). | `removeObj 10` |
| `ring3D` | `ring3D objId x y z innerRadius outerRadius color` | Built-in `threeD` command (objId, x, y, z, innerRadius, outerRadius, color). | `ring3D "demo" 10 10 10 10 10 "#f97316"` |
| `rotateObj` | `rotateObj objId radiusX radiusY rz` | Built-in `threeD` command (objId, radiusX, radiusY, rz). | `rotateObj "demo" 10 10 10` |
| `scaleObj` | `scaleObj objId sx sy size` | Built-in `threeD` command (objId, sx, sy, size). | `scaleObj "demo" 10 10 10` |
| `scene` | `scene width height` | Initialize an embedded 3D WebGL scene. | `scene 640 400` |
| `setCamera` | `setCamera x y z` | Set the 3D camera position. | `setCamera 0 5 10` |
| `setColor3D` | `setColor3D objId color` | Built-in `threeD` command (objId, color). | `setColor3D "demo" "#f97316"` |
| `setFog` | `setFog color near far` | Built-in `threeD` command (color, near, far). | `setFog "#f97316" 10 10` |
| `setGlow` | `setGlow objId color intensity` | Built-in `threeD` command (objId, color, intensity). | `setGlow "demo" "#f97316" 10` |
| `setOpacity3D` | `setOpacity3D objId opacity` | Built-in `threeD` command (objId, opacity). | `setOpacity3D "demo" 10` |
| `setPos` | `setPos objId x y z` | Built-in `threeD` command (objId, x, y, z). | `setPos "demo" 10 10 10` |
| `setShadow` | `setShadow objId en` | Built-in `threeD` command (objId, en). | `setShadow "demo" 10` |
| `setSky` | `setSky top bot` | Built-in `threeD` command (top, bot). | `setSky 10 10` |
| `setTexture3D` | `setTexture3D objId style color1 color2` | Built-in `threeD` command (objId, style, color1, color2). | `setTexture3D "demo" 10 "#f97316" "#f97316"` |
| `setWireframe` | `setWireframe objId wireframe` | Built-in `threeD` command (objId, wireframe). | `setWireframe "demo" 10` |
| `shakeCamera3D` | `shakeCamera3D amount` | Built-in `threeD` command (amount). | `shakeCamera3D 10` |
| `showObj` | `showObj objId` | Built-in `threeD` command (objId). | `showObj "demo"` |
| `sphere` | `sphere objId x y z radius color` | Built-in `threeD` command (objId, x, y, z, radius, color). | `sphere "demo" 10 10 10 10 "#f97316"` |
| `spotLight` | `spotLight lightId x y z color intensity` | Built-in `threeD` command (lightId, x, y, z, color, intensity). | `spotLight "demo" 10 10 10 "#f97316" 10` |
| `torus` | `torus objId x y z r tube color` | Built-in `threeD` command (objId, x, y, z, r, tube, color). | `torus "demo" 10 10 10 10 10 "#f97316"` |

## `net` (28)

| Command | Syntax | Description | Example |
| --- | --- | --- | --- |
| `apiReply` | `apiReply res_e` | Built-in `net` command (res_e). | `apiReply 10` |
| `base64Decode` | `base64Decode outVar text` | Built-in `net` command (outVar, text). | `base64Decode res "demo"` |
| `base64Encode` | `base64Encode outVar text` | Built-in `net` command (outVar, text). | `base64Encode res "demo"` |
| `callRoute` | `callRoute outVar path pay_e` | Built-in `net` command (outVar, path, pay_e). | `callRoute res "demo" 10` |
| `compileZunder` | `compileZunder codeVar htmlOutVar showErrors` | Compile Zunder source code dynamically into HTML. | `compileZunder code previewHtml false` |
| `copy` | `copy text` | Copy text to the system clipboard. | `copy code` |
| `delCookie` | `delCookie k` | Built-in `net` command (k). | `delCookie 10` |
| `fetchJson` | `fetchJson outVar url` | Built-in `net` command (outVar, url). | `fetchJson res "demo"` |
| `formatDate` | `formatDate outVar milliseconds` | Built-in `net` command (outVar, milliseconds). | `formatDate res 10` |
| `getCookie` | `getCookie outVar k` | Built-in `net` command (outVar, k). | `getCookie res 10` |
| `hashStr` | `hashStr outVar text` | Built-in `net` command (outVar, text). | `hashStr res "demo"` |
| `httpGet` | `httpGet outVar url` | Built-in `net` command (outVar, url). | `httpGet res "demo"` |
| `httpPost` | `httpPost outVar url body` | Built-in `net` command (outVar, url, body). | `httpPost res "demo" 10` |
| `load` | `load k varName` | Built-in `net` command (k, varName). | `load 10 10` |
| `notify` | `notify first body` | Built-in `net` command (first, body). | `notify 10 10` |
| `nowISO` | `nowISO outVar` | Built-in `net` command (outVar). | `nowISO res` |
| `onRoute` | `onRoute path req_v` | Built-in `net` command (path, req_v). | `onRoute "demo" 10` |
| `openUrl` | `openUrl url` | Built-in `net` command (url). | `openUrl "demo"` |
| `parseJson` | `parseJson outVar jsonString` | Parse a JSON string into a Zunder dict/list. | `parseJson obj rawJson` |
| `paste` | `paste outVar` | Read text from the system clipboard into outVar. | `paste code` |
| `queryParam` | `queryParam outVar k` | Built-in `net` command (outVar, k). | `queryParam res 10` |
| `save` | `save k varName` | Built-in `net` command (k, varName). | `save 10 10` |
| `setCookie` | `setCookie k varName` | Built-in `net` command (k, varName). | `setCookie 10 10` |
| `time` | `time outVar` | Get current Unix timestamp in milliseconds. | `time now` |
| `toJson` | `toJson outVar value` | Serialize a Zunder value to a JSON string. | `toJson rawJson user` |
| `urlDecode` | `urlDecode outVar x` | Built-in `net` command (outVar, x). | `urlDecode res 10` |
| `urlEncode` | `urlEncode outVar x` | Built-in `net` command (outVar, x). | `urlEncode res 10` |
| `uuid` | `uuid outVar` | Built-in `net` command (outVar). | `uuid res` |

## `fs` (13)

| Command | Syntax | Description | Example |
| --- | --- | --- | --- |
| `appendFile` | `appendFile path data` | Built-in `fs` command (path, data). | `appendFile "demo" 10` |
| `deleteFile` | `deleteFile path` | Built-in `fs` command (path). | `deleteFile "demo"` |
| `fileExists` | `fileExists outVar fp` | Built-in `fs` command (outVar, fp). | `fileExists res 10` |
| `openFileDialog` | `openFileDialog outPathVar` | Open native file picker and store chosen path. | `openFileDialog filePath` |
| `pathBase` | `pathBase outVar path` | Built-in `fs` command (outVar, path). | `pathBase res "demo"` |
| `pathDir` | `pathDir outVar path` | Built-in `fs` command (outVar, path). | `pathDir res "demo"` |
| `pathExt` | `pathExt outVar path` | Built-in `fs` command (outVar, path). | `pathExt res "demo"` |
| `pathJoin` | `pathJoin outVar a b` | Built-in `fs` command (outVar, a, b). | `pathJoin res 10 10` |
| `readFile` | `readFile outVar fp` | Built-in `fs` command (outVar, fp). | `readFile res 10` |
| `readJson` | `readJson outVar path` | Built-in `fs` command (outVar, path). | `readJson res "demo"` |
| `saveFileDialog` | `saveFileDialog in_code cur_path` | Built-in `fs` command (in_code, cur_path). | `saveFileDialog 10 10` |
| `writeFile` | `writeFile fp data` | Built-in `fs` command (fp, data). | `writeFile 10 10` |
| `writeJson` | `writeJson path obj` | Built-in `fs` command (path, obj). | `writeJson "demo" 10` |

## `str` (36)

| Command | Syntax | Description | Example |
| --- | --- | --- | --- |
| `appendStr` | `appendStr varName add_s` | Built-in `str` command (varName, add_s). | `appendStr 10 10` |
| `camelCase` | `camelCase varName text` | Built-in `str` command (varName, text). | `camelCase 10 "demo"` |
| `capitalize` | `capitalize varName text` | Built-in `str` command (varName, text). | `capitalize 10 "demo"` |
| `charAt` | `charAt outVar s idx` | Built-in `str` command (outVar, s, idx). | `charAt res 10 10` |
| `charCode` | `charCode outVar s` | Built-in `str` command (outVar, s). | `charCode res 10` |
| `contains` | `contains outVar s sub` | Built-in `str` command (outVar, s, sub). | `contains res 10 10` |
| `countSubstr` | `countSubstr varName text sub` | Built-in `str` command (varName, text, sub). | `countSubstr 10 "demo" 10` |
| `endsWith` | `endsWith varName text sfx` | Built-in `str` command (varName, text, sfx). | `endsWith 10 "demo" 10` |
| `formatNum` | `formatNum varName number decimals` | Built-in `str` command (varName, number, decimals). | `formatNum 10 10 10` |
| `hasMinLength` | `hasMinLength varName text n` | Built-in `str` command (varName, text, n). | `hasMinLength 10 "demo" 10` |
| `indexOf` | `indexOf outVar s sub` | Built-in `str` command (outVar, s, sub). | `indexOf res 10 10` |
| `isAlnum` | `isAlnum varName text` | Built-in `str` command (varName, text). | `isAlnum 10 "demo"` |
| `isAlpha` | `isAlpha varName text` | Built-in `str` command (varName, text). | `isAlpha 10 "demo"` |
| `isDigit` | `isDigit varName text` | Built-in `str` command (varName, text). | `isDigit 10 "demo"` |
| `isEmail` | `isEmail varName text` | Built-in `str` command (varName, text). | `isEmail 10 "demo"` |
| `isUrl` | `isUrl varName text` | Built-in `str` command (varName, text). | `isUrl 10 "demo"` |
| `joinStr` | `joinStr outVar l sep` | Built-in `str` command (outVar, l, sep). | `joinStr res 10 10` |
| `kebabCase` | `kebabCase varName text` | Built-in `str` command (varName, text). | `kebabCase 10 "demo"` |
| `lines` | `lines varName text` | Built-in `str` command (varName, text). | `lines 10 "demo"` |
| `padEnd` | `padEnd varName text n ch` | Built-in `str` command (varName, text, n, ch). | `padEnd 10 "demo" 10 10` |
| `padStart` | `padStart varName text n ch` | Built-in `str` command (varName, text, n, ch). | `padStart 10 "demo" 10 10` |
| `regexMatch` | `regexMatch varName text pattern` | Built-in `str` command (varName, text, pattern). | `regexMatch 10 "demo" 10` |
| `regexReplace` | `regexReplace varName text pattern replacement` | Built-in `str` command (varName, text, pattern, replacement). | `regexReplace 10 "demo" 10 10` |
| `repeatStr` | `repeatStr varName text n` | Built-in `str` command (varName, text, n). | `repeatStr 10 "demo" 10` |
| `replaceStr` | `replaceStr outVar s old_s new_s` | Built-in `str` command (outVar, s, old_s, new_s). | `replaceStr res 10 10 10` |
| `reverseStr` | `reverseStr varName text` | Built-in `str` command (varName, text). | `reverseStr 10 "demo"` |
| `slice` | `slice outVar s a b` | Built-in `str` command (outVar, s, a, b). | `slice res 10 10 10` |
| `snakeCase` | `snakeCase varName text` | Built-in `str` command (varName, text). | `snakeCase 10 "demo"` |
| `splitStr` | `splitStr out_l s sep` | Built-in `str` command (out_l, s, sep). | `splitStr 10 10 10` |
| `startsWith` | `startsWith outVar s pfx` | Built-in `str` command (outVar, s, pfx). | `startsWith res 10 10` |
| `stripHtml` | `stripHtml varName text` | Built-in `str` command (varName, text). | `stripHtml 10 "demo"` |
| `titleCase` | `titleCase varName text` | Built-in `str` command (varName, text). | `titleCase 10 "demo"` |
| `toLower` | `toLower outVar s` | Built-in `str` command (outVar, s). | `toLower res 10` |
| `toUpper` | `toUpper outVar s` | Built-in `str` command (outVar, s). | `toUpper res 10` |
| `trimStr` | `trimStr outVar str` | Trim leading and trailing whitespace. | `trimStr clean raw` |
| `words` | `words varName text` | Built-in `str` command (varName, text). | `words 10 "demo"` |

## `physics` (11)

| Command | Syntax | Description | Example |
| --- | --- | --- | --- |
| `applyDrag` | `applyDrag velVar factor` | Standard library `physics` item. | `use "physics" / applyDrag velVar factor` |
| `applyGravity` | `applyGravity velVar grav dt` | Standard library `physics` item. | `use "physics" / applyGravity velVar grav dt` |
| `bounceBounds` | `bounceBounds posVar velVar minVal maxVal bounce` | Standard library `physics` item. | `use "physics" / bounceBounds posVar velVar minVal maxVal bounce` |
| `checkBoxHit` | `checkBoxHit hitVar x1 y1 w1 h1 x2 y2 w2 h2` | Standard library `physics` item. | `use "physics" / checkBoxHit hitVar x1 y1 w1 h1 x2 y2 w2 h2` |
| `checkCircleHit` | `checkCircleHit hitVar x1 y1 r1 x2 y2 r2` | Standard library `physics` item. | `use "physics" / checkCircleHit hitVar x1 y1 r1 x2 y2 r2` |
| `hitVar` | `hitVar` | Standard library `physics` item. | `use "physics" / hitVar` |
| `keepInBounds` | `keepInBounds posVar minVal maxVal` | Standard library `physics` item. | `use "physics" / keepInBounds posVar minVal maxVal` |
| `outVar` | `outVar` | Standard library `physics` item. | `use "physics" / outVar` |
| `pointInBox` | `pointInBox outVar px py bx by bw bh` | Standard library `physics` item. | `use "physics" / pointInBox outVar px py bx by bw bh` |
| `pointInCircle` | `pointInCircle outVar px py cx cy r` | Standard library `physics` item. | `use "physics" / pointInCircle outVar px py cx cy r` |
| `posVar` | `posVar` | Standard library `physics` item. | `use "physics" / posVar` |

## `canvas` (30)

| Command | Syntax | Description | Example |
| --- | --- | --- | --- |
| `arc` | `arc canvasId x y r startAngle endAngle color` | Built-in `canvas` command (canvasId, x, y, r, startAngle, endAngle, color). | `arc game 10 10 10 10 10 "#f97316"` |
| `burst` | `burst canvasId cx cy count radius color` | Built-in `canvas` command (canvasId, cx, cy, count, radius, color). | `burst game 10 10 10 10 "#f97316"` |
| `canvas` | `canvas canvasId width height` | Create a 2D drawing canvas. | `canvas game 480 320` |
| `checkTileHit` | `checkTileHit outVar x y tileSize targetCol targetRow` | Built-in `canvas` command (outVar, x, y, tileSize, targetCol, targetRow). | `checkTileHit res 10 10 10 10 10` |
| `circle` | `circle canvasId x y r color` | Built-in `canvas` command (canvasId, x, y, r, color). | `circle game 10 10 10 "#f97316"` |
| `clearCanvas` | `clearCanvas canvasId` | Clear all drawings on canvasId. | `clearCanvas game` |
| `clearShadow2D` | `clearShadow2D canvasId` | Built-in `canvas` command (canvasId). | `clearShadow2D game` |
| `drawAnimSprite` | `drawAnimSprite canvasId x y size frame color1 color2 color3` | Built-in `canvas` command (canvasId, x, y, size, frame, color1, color2, color3). | `drawAnimSprite game 10 10 10 10 "#f97316" "#f97316" "#f97316"` |
| `drawGrid` | `drawGrid canvasId step color` | Built-in `canvas` command (canvasId, step, color). | `drawGrid game 10 "#f97316"` |
| `drawSprite` | `drawSprite canvasId x y size color1 color2` | Built-in `canvas` command (canvasId, x, y, size, color1, color2). | `drawSprite game 10 10 10 "#f97316" "#f97316"` |
| `drawTileMap` | `drawTileMap canvasId cols rows tileSize color1 color2` | Built-in `canvas` command (canvasId, cols, rows, tileSize, color1, color2). | `drawTileMap game 10 10 10 "#f97316" "#f97316"` |
| `ellipse` | `ellipse canvasId x y radiusX radiusY color` | Built-in `canvas` command (canvasId, x, y, radiusX, radiusY, color). | `ellipse game 10 10 10 10 "#f97316"` |
| `useCanvas` | `useCanvas canvasId` | Set active default canvas target. | `useCanvas drums` |
| `imageCanvas` | `imageCanvas canvasId src_e x y iw ih` | Built-in `canvas` command (canvasId, src_e, x, y, iw, ih). | `imageCanvas game 10 10 10 10 10` |
| `line` | `line id x1 y1 x2 y2 color` | Built-in `canvas` command (id, x1, y1, x2, y2, color). | `line 10 10 10 10 10 "#f97316"` |
| `poly` | `poly id x1 y1 x2 y2 x3 y3 color` | Built-in `canvas` command (id, x1, y1, x2, y2, x3, y3, color). | `poly 10 10 10 10 10 10 10 "#f97316"` |
| `rect` | `rect canvasId x y width height color` | Built-in `canvas` command (canvasId, x, y, width, height, color). | `rect game 10 10 10 10 "#f97316"` |
| `restoreCanvas` | `restoreCanvas canvasId` | Built-in `canvas` command (canvasId). | `restoreCanvas game` |
| `rotateCanvas` | `rotateCanvas canvasId r` | Built-in `canvas` command (canvasId, r). | `rotateCanvas game 10` |
| `roundRect` | `roundRect canvasId x y w h r color` | Built-in `canvas` command (canvasId, x, y, w, h, r, color). | `roundRect drums 10 10 64 52 8 "#ea580c"` |
| `saveCanvas` | `saveCanvas canvasId` | Built-in `canvas` command (canvasId). | `saveCanvas game` |
| `scaleCanvas` | `scaleCanvas canvasId sx sy` | Built-in `canvas` command (canvasId, sx, sy). | `scaleCanvas game 10 10` |
| `setAlpha` | `setAlpha canvasId a` | Built-in `canvas` command (canvasId, a). | `setAlpha game 10` |
| `setLineWidth` | `setLineWidth canvasId w` | Built-in `canvas` command (canvasId, w). | `setLineWidth game 10` |
| `setShadow2D` | `setShadow2D canvasId blur color` | Built-in `canvas` command (canvasId, blur, color). | `setShadow2D game 10 "#f97316"` |
| `star` | `star canvasId cx cy points innerRadius outerRadius color` | Built-in `canvas` command (canvasId, cx, cy, points, innerRadius, outerRadius, color). | `star game 10 10 10 10 10 "#f97316"` |
| `strokeRect` | `strokeRect canvasId x y width height color lineWidth` | Built-in `canvas` command (canvasId, x, y, width, height, color, lineWidth). | `strokeRect game 10 10 10 10 "#f97316" 10` |
| `textCanvas` | `textCanvas canvasId txt x y size color` | Built-in `canvas` command (canvasId, txt, x, y, size, color). | `textCanvas drums "KICK" 28 66 14 "#fb923c"` |
| `translateCanvas` | `translateCanvas canvasId x y` | Built-in `canvas` command (canvasId, x, y). | `translateCanvas game 10 10` |
| `triangle` | `triangle canvasId x1 y1 x2 y2 x3 y3 color` | Built-in `canvas` command (canvasId, x1, y1, x2, y2, x3, y3, color). | `triangle game 10 10 10 10 10 10 "#f97316"` |

## `audio` (27)

| Command | Syntax | Description | Example |
| --- | --- | --- | --- |
| `beep` | `beep freqHz durationSec` | Play a clean sine wave beep. | `beep 440 0.25` |
| `buzz` | `buzz freqHz durationSec` | Play a retro square/sawtooth buzzer tone. | `buzz 140 0.3` |
| `chord` | `chord freqs d` | Built-in `audio` command (freqs, d). | `chord 10 10` |
| `clap` | `clap` | Built-in `audio` command (percussive noise clap). | `clap` |
| `tom` | `tom` | Built-in `audio` command (low tom drum hit). | `tom` |
| `rim` | `rim` | Built-in `audio` command (crisp rimshot hit). | `rim` |
| `audioTime` | `audioTime outVar` | Read current hardware audio clock time in seconds. | `audioTime nowSec` |
| `hihat` | `hihat` | Built-in `audio` command (no arguments). | `hihat` |
| `kick` | `kick` | Built-in `audio` command (no arguments). | `kick` |
| `muteAudio` | `muteAudio` | Built-in `audio` command (no arguments). | `muteAudio` |
| `noise` | `noise d` | Built-in `audio` command (d). | `noise 0.09` |
| `piano` | `piano freqHz durationSec` | Play a warm multi-harmonic piano note. | `piano 523.25 0.6` |
| `playFreq` | `playFreq f d` | Built-in `audio` command (f, d). | `playFreq 10 10` |
| `playMelody` | `playMelody notes tempo` | Built-in `audio` command (notes, tempo). | `playMelody 10 10` |
| `setVolume` | `setVolume varName` | Built-in `audio` command (varName). | `setVolume 10` |
| `sfxCoin` | `sfxCoin` | Built-in `audio` command (no arguments). | `sfxCoin` |
| `sfxExplosion` | `sfxExplosion` | Built-in `audio` command (no arguments). | `sfxExplosion` |
| `sfxHit` | `sfxHit` | Built-in `audio` command (no arguments). | `sfxHit` |
| `sfxJump` | `sfxJump` | Built-in `audio` command (no arguments). | `sfxJump` |
| `sfxLaser` | `sfxLaser` | Built-in `audio` command (no arguments). | `sfxLaser` |
| `sfxPowerup` | `sfxPowerup` | Built-in `audio` command (no arguments). | `sfxPowerup` |
| `sfxWin` | `sfxWin` | Built-in `audio` command (no arguments). | `sfxWin` |
| `snare` | `snare` | Built-in `audio` command (no arguments). | `snare` |
| `stopAudio` | `stopAudio` | Immediately stop all active audio oscillators. | `stopAudio` |
| `sweep` | `sweep f1 f2 d` | Built-in `audio` command (f1, f2, d). | `sweep 10 10 10` |
| `tone` | `tone f d w` | Built-in `audio` command (f, d, w). | `tone 110 0.14 "sine"` |
| `unmuteAudio` | `unmuteAudio` | Built-in `audio` command (no arguments). | `unmuteAudio` |

## `colors` (16)

| Command | Syntax | Description | Example |
| --- | --- | --- | --- |
| `colorAmber` | `colorAmber` | Standard library `colors` item. | `use "colors" / colorAmber` |
| `colorBlack` | `colorBlack` | Standard library `colors` item. | `use "colors" / colorBlack` |
| `colorCrimson` | `colorCrimson` | Standard library `colors` item. | `use "colors" / colorCrimson` |
| `colorCyan` | `colorCyan` | Standard library `colors` item. | `use "colors" / colorCyan` |
| `colorEmerald` | `colorEmerald` | Standard library `colors` item. | `use "colors" / colorEmerald` |
| `colorGold` | `colorGold` | Standard library `colors` item. | `use "colors" / colorGold` |
| `colorIndigo` | `colorIndigo` | Standard library `colors` item. | `use "colors" / colorIndigo` |
| `colorLime` | `colorLime` | Standard library `colors` item. | `use "colors" / colorLime` |
| `colorOrange` | `colorOrange` | Standard library `colors` item. | `use "colors" / colorOrange` |
| `colorPink` | `colorPink` | Standard library `colors` item. | `use "colors" / colorPink` |
| `colorRose` | `colorRose` | Standard library `colors` item. | `use "colors" / colorRose` |
| `colorSky` | `colorSky` | Standard library `colors` item. | `use "colors" / colorSky` |
| `colorSlate` | `colorSlate` | Standard library `colors` item. | `use "colors" / colorSlate` |
| `colorTeal` | `colorTeal` | Standard library `colors` item. | `use "colors" / colorTeal` |
| `colorViolet` | `colorViolet` | Standard library `colors` item. | `use "colors" / colorViolet` |
| `colorWhite` | `colorWhite` | Standard library `colors` item. | `use "colors" / colorWhite` |

## `anim` (19)

| Command | Syntax | Description | Example |
| --- | --- | --- | --- |
| `damp` | `damp varName a b lam dt` | Built-in `anim` command (varName, a, b, lam, dt). | `damp 10 10 10 10 10` |
| `easeInCubic` | `easeInCubic varName t` | Built-in `anim` command (varName, t). | `easeInCubic 10 10` |
| `easeInElastic` | `easeInElastic varName t` | Built-in `anim` command (varName, t). | `easeInElastic 10 10` |
| `easeInOutCubic` | `easeInOutCubic varName t` | Built-in `anim` command (varName, t). | `easeInOutCubic 10 10` |
| `easeInOutQuad` | `easeInOutQuad varName t` | Built-in `anim` command (varName, t). | `easeInOutQuad 10 10` |
| `easeInQuad` | `easeInQuad varName t` | Built-in `anim` command (varName, t). | `easeInQuad 10 10` |
| `easeOutBounce` | `easeOutBounce varName t` | Built-in `anim` command (varName, t). | `easeOutBounce 10 10` |
| `easeOutCubic` | `easeOutCubic varName t` | Built-in `anim` command (varName, t). | `easeOutCubic 10 10` |
| `easeOutElastic` | `easeOutElastic varName t` | Built-in `anim` command (varName, t). | `easeOutElastic 10 10` |
| `easeOutQuad` | `easeOutQuad varName t` | Built-in `anim` command (varName, t). | `easeOutQuad 10 10` |
| `moveTowards` | `moveTowards varName cur tgt_e step` | Built-in `anim` command (varName, cur, tgt_e, step). | `moveTowards 10 10 10 10` |
| `pingPong` | `pingPong varName t length` | Built-in `anim` command (varName, t, length). | `pingPong 10 10 10` |
| `pulse` | `pulse varName min max speed` | Oscillate varName smoothly between min and max. | `pulse glow 0.5 1.5 2` |
| `shake` | `shake varName amount` | Apply random screen-shake offset to varName. | `shake camShake 8` |
| `smootherstep` | `smootherstep varName e0 e1 x` | Built-in `anim` command (varName, e0, e1, x). | `smootherstep 10 10 10 10` |
| `smoothstep` | `smoothstep varName e0 e1 x` | Built-in `anim` command (varName, e0, e1, x). | `smoothstep 10 10 10 10` |
| `spring` | `spring varName velVar target stiffness damping` | Advance spring physics simulation on varName. | `spring x vx 200 0.15 0.8` |
| `tween` | `tween varName target speed` | Smoothly move varName toward target. | `tween camX targetX 0.1` |
| `wave` | `wave varName t amp freqHz` | Built-in `anim` command (varName, t, amp, freqHz). | `wave 10 10 10 10` |

## `input` (19)

| Command | Syntax | Description | Example |
| --- | --- | --- | --- |
| `every` | `every seconds ... end` | Run a repeating timer loop every N seconds. | `every 0.016 /     add t 0.016 / end` |
| `getMousePos` | `getMousePos xVar yVar` | Built-in `input` command (xVar, yVar). | `getMousePos res res` |
| `getWindowSize` | `getWindowSize widthVar heightVar` | Built-in `input` command (widthVar, heightVar). | `getWindowSize res res` |
| `isKeyDown` | `isKeyDown bv ke` | Built-in `input` command (bv, ke). | `isKeyDown 10 10` |
| `isMouseDown` | `isMouseDown outVar` | Built-in `input` command (outVar). | `isMouseDown res` |
| `onCanvasClick` | `onCanvasClick canvasId xVar yVar` | Built-in `input` command (canvasId, xVar, yVar). | `onCanvasClick game res res` |
| `onCanvasMove` | `onCanvasMove canvasId outX outY ... end` | Track pointer movement inside canvasId. | `onCanvasMove game cx cy / end` |
| `onClick` | `onClick ... end` | Run a block on global pointer click. | `onClick /     add clicks 1 / end` |
| `onDoubleClick` | `onDoubleClick
    ...
end` | Built-in `input` command (no arguments). | `onDoubleClick /     beep 440 0.1 / end` |
| `onKeyDown` | `onKeyDown k` | Built-in `input` command (k). | `onKeyDown 10` |
| `onKeyUp` | `onKeyUp k` | Built-in `input` command (k). | `onKeyUp 10` |
| `onMouseDown` | `onMouseDown
    ...
end` | Built-in `input` command (no arguments). | `onMouseDown /     beep 440 0.1 / end` |
| `onMouseUp` | `onMouseUp
    ...
end` | Built-in `input` command (no arguments). | `onMouseUp /     beep 440 0.1 / end` |
| `onMove` | `onMove outX outY ... end` | Run a block on global pointer move with coordinates. | `onMove mx my / end` |
| `onResize` | `onResize
    ...
end` | Built-in `input` command (no arguments). | `onResize /     beep 440 0.1 / end` |
| `onRightClick` | `onRightClick
    ...
end` | Built-in `input` command (no arguments). | `onRightClick /     beep 440 0.1 / end` |
| `onWheel` | `onWheel deltaYVar
    ...
end` | Built-in `input` command (deltaYVar). | `onWheel res /     beep 440 0.1 / end` |
| `vibrate` | `vibrate milliseconds` | Built-in `input` command (milliseconds). | `vibrate 10` |
| `wait` | `wait` | Built-in `input` command (no arguments). | `wait` |

## `sys` (10)

| Command | Syntax | Description | Example |
| --- | --- | --- | --- |
| `execCmd` | `execCmd outVar cmd_s` | Built-in `sys` command (outVar, cmd_s). | `execCmd res 10` |
| `exitApp` | `exitApp` | Terminate the running application immediately. | `exitApp` |
| `getArgs` | `getArgs outList` | Read command-line arguments into outList. | `getArgs argv` |
| `getLanguage` | `getLanguage outVar` | Built-in `sys` command (outVar). | `getLanguage res` |
| `getPlatform` | `getPlatform outVar` | Built-in `sys` command (outVar). | `getPlatform res` |
| `getUserAgent` | `getUserAgent outVar` | Built-in `sys` command (outVar). | `getUserAgent res` |
| `isOnline` | `isOnline outVar` | Built-in `sys` command (outVar). | `isOnline res` |
| `printLine` | `printLine` | Built-in `sys` command (no arguments). | `printLine` |
| `screenHeight` | `screenHeight outVar` | Built-in `sys` command (outVar). | `screenHeight res` |
| `screenWidth` | `screenWidth outVar` | Built-in `sys` command (outVar). | `screenWidth res` |

## CLI Maintenance & Auto-Update

| Command | Shorthand | Description | Example |
| --- | --- | --- | --- |
| `zunder update` | `-u` | Pull latest changes from GitHub and rebuild Zunder CLI & VS Code extension. | `zunder -u` |
| `zunder autoUpdate [enable\|disable\|status\|run]` | `-aU` | Schedule daily **6:00 AM** GitHub auto-updates via `launchd` (macOS), Task Scheduler (Windows), or `cron` (Linux). Scans the full computer to locate your `Zunder` clone automatically and skips updating if local uncommitted edits exist. | `zunder autoUpdate enable` |
