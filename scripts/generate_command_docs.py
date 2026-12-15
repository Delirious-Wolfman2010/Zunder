import json, re
sig_map = {'title': 'title', 'windowTitle': 'windowTitle wt', 'progress': 'progress val mx', 'divider': 'divider', 'badge': 'badge txt col', 'theme': 'theme mode', 'icon': 'icon', 'let': 'let expr', 'watch': 'watch e', 'sub': 'sub', 'mod': 'mod', 'pow': 'pow', 'ceil': 'ceil', 'break': 'break', 'continue': 'continue', 'try': 'try', 'sortList': 'sortList', 'reverseList': 'reverseList', 'hasItem': 'hasItem val', 'toNum': 'toNum val', 'toStr': 'toStr val', 'typeOf': 'typeOf val', 'abs': 'abs val', 'sqrt': 'sqrt val', 'sin': 'sin val', 'cos': 'cos val', 'tan': 'tan val', 'atan2': 'atan2 y x', 'round': 'round', 'list': 'list', 'push': 'push', 'get': 'get', 'remove': 'remove', 'len': 'len', 'clearList': 'clearList', 'if': 'if cond elif_cond', 'repeat': 'repeat cnt', 'while': 'while cond', 'each': 'each', 'fn': 'fn', 'dict': 'dict', 'setKey': 'setKey k v', 'getKey': 'getKey k', 'hasKey': 'hasKey k', 'callOut': 'callOut', 'call': 'call', 'return': 'return expr', 'subheading': 'subheading', 'box': 'box', 'row': 'row', 'page': 'page', 'navLink': 'navLink lbl pid', 'goTo': 'goTo', 'button': 'button lbl', 'input': 'input ph', 'editor': 'editor rows ph', 'frame': 'frame', 'slider': 'slider mn mx', 'select': 'select opt_expr', 'checkbox': 'checkbox lbl', 'image': 'image src_e', 'link': 'link lbl href', 'clear': 'clear', 'color': 'color col', 'bg': 'bg col', 'cursor': 'cursor cur', 'canvas': 'canvas cw ch', 'clearCanvas': 'clearCanvas', 'textCanvas': 'textCanvas txt x y sz col', 'strokeRect': 'strokeRect x y rw rh col lw', 'rect': 'rect x y rw rh col', 'circle': 'circle x y r col', 'line': 'line x1 y1 x2 y2 col', 'poly': 'poly x1 y1 x2 y2 x3 y3 col', 'scene': 'scene', 'removeObj': 'removeObj name', 'fullScene': 'fullScene', 'floor': 'floor oid fw fd col', 'cube': 'cube oid x y z sz col', 'sphere': 'sphere oid x y z rad col', 'pointLight': 'pointLight oid x y z inten col', 'setPos': 'setPos oid x y z', 'moveObj': 'moveObj name dx dy dz', 'imageCanvas': 'imageCanvas src_e x y iw ih', 'scaleObj': 'scaleObj oid sx sy sz', 'rotateObj': 'rotateObj oid rx ry rz', 'checkHit3D': 'checkHit3D ida idb md', 'setCamera': 'setCamera x y z', 'lookAt': 'lookAt x y z', 'setColor3D': 'setColor3D oid col', 'getPos3D': 'getPos3D oid', 'ambientLight': 'ambientLight col inten', 'dirLight': 'dirLight lid x y z col inten', 'setShadow': 'setShadow oid en', 'setTexture3D': 'setTexture3D oid style c1 c2', 'setFog': 'setFog col near far', 'setSky': 'setSky top bot', 'setGlow': 'setGlow oid col inten', 'onKeyDown': 'onKeyDown k', 'onKeyUp': 'onKeyUp k', 'onClick': 'onClick', 'onMove': 'onMove', 'beep': 'beep f d', 'buzz': 'buzz f d', 'tone': 'tone f d w', 'spacer': 'spacer h', 'chord': 'chord freqs d', 'piano': 'piano f d', 'stopAudio': 'stopAudio', 'onCanvasClick': 'onCanvasClick', 'onCanvasMove': 'onCanvasMove', 'isKeyDown': 'isKeyDown ke', 'every': 'every sec', 'wait': 'wait', 'random': 'random mn mx a b a', 'clamp': 'clamp x mn mx', 'lerp': 'lerp a b t', 'tween': 'tween goal speed', 'pulse': 'pulse lo hi spd', 'spring': 'spring goal stiff damp', 'shake': 'shake amt', 'save': 'save k v', 'load': 'load k', 'copy': 'copy', 'paste': 'paste', 'compileZunder': 'compileZunder pop', 'charAt': 'charAt s idx', 'slice': 'slice s a b', 'startsWith': 'startsWith s pfx', 'indexOf': 'indexOf s sub', 'charCode': 'charCode s', 'appendStr': 'appendStr add_s', 'splitStr': 'splitStr s sep', 'toLower': 'toLower s', 'toUpper': 'toUpper s', 'replaceStr': 'replaceStr s old_s new_s', 'contains': 'contains s sub', 'joinStr': 'joinStr sep', 'parseJson': 'parseJson js_s', 'toJson': 'toJson obj_v', 'trimStr': 'trimStr s', 'readFile': 'readFile fp', 'writeFile': 'writeFile fp data', 'openFileDialog': 'openFileDialog', 'saveFileDialog': 'saveFileDialog', 'fileExists': 'fileExists fp', 'getArgs': 'getArgs', 'execCmd': 'execCmd cmd_s', 'printLine': 'printLine msg', 'exitApp': 'exitApp', 'fetchJson': 'fetchJson url_e', 'openUrl': 'openUrl url_e', 'onRoute': 'onRoute path_e', 'apiReply': 'apiReply res_e', 'callRoute': 'callRoute path_e', 'time': 'time', 'notify': 'notify first body'}
from pathlib import Path

MANUAL = {
    "use": ("core", 'use "lib"', "Import a built-in module or standard library.", 'use "ui"'),
    "title": ("core", 'title "App Title"', "Set the application window and page title.", 'title "My App"'),
    "icon": ("core", 'icon "path.png"', "Set the desktop application icon.", 'icon "assets/logo.png"'),
    "let": ("core", "let name = expr  |  let name to expr", "Create or assign a variable.", 'let score = 0'),
    "watch": ("core", "watch varName", "Render reactive text that updates automatically when varName changes.", "watch score"),
    "if": ("core", "if condition ... elif cond ... else ... end", "Conditional branch block.", "if score > 10\n    printLine \"Win\"\nend"),
    "repeat": ("core", "repeat count ... end", "Repeat a block N times.", "repeat 5\n    beep 440 0.1\nend"),
    "while": ("core", "while condition ... end", "Loop while condition is true.", "while x < 10\n    add x 1\nend"),
    "each": ("core", "each item in listName ... end", "Iterate over every item in a list.", "each item in items\n    printLine item\nend"),
    "fn": ("core", "fn name arg1 arg2 ... end", "Define a reusable function.", "fn greet who\n    printLine who\nend"),
    "call": ("core", "call fnName arg1 arg2", "Invoke a function.", 'call greet "World"'),
    "callOut": ("core", "callOut outVar fnName arg1 arg2", "Invoke a function and store its return value.", "callOut res addTwo 3 4"),
    "return": ("core", "return expr", "Return a value from a function.", "return total"),
    "piano": ("audio", "piano freq duration", "Play a warm multi-harmonic piano tone at freq Hz.", "piano 440 0.6"),
    "chord": ("audio", 'chord "f1,f2,f3" duration', "Play multiple simultaneous harmonic notes.", 'chord "261.63,329.63,392.00" 0.7'),
    "beep": ("audio", "beep freq duration", "Play a clean sine wave beep.", "beep 523.25 0.2"),
    "buzz": ("audio", "buzz freq duration", "Play a retro square/sawtooth buzzer tone.", "buzz 140 0.3"),
    "tone": ("audio", "tone freq duration wave", "Play a tone with wave (sine, square, sawtooth, triangle).", 'tone 440 0.3 "triangle"'),
    "stopAudio": ("audio", "stopAudio", "Stop all currently playing audio oscillators.", "stopAudio"),
    "spacer": ("ui", "spacer heightPx", "Insert vertical empty space in pixels.", "spacer 16"),
}

comp = Path("src/compiler.zig").read_text(encoding="utf-8")
lib_map = {}
for m in re.finditer(r'std\.mem\.eql\(u8,\s*cmd,\s*"([A-Za-z0-9_]+)"\)[^;\n]*return\s+"([A-Za-z0-9_]+)"', comp):
    lib_map[m.group(1)] = m.group(2)

cmds = {}
for m in re.finditer(r'std\.mem\.eql\(u8,\s*cmd,\s*"([A-Za-z0-9_]+)"\)', comp):
    c = m.group(1)
    if c in MANUAL:
        lib, syn, desc, ex = MANUAL[c]
    else:
        lib = lib_map.get(c, "core")
        syn = sig_map.get(c, c)
        desc = f"Zunder `{lib}` command: `{syn}`."
        ex = f'use "{lib}"\n{c}' if lib != "core" else c
    cmds[c] = {"lib": lib, "syntax": syn, "desc": desc, "example": ex}

for zf in sorted(Path("src/lib").glob("*.zunder")):
    lib = zf.stem
    for m in re.finditer(r'^\s*fn\s+([A-Za-z0-9_]+)(.*)$', zf.read_text(encoding="utf-8"), re.M):
        fn_name, params = m.group(1), m.group(2).strip()
        syn = f"{fn_name} {params}".strip()
        cmds[fn_name] = {"lib": lib, "syntax": syn, "desc": f"Standard library `{lib}` function `{fn_name}`.", "example": f'use "{lib}"\n{syn}'}

Path("vscode-extension/command_docs.json").write_text(json.dumps(cmds, indent=2, sort_keys=True), encoding="utf-8")

zig_lines = ['pub const CommandDoc = struct { name: []const u8, lib: []const u8, syntax: []const u8, desc: []const u8, example: []const u8 };', 'pub const ALL_DOCS = [_]CommandDoc{']
for k in sorted(cmds):
    d = cmds[k]
    esc = lambda s: s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n")
    zig_lines.append(f'    .{{ .name = "{esc(k)}", .lib = "{esc(d["lib"])}", .syntax = "{esc(d["syntax"])}", .desc = "{esc(d["desc"])}", .example = "{esc(d["example"])}" }},')
zig_lines.append("};")
Path("src/command_docs.zig").write_text("\n".join(zig_lines) + "\n", encoding="utf-8")

md = ["# Zunder Complete Command Syntax Reference\n", "| Command | Library | Syntax | Description |", "|---|---|---|---|"]
for k in sorted(cmds):
    d = cmds[k]
    imp = f'`use "{d["lib"]}"`' if d["lib"] != "core" else "Core"
    md.append(f"| `{k}` | {imp} | `{d['syntax']}` | {d['desc']} |")
Path("COMMANDS.md").write_text("\n".join(md) + "\n", encoding="utf-8")
print(f"Generated docs for {len(cmds)} commands!")
