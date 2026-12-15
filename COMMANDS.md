# Zunder Complete Command Syntax Reference

| Command | Library | Syntax | Description |
|---|---|---|---|
| `abs` | `use "math"` | `abs outVar value` | Store the absolute value in outVar. |
| `add` | Core | `add varName amount` | Add amount to varName. |
| `ambientLight` | `use "threeD"` | `ambientLight color intensity` | Set global ambient lighting in the 3D scene. |
| `apiReply` | `use "net"` | `apiReply responseText` | Send response data from an onRoute handler. |
| `appendStr` | `use "str"` | `appendStr varName suffix` | Append suffix onto string variable varName. |
| `atan2` | `use "math"` | `atan2 outVar y x` | Store angle in radians from (x, y) in outVar. |
| `badge` | `use "ui"` | `badge text color` | Render a colored status badge pill. |
| `beep` | `use "audio"` | `beep freqHz durationSec` | Play a clean sine wave beep. |
| `bg` | `use "ui"` | `bg cssColor` | Set the page or container background color. |
| `box` | `use "ui"` | `box ... end` | Group UI elements in a vertical container block. |
| `break` | Core | `break` | Exit the innermost loop immediately. |
| `burst` | `use "particles"` | `burst canvasName cx cy count radius col` | Standard library `particles` function. |
| `button` | `use "ui"` | `button label ... end` | Render a clickable button with an action block. |
| `buzz` | `use "audio"` | `buzz freqHz durationSec` | Play a retro square/sawtooth buzzer tone. |
| `cToF` | `use "convert"` | `cToF outVar cVal` | Standard library `convert` function. |
| `call` | Core | `call functionName arg1 arg2` | Call a function by name. |
| `callOut` | Core | `callOut outVar functionName arg1 arg2` | Call a function and store its return value in outVar. |
| `callRoute` | `use "net"` | `callRoute outVar path` | Call a registered route handler and store its reply. |
| `canvas` | `use "canvas"` | `canvas canvasId width height` | Create a 2D drawing canvas. |
| `card` | `use "ui"` | `card ... end` | Render a styled elevated card container block. |
| `catch` | Core | `catch` | Handle errors thrown in a try block. |
| `ceil` | Core | `ceil varName` | Round varName up to the nearest integer. |
| `charAt` | `use "str"` | `charAt outVar str index` | Get the single character at index. |
| `charCode` | `use "str"` | `charCode outVar str` | Get numeric character code of first character. |
| `checkBoxHit` | `use "physics"` | `checkBoxHit hitVar x1 y1 w1 h1 x2 y2 w2 h2` | Standard library `physics` function. |
| `checkCircleHit` | `use "physics"` | `checkCircleHit hitVar x1 y1 r1 x2 y2 r2` | Standard library `physics` function. |
| `checkHit3D` | `use "threeD"` | `checkHit3D outVar idA idB maxDist` | Set outVar to true if idA and idB are within maxDist. |
| `checkTileHit` | `use "sprites"` | `checkTileHit hitVar x y tileSize targetCol targetRow` | Standard library `sprites` function. |
| `checkbox` | `use "ui"` | `checkbox varName label` | Render a boolean toggle checkbox. |
| `chord` | `use "audio"` | `chord "f1,f2,f3" durationSec` | Play multiple simultaneous harmonic notes. |
| `circle` | `use "canvas"` | `circle canvasId x y radius color` | Draw a filled circle on canvasId. |
| `clamp` | `use "math"` | `clamp outVar value min max` | Clamp value between min and max into outVar. |
| `clampNum` | `use "mathPlus"` | `clampNum outVar val minVal maxVal` | Standard library `mathPlus` function. |
| `clear` | `use "ui"` | `clear` | Clear dynamic UI elements. |
| `clearCanvas` | `use "canvas"` | `clearCanvas canvasId` | Clear all drawings on canvasId. |
| `clearList` | Core | `clearList listName` | Remove all elements from listName. |
| `color` | `use "ui"` | `color cssColor` | Set the active foreground text color. |
| `compileZunder` | `use "net"` | `compileZunder codeVar htmlOutVar showErrors` | Compile Zunder source code dynamically into HTML. |
| `contains` | `use "str"` | `contains outVar str search` | Set outVar to true if str contains search. |
| `continue` | Core | `continue` | Skip to the next iteration of the current loop. |
| `copy` | `use "net"` | `copy text` | Copy text to the system clipboard. |
| `cos` | `use "math"` | `cos outVar radians` | Store cosine of radians in outVar. |
| `cube` | `use "threeD"` | `cube objId x y z size color` | Add a 3D cube to the scene. |
| `cursor` | `use "ui"` | `cursor cssCursor` | Set the mouse cursor style (pointer, crosshair, etc.). |
| `dict` | Core | `dict dictName` | Initialize an empty key-value dictionary. |
| `dirLight` | `use "threeD"` | `dirLight lightId x y z color intensity` | Add a directional sun light to the 3D scene. |
| `div` | Core | `div varName divisor` | Divide varName by divisor. |
| `divider` | `use "ui"` | `divider` | Render a horizontal divider line. |
| `drawAnimSprite` | `use "sprites"` | `drawAnimSprite cn x y size frameIdx colorA colorB colorC` | Standard library `sprites` function. |
| `drawSprite` | `use "sprites"` | `drawSprite cn x y size bodyColor trimColor` | Standard library `sprites` function. |
| `drawTileMap` | `use "sprites"` | `drawTileMap cn cols rows tileSize colorA colorB` | Standard library `sprites` function. |
| `each` | Core | `each item in listName ... end` | Iterate over every element in a list. |
| `easeInQuad` | `use "easing"` | `easeInQuad outVar t` | Standard library `easing` function. |
| `easeOutQuad` | `use "easing"` | `easeOutQuad outVar t` | Standard library `easing` function. |
| `editor` | `use "ui"` | `editor varName rows placeholder` | Render a multi-line code or text editor. |
| `elif` | Core | `elif condition` | Else-if branch inside an if block. |
| `else` | Core | `else` | Fallback branch inside an if block. |
| `end` | Core | `end` | Close a block (if, repeat, while, each, fn, card, row, box, button, page, try). |
| `every` | `use "input"` | `every seconds ... end` | Run a repeating timer loop every N seconds. |
| `execCmd` | `use "sys"` | `execCmd outVar command` | Run a shell command and capture stdout. |
| `exitApp` | `use "sys"` | `exitApp` | Terminate the running application immediately. |
| `fToC` | `use "convert"` | `fToC outVar fVal` | Standard library `convert` function. |
| `fetchJson` | `use "net"` | `fetchJson outVar url` | Fetch and parse JSON from an HTTP URL. |
| `fileExists` | `use "fs"` | `fileExists outVar filePath` | Set outVar to true if filePath exists. |
| `floor` | `use "threeD"` | `floor objId width depth color` | Add a 3D ground plane to the scene. |
| `fn` | Core | `fn functionName arg1 arg2 ... end` | Define a reusable function with optional parameters. |
| `frame` | `use "ui"` | `frame frameId htmlVar` | Render an isolated live HTML preview frame. |
| `fullScene` | `use "threeD"` | `fullScene` | Initialize a full-window 3D WebGL scene. |
| `get` | Core | `get outVar listName index` | Read element at index from listName into outVar. |
| `getArgs` | `use "sys"` | `getArgs outList` | Read command-line arguments into outList. |
| `getKey` | Core | `getKey outVar dictName key` | Read value for key from dictName into outVar. |
| `getPos3D` | `use "threeD"` | `getPos3D outX outY outZ objId` | Read objId's 3D coordinates into outX, outY, outZ. |
| `goTo` | `use "ui"` | `goTo pageId` | Navigate programmatically to pageId. |
| `hasItem` | Core | `hasItem outVar listName value` | Set outVar to true if listName contains value. |
| `hasKey` | Core | `hasKey outVar dictName key` | Set outVar to true if dictName has key. |
| `hasMinLength` | `use "validate"` | `hasMinLength outVar textVal minLen` | Standard library `validate` function. |
| `heading` | `use "ui"` | `heading text` | Render a large page heading. |
| `hud` | `use "ui"` | `hud ... end` | Render a floating heads-up display overlay. |
| `icon` | Core | `icon "path.png"` | Set the native desktop application icon. |
| `if` | Core | `if condition ... elif cond ... else ... end` | Conditional branch block. |
| `image` | `use "ui"` | `image srcOrUrl` | Display an image from a local path or URL. |
| `imageCanvas` | `use "canvas"` | `imageCanvas canvasId src x y width height` | Draw an image onto canvasId. |
| `indexOf` | `use "str"` | `indexOf outVar str search` | Find first index of search in str (-1 if missing). |
| `input` | `use "ui"` | `input varName placeholder` | Render a two-way bound text input field. |
| `isKeyDown` | `use "input"` | `isKeyDown outVar keyName` | Set outVar to true while keyName is held down. |
| `joinStr` | `use "str"` | `joinStr outVar listName separator` | Join list elements into a string with separator. |
| `keepInBounds` | `use "physics"` | `keepInBounds posVar minVal maxVal` | Standard library `physics` function. |
| `len` | Core | `len outVar listOrString` | Store the length of a list or string in outVar. |
| `lerp` | `use "math"` | `lerp outVar a b t` | Linearly interpolate between a and b by t (0..1). |
| `lerpNum` | `use "mathPlus"` | `lerpNum outVar a b t` | Standard library `mathPlus` function. |
| `let` | Core | `let varName = value  |  let varName to value` | Create or update a variable. |
| `line` | `use "canvas"` | `line canvasId x1 y1 x2 y2 color` | Draw a line segment on canvasId. |
| `link` | `use "ui"` | `link label url` | Render an external clickable hyperlink. |
| `list` | Core | `list listName` | Initialize an empty list. |
| `load` | `use "net"` | `load outVar key` | Load a saved value from local app storage into outVar. |
| `lookAt` | `use "threeD"` | `lookAt x y z` | Aim the 3D camera at (x, y, z). |
| `max` | `use "math"` | `max outVar a b` | Store the larger of a and b in outVar. |
| `min` | `use "math"` | `min outVar a b` | Store the smaller of a and b in outVar. |
| `mod` | Core | `mod varName divisor` | Set varName to varName modulo divisor. |
| `moveObj` | `use "threeD"` | `moveObj objId dx dy dz` | Translate objId by (dx, dy, dz). |
| `mul` | Core | `mul varName factor` | Multiply varName by factor. |
| `navLink` | `use "ui"` | `navLink label pageId` | Render a navigation link to switch pages. |
| `notify` | `use "net"` | `notify title message` | Show a desktop notification banner. |
| `onCanvasClick` | `use "input"` | `onCanvasClick canvasId outX outY ... end` | Handle click coordinates inside canvasId. |
| `onCanvasMove` | `use "input"` | `onCanvasMove canvasId outX outY ... end` | Track pointer movement inside canvasId. |
| `onClick` | `use "input"` | `onClick ... end` | Run a block on global pointer click. |
| `onKeyDown` | `use "input"` | `onKeyDown keyName ... end` | Run a block when keyName is pressed. |
| `onKeyUp` | `use "input"` | `onKeyUp keyName ... end` | Run a block when keyName is released. |
| `onMove` | `use "input"` | `onMove outX outY ... end` | Run a block on global pointer move with coordinates. |
| `onRoute` | `use "net"` | `onRoute path ... end` | Register a local HTTP route handler. |
| `openFileDialog` | `use "fs"` | `openFileDialog outPathVar` | Open native file picker and store chosen path. |
| `openUrl` | `use "net"` | `openUrl url` | Open a URL in the default browser. |
| `orbitCamera3D` | `use "camera3D"` | `orbitCamera3D angleRad radius height` | Standard library `camera3D` function. |
| `page` | `use "ui"` | `page pageId ... end` | Define a navigable multi-page view. |
| `parseJson` | `use "net"` | `parseJson outVar jsonString` | Parse a JSON string into a Zunder dict/list. |
| `paste` | `use "net"` | `paste outVar` | Read text from the system clipboard into outVar. |
| `piano` | `use "audio"` | `piano freqHz durationSec` | Play a warm multi-harmonic piano note. |
| `pointLight` | `use "threeD"` | `pointLight lightId x y z intensity color` | Add a point light source to the 3D scene. |
| `poly` | `use "canvas"` | `poly canvasId x1 y1 x2 y2 x3 y3 color` | Draw a filled triangle/polygon on canvasId. |
| `pow` | Core | `pow varName exponent` | Raise varName to exponent. |
| `printLine` | `use "sys"` | `printLine value` | Print a line to standard output. |
| `progress` | `use "ui"` | `progress value max` | Render a horizontal progress bar. |
| `pulse` | `use "anim"` | `pulse varName min max speed` | Oscillate varName smoothly between min and max. |
| `push` | Core | `push listName value` | Append value to the end of listName. |
| `random` | `use "math"` | `random outVar min max` | Generate a random number between min and max. |
| `readFile` | `use "fs"` | `readFile outVar filePath` | Read file contents into outVar. |
| `rect` | `use "canvas"` | `rect canvasId x y width height color` | Draw a filled rectangle on canvasId. |
| `remove` | Core | `remove listName index` | Remove element at index from listName. |
| `removeObj` | `use "threeD"` | `removeObj objId` | Remove objId from the 3D scene. |
| `repeat` | Core | `repeat count ... end` | Repeat a block a fixed number of times. |
| `replaceStr` | `use "str"` | `replaceStr outVar str oldSub newSub` | Replace occurrences of oldSub with newSub. |
| `return` | Core | `return value` | Return a value from the current function. |
| `reverseList` | Core | `reverseList listName` | Reverse the order of elements in listName. |
| `rotateObj` | `use "threeD"` | `rotateObj objId rx ry rz` | Rotate objId by (rx, ry, rz) radians. |
| `round` | Core | `round varName` | Round varName to the nearest integer. |
| `row` | `use "ui"` | `row ... end` | Arrange child UI elements horizontally in a row. |
| `save` | `use "net"` | `save key value` | Persist a key-value entry in local app storage. |
| `saveFileDialog` | `use "fs"` | `saveFileDialog outPathVar defaultName` | Open native save dialog and store chosen path. |
| `scaleObj` | `use "threeD"` | `scaleObj objId sx sy sz` | Scale objId along X, Y, Z. |
| `scene` | `use "threeD"` | `scene width height` | Initialize an embedded 3D WebGL scene. |
| `select` | `use "ui"` | `select varName optionsList` | Render a dropdown selector bound to varName. |
| `setCamera` | `use "threeD"` | `setCamera x y z` | Set the 3D camera position. |
| `setColor3D` | `use "threeD"` | `setColor3D objId color` | Update the material color of objId. |
| `setFog` | `use "threeD"` | `setFog color near far` | Add distance fog to the 3D scene. |
| `setGlow` | `use "threeD"` | `setGlow objId color intensity` | Add emissive glow to objId. |
| `setKey` | Core | `setKey dictName key value` | Set key to value in dictName. |
| `setPos` | `use "threeD"` | `setPos objId x y z` | Set the absolute 3D position of objId. |
| `setShadow` | `use "threeD"` | `setShadow objId enabled` | Enable or disable shadow casting on objId. |
| `setSky` | `use "threeD"` | `setSky topColor bottomColor` | Set a vertical gradient sky dome. |
| `setTexture3D` | `use "threeD"` | `setTexture3D objId style color1 color2` | Apply procedural texture ("checker", "grid", "stripes") to objId. |
| `sfxCoin` | `use "sfx"` | `sfxCoin` | Standard library `sfx` function. |
| `sfxHit` | `use "sfx"` | `sfxHit` | Standard library `sfx` function. |
| `sfxJump` | `use "sfx"` | `sfxJump` | Standard library `sfx` function. |
| `sfxPowerup` | `use "sfx"` | `sfxPowerup` | Standard library `sfx` function. |
| `sfxWin` | `use "sfx"` | `sfxWin` | Standard library `sfx` function. |
| `shake` | `use "anim"` | `shake varName amount` | Apply random screen-shake offset to varName. |
| `sin` | `use "math"` | `sin outVar radians` | Store sine of radians in outVar. |
| `slice` | `use "str"` | `slice outVar str start end` | Extract substring from start to end. |
| `slider` | `use "ui"` | `slider varName min max` | Render an interactive numeric range slider. |
| `sortList` | Core | `sortList listName` | Sort listName in ascending order. |
| `spacer` | `use "ui"` | `spacer heightPx` | Insert vertical spacing in pixels. |
| `sphere` | `use "threeD"` | `sphere objId x y z radius color` | Add a 3D sphere to the scene. |
| `splitStr` | `use "str"` | `splitStr outList str delimiter` | Split str by delimiter into outList. |
| `spring` | `use "anim"` | `spring varName velVar target stiffness damping` | Advance spring physics simulation on varName. |
| `sqrt` | `use "math"` | `sqrt outVar value` | Store the square root of value in outVar. |
| `startsWith` | `use "str"` | `startsWith outVar str prefix` | Set outVar to true if str starts with prefix. |
| `stopAudio` | `use "audio"` | `stopAudio` | Immediately stop all active audio oscillators. |
| `strokeRect` | `use "canvas"` | `strokeRect canvasId x y width height color lineWidth` | Draw an outlined rectangle on canvasId. |
| `sub` | Core | `sub varName amount` | Subtract amount from varName. |
| `subheading` | `use "ui"` | `subheading text` | Render a section subheading. |
| `tan` | `use "math"` | `tan outVar radians` | Store tangent of radians in outVar. |
| `text` | `use "ui"` | `text content` | Render body text. |
| `textCanvas` | `use "canvas"` | `textCanvas canvasId text x y fontSize color` | Draw text at (x, y) on canvasId. |
| `theme` | `use "ui"` | `theme mode` | Switch UI theme ("dark" or "light"). |
| `time` | `use "net"` | `time outVar` | Get current Unix timestamp in milliseconds. |
| `title` | Core | `title "App Title"` | Set the application window and page title. |
| `toJson` | `use "net"` | `toJson outVar value` | Serialize a Zunder value to a JSON string. |
| `toLower` | `use "str"` | `toLower outVar str` | Convert str to lowercase. |
| `toNum` | Core | `toNum outVar value` | Convert a string or value to a number. |
| `toStr` | Core | `toStr outVar value` | Convert a number or value to a string. |
| `toUpper` | `use "str"` | `toUpper outVar str` | Convert str to uppercase. |
| `tone` | `use "audio"` | `tone freqHz durationSec waveType` | Play a custom waveform ("sine", "square", "sawtooth", "triangle"). |
| `trimStr` | `use "str"` | `trimStr outVar str` | Trim leading and trailing whitespace. |
| `try` | Core | `try ... catch ... end` | Execute code and catch runtime errors. |
| `tween` | `use "anim"` | `tween varName target speed` | Smoothly move varName toward target. |
| `typeOf` | Core | `typeOf outVar value` | Store the runtime type name of value in outVar. |
| `use` | Core | `use "library"` | Import a built-in module or standard library. |
| `wait` | `use "input"` | `wait seconds ... end` | Run a block once after delaying N seconds. |
| `watch` | Core | `watch varName` | Render reactive text that updates automatically when varName changes. |
| `while` | Core | `while condition ... end` | Loop while condition evaluates to true. |
| `windowTitle` | `use "ui"` | `windowTitle text` | Dynamically update the window and tab title. |
| `writeFile` | `use "fs"` | `writeFile filePath content` | Write content to filePath. |
