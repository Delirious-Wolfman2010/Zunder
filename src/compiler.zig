const cmd_docs = @import("command_docs.zig");
const std = @import("std");

pub const CompileError = struct {
    line: usize,
    col: usize,
    message: []const u8,
    hint: []const u8,
};

pub const TokenKind = enum { ident, number, string, op, newline, eof };

pub const Token = struct {
    kind: TokenKind,
    text: []const u8,
    line: usize,
    col: usize,
};

pub fn requiredLib(cmd: []const u8) ?[]const u8 {
    const ui_cmds = [_][]const u8{
        "heading", "subheading", "text", "box", "card", "row", "hud", "page",
        "navLink", "goTo", "button", "input", "editor", "frame", "slider",
        "select", "checkbox", "image", "link", "color", "bg", "cursor", "clear", "windowTitle", "progress", "divider", "badge", "theme", "alertBox", "spinner", "avatar", "textarea", "numberInput", "dateInput", "colorInput", "toggle", "spacer", "hide", "show", "focus", "scrollTo", "modal", "closeModal", "codeBlock",
    };
    for (ui_cmds) |c| if (std.mem.eql(u8, cmd, c)) return "ui";

    const canvas_cmds = [_][]const u8{ "canvas", "rect", "circle", "imageCanvas", "line", "poly", "clearCanvas", "textCanvas", "strokeRect", "arc", "ellipse", "roundRect", "triangle", "star", "drawGrid", "setAlpha", "setLineWidth", "setShadow2D", "clearShadow2D", "saveCanvas", "restoreCanvas", "translateCanvas", "rotateCanvas", "scaleCanvas", "drawSprite", "drawAnimSprite", "drawTileMap", "checkTileHit", "burst" };
    for (canvas_cmds) |c| if (std.mem.eql(u8, cmd, c)) return "canvas";

    const three_cmds = [_][]const u8{
        "scene", "fullScene", "cube", "sphere", "pointLight", "ambientLight", "dirLight",
        "setPos", "moveObj", "rotateObj", "scaleObj", "checkHit3D", "setCamera", "lookAt", "removeObj", "setColor3D", "getPos3D", "setShadow", "setTexture3D", "setFog", "setSky", "setGlow", "cylinder", "cone", "torus", "plane", "capsule", "ring3D", "spotLight", "hemiLight", "hideObj", "showObj", "setWireframe", "setOpacity3D", "distance3D", "lookAtObj", "cloneObj", "orbitCamera3D", "shakeCamera3D", "followObj3D",
    };
    for (three_cmds) |c| if (std.mem.eql(u8, cmd, c)) return "threeD";

    const input_cmds = [_][]const u8{
        "onKeyDown", "onKeyUp", "isKeyDown", "onClick", "onMove",
        "onCanvasClick", "onCanvasMove", "every", "wait", "onMouseDown", "onMouseUp", "isMouseDown", "getMousePos", "onWheel", "onDoubleClick", "onRightClick", "onResize", "getWindowSize", "vibrate",
    };
    for (input_cmds) |c| if (std.mem.eql(u8, cmd, c)) return "input";

    const audio_cmds = [_][]const u8{ "beep", "buzz", "tone", "piano", "chord", "stopAudio", "stopVoice", "playFreq", "sweep", "noise", "kick", "snare", "hihat", "clap", "tom", "rim", "audioTime", "setVolume", "muteAudio", "unmuteAudio", "playMelody", "sfxCoin", "sfxHit", "sfxJump", "sfxPowerup", "sfxWin", "sfxLaser", "sfxExplosion" };
    for (audio_cmds) |c| if (std.mem.eql(u8, cmd, c)) return "audio";

    const net_cmds = [_][]const u8{ "save", "load", "fetchJson", "parseJson", "toJson", "copy", "paste", "compileZunder", "openUrl", "notify", "time", "onRoute", "apiReply", "callRoute", "httpGet", "httpPost", "urlEncode", "urlDecode", "queryParam", "setCookie", "getCookie", "delCookie", "uuid", "hashStr", "base64Encode", "base64Decode", "formatDate", "nowISO" };
    for (net_cmds) |c| if (std.mem.eql(u8, cmd, c)) return "net";

    const math_cmds = [_][]const u8{ "random", "min", "max", "abs", "sqrt", "sin", "cos", "tan", "atan2", "clamp", "lerp", "clampNum", "lerpNum", "invLerp", "remap", "sign", "hypot", "dist2D", "dist3D", "angle2D", "degToRad", "radToDeg", "log", "log10", "log2", "exp", "asin", "acos", "atan", "sinh", "cosh", "tanh", "gcd", "lcm", "factorial", "isPrime", "randomInt", "randomFloat", "cToF", "fToC", "kmToMi", "miToKm", "kgToLb", "lbToKg" };
    for (math_cmds) |c| if (std.mem.eql(u8, cmd, c)) return "math";

    const anim_cmds = [_][]const u8{ "tween", "pulse", "spring", "shake", "easeInQuad", "easeOutQuad", "easeInQuadQuad", "easeInCubic", "easeOutCubic", "easeInOutCubic", "easeInElastic", "easeOutElastic", "easeOutBounce", "smoothstep", "smootherstep", "moveTowards", "damp", "wave", "pingPong" };
    for (anim_cmds) |c| if (std.mem.eql(u8, cmd, c)) return "anim";

    const str_cmds = [_][]const u8{ "charAt", "slice", "startsWith", "indexOf", "charCode", "appendStr", "splitStr", "trimStr", "toLower", "toUpper", "replaceStr", "contains", "joinStr", "padStart", "padEnd", "repeatStr", "reverseStr", "countSubstr", "endsWith", "capitalize", "titleCase", "camelCase", "snakeCase", "kebabCase", "isAlpha", "isDigit", "isAlnum", "isEmail", "isUrl", "hasMinLength", "regexMatch", "regexReplace", "formatNum", "words", "lines", "stripHtml" };
    for (str_cmds) |c| if (std.mem.eql(u8, cmd, c)) return "str";

    const fs_cmds = [_][]const u8{ "readFile", "writeFile", "fileExists", "openFileDialog", "saveFileDialog", "appendFile", "deleteFile", "pathJoin", "pathDir", "pathBase", "pathExt", "readJson", "writeJson" };
    for (fs_cmds) |c| if (std.mem.eql(u8, cmd, c)) return "fs";

    const sys_cmds = [_][]const u8{ "getArgs", "execCmd", "printLine", "exitApp", "getPlatform", "getUserAgent", "getLanguage", "isOnline", "screenWidth", "screenHeight", "setWindowSize", "centerWindow", "setFullscreen", "setAlwaysOnTop", "onFileDrop" };
    for (sys_cmds) |c| if (std.mem.eql(u8, cmd, c)) return "sys";

    const db_cmds = [_][]const u8{ "dbOpen", "dbSet", "dbGet", "dbHas", "dbDelete", "dbKeys", "dbClear" };
    for (db_cmds) |c| if (std.mem.eql(u8, cmd, c)) return "db";

    const chart_cmds = [_][]const u8{ "barChart", "lineChart", "pieChart", "sparkline" };
    for (chart_cmds) |c| if (std.mem.eql(u8, cmd, c)) return "charts";

    const gamepad_cmds = [_][]const u8{ "gamepadConnected", "gamepadAxis", "gamepadButton", "onGamepadButton" };
    for (gamepad_cmds) |c| if (std.mem.eql(u8, cmd, c)) return "gamepad";

    return null;
}

pub fn tokenize(alloc: std.mem.Allocator, src: []const u8) ![]Token {
    var tokens: std.ArrayList(Token) = .empty;
    var i: usize = 0;
    var line: usize = 1;
    var line_start: usize = 0;

    while (i < src.len) {
        const c = src[i];
        const col = i - line_start + 1;
        if (c == '\n') {
            try tokens.append(alloc, .{ .kind = .newline, .text = "\n", .line = line, .col = col });
            line += 1;
            i += 1;
            line_start = i;
        } else if (c == '"' and i + 2 < src.len and src[i + 1] == '"' and src[i + 2] == '"') {
            const start_line = line;
            i += 3;
            var buf: std.ArrayList(u8) = .empty;
            try buf.append(alloc, '"');
            while (i < src.len) {
                if (src[i] == '"' and i + 2 < src.len and src[i + 1] == '"' and src[i + 2] == '"') {
                    i += 3;
                    break;
                }
                const ch = src[i];
                if (ch == '\n') {
                    line += 1;
                    line_start = i + 1;
                    try buf.appendSlice(alloc, "\\n");
                } else if (ch == '\r') {
                } else if (ch == '\\') {
                    try buf.appendSlice(alloc, "\\\\");
                } else if (ch == '"') {
                    try buf.appendSlice(alloc, "\\\"");
                } else {
                    try buf.append(alloc, ch);
                }
                i += 1;
            }
            try buf.append(alloc, '"');
            try tokens.append(alloc, .{ .kind = .string, .text = buf.items, .line = start_line, .col = col });
        } else if (c == ' ' or c == '\t' or c == '\r') {
            i += 1;
        } else if (c == '/' and i + 1 < src.len and src[i + 1] == '/') {
            while (i < src.len and src[i] != '\n') i += 1;
        } else if (c == '"') {
            const start = i;
            i += 1;
            while (i < src.len and src[i] != '"' and src[i] != '\n') {
                if (src[i] == '\\' and i + 1 < src.len) i += 1;
                i += 1;
            }
            if (i >= src.len or src[i] != '"') return error.UnterminatedString;
            i += 1;
            try tokens.append(alloc, .{ .kind = .string, .text = src[start..i], .line = line, .col = col });
        } else if (std.ascii.isDigit(c) or (c == '-' and i + 1 < src.len and std.ascii.isDigit(src[i + 1]))) {
            const start = i;
            i += 1;
            while (i < src.len and (std.ascii.isDigit(src[i]) or src[i] == '.')) i += 1;
            try tokens.append(alloc, .{ .kind = .number, .text = src[start..i], .line = line, .col = col });
        } else if (std.ascii.isAlphabetic(c) or c == '_') {
            const start = i;
            while (i < src.len and (std.ascii.isAlphanumeric(src[i]) or src[i] == '_')) i += 1;
            try tokens.append(alloc, .{ .kind = .ident, .text = src[start..i], .line = line, .col = col });
        } else {
            const start = i;
            if (i + 1 < src.len and ((c == '=' and src[i + 1] == '=') or (c == '!' and src[i + 1] == '=') or (c == '>' and src[i + 1] == '=') or (c == '<' and src[i + 1] == '=') or (c == '+' and src[i + 1] == '=') or (c == '-' and src[i + 1] == '=') or (c == '*' and src[i + 1] == '=') or (c == '/' and src[i + 1] == '=') or (c == '%' and src[i + 1] == '='))) {
                i += 2;
            } else {
                i += 1;
            }
            try tokens.append(alloc, .{ .kind = .op, .text = src[start..i], .line = line, .col = col });
        }
    }
    try tokens.append(alloc, .{ .kind = .eof, .text = "", .line = line, .col = 1 });
    return tokens.toOwnedSlice(alloc);
}

fn editDistance(a: []const u8, b: []const u8) usize {
    if (a.len == 0) return b.len;
    if (b.len == 0) return a.len;
    if (a.len > 64 or b.len > 64) return 99;
    var prev: [65]usize = undefined;
    var curr: [65]usize = undefined;
    for (0..b.len + 1) |j| prev[j] = j;
    for (a, 0..) |ca, i| {
        curr[0] = i + 1;
        for (b, 0..) |cb, j| {
            const cost: usize = if (std.ascii.toLower(ca) == std.ascii.toLower(cb)) 0 else 1;
            const del = prev[j + 1] + 1;
            const ins = curr[j] + 1;
            const sub = prev[j] + cost;
            curr[j + 1] = @min(del, @min(ins, sub));
        }
        @memcpy(prev[0 .. b.len + 1], curr[0 .. b.len + 1]);
    }
    return prev[b.len];
}

fn suggestCommand(cmd: []const u8) ?[]const u8 {
    var best: ?[]const u8 = null;
    var best_dist: usize = 4;
    const core_kw = [_][]const u8{
        "use", "include", "title", "icon", "let", "watch", "if", "elif", "else",
        "repeat", "while", "each", "break", "continue", "try", "catch", "fn",
        "call", "callOut", "return", "end", "list", "push", "get", "remove",
        "len", "clearList", "sortList", "reverseList", "hasItem", "dict",
        "setKey", "getKey", "hasKey", "struct", "make", "setField", "toNum", "toStr", "typeOf",
    };
    for (core_kw) |kw| {
        const d = editDistance(cmd, kw);
        if (d < best_dist) {
            best_dist = d;
            best = kw;
        }
    }
    for (cmd_docs.ALL_DOCS) |doc| {
        const d = editDistance(cmd, doc.name);
        if (d < best_dist) {
            best_dist = d;
            best = doc.name;
        }
    }
    return best;
}

pub const Compiler = struct {
    alloc: std.mem.Allocator,
    tokens: []const Token,
    pos: usize = 0,
    io: std.Io,
    base_dir: []const u8,
    repo_dir: []const u8,
    title: []const u8 = "Zunder App",
    icon: []const u8 = "",
    has_three_d: bool = false,
    cur_cmd: []const u8 = "",
    active_canvas: []const u8 = "",
    used_libs: std.StringHashMap(void),
    bound_vars: std.StringHashMap(void),
    container_stack: std.ArrayList([]const u8),
    counter: usize = 0,
    err: ?CompileError = null,

    pub fn init(alloc: std.mem.Allocator, io: std.Io, tokens: []const Token, base_dir: []const u8, repo_dir: []const u8) !Compiler {
        var c = Compiler{
            .alloc = alloc,
            .io = io,
            .tokens = tokens,
            .base_dir = base_dir,
            .repo_dir = repo_dir,
            .used_libs = std.StringHashMap(void).init(alloc),
            .bound_vars = std.StringHashMap(void).init(alloc),
            .container_stack = .empty,
        };
        try c.container_stack.append(alloc, "document.body");
        return c;
    }

    fn target(self: *Compiler) []const u8 {
        return self.container_stack.items[self.container_stack.items.len - 1];
    }

    fn peek(self: *Compiler) Token {
        return self.tokens[self.pos];
    }

    fn next(self: *Compiler) Token {
        const t = self.tokens[self.pos];
        if (t.kind != .eof) self.pos += 1;
        return t;
    }

    fn skipNewlines(self: *Compiler) void {
        while (self.peek().kind == .newline) _ = self.next();
    }

    fn skipFiller(self: *Compiler) void {
        const fillers = [_][]const u8{ "to", "by", "from", "in", "into", "at", "as", "with" };
        if (self.peek().kind == .ident) {
            for (fillers) |w| {
                if (std.mem.eql(u8, self.peek().text, w)) {
                    _ = self.next();
                    return;
                }
            }
        }
    }

    fn fail(self: *Compiler, tok: Token, msg: []const u8, hint: []const u8) error{SyntaxError} {
        self.err = .{ .line = tok.line, .col = tok.col, .message = msg, .hint = hint };
        return error.SyntaxError;
    }

    fn parseExpr(self: *Compiler) anyerror![]const u8 {
        return self.parseOr();
    }

    fn parseOr(self: *Compiler) anyerror![]const u8 {
        var left = try self.parseAnd();
        while (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "or")) {
            _ = self.next();
            const right = try self.parseAnd();
            left = try std.fmt.allocPrint(self.alloc, "({s} || {s})", .{ left, right });
        }
        return left;
    }

    fn parseNot(self: *Compiler) anyerror![]const u8 {
        const t = self.peek();
        if ((t.kind == .ident and std.mem.eql(u8, t.text, "not")) or (t.kind == .op and std.mem.eql(u8, t.text, "!"))) {
            _ = self.next();
            return try std.fmt.allocPrint(self.alloc, "(!({s}))", .{try self.parseNot()});
        }
        return try self.parseComp();
    }

    fn parseAnd(self: *Compiler) anyerror![]const u8 {
        var left = try self.parseNot();
        while (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "and")) {
            _ = self.next();
            const right = try self.parseNot();
            left = try std.fmt.allocPrint(self.alloc, "({s} && {s})", .{ left, right });
        }
        return left;
    }

    fn parseComp(self: *Compiler) anyerror![]const u8 {
        var left = try self.parseTerm();
        while (true) {
            const t = self.peek();
            if (t.kind == .op and (std.mem.eql(u8, t.text, "==") or std.mem.eql(u8, t.text, "!=") or std.mem.eql(u8, t.text, ">") or std.mem.eql(u8, t.text, "<") or std.mem.eql(u8, t.text, ">=") or std.mem.eql(u8, t.text, "<="))) {
                _ = self.next();
                const right = try self.parseTerm();
                left = try std.fmt.allocPrint(self.alloc, "({s} {s} {s})", .{ left, t.text, right });
            } else if (t.kind == .ident and (std.mem.eql(u8, t.text, "is") or std.mem.eql(u8, t.text, "isNot") or std.mem.eql(u8, t.text, "equals"))) {
                _ = self.next();
                const op = if (std.mem.eql(u8, t.text, "isNot")) "!=" else "==";
                const right = try self.parseTerm();
                left = try std.fmt.allocPrint(self.alloc, "({s} {s} {s})", .{ left, op, right });
            } else break;
        }
        return left;
    }

    fn parseTerm(self: *Compiler) anyerror![]const u8 {
        var left = try self.parseFactor();
        while (self.peek().kind == .op and (std.mem.eql(u8, self.peek().text, "+") or std.mem.eql(u8, self.peek().text, "-"))) {
            const op = self.next().text;
            const right = try self.parseFactor();
            left = try std.fmt.allocPrint(self.alloc, "({s} {s} {s})", .{ left, op, right });
        }
        return left;
    }

    fn parseFactor(self: *Compiler) anyerror![]const u8 {
        var left = try self.parsePrimary();
        while (self.peek().kind == .op and (std.mem.eql(u8, self.peek().text, "*") or std.mem.eql(u8, self.peek().text, "/") or std.mem.eql(u8, self.peek().text, "%"))) {
            const op = self.next().text;
            const right = try self.parsePrimary();
            left = try std.fmt.allocPrint(self.alloc, "({s} {s} {s})", .{ left, op, right });
        }
        return left;
    }

    fn interpolateString(self: *Compiler, raw: []const u8) anyerror![]const u8 {
        if (raw.len < 2 or std.mem.indexOfScalar(u8, raw, '{') == null) return raw;
        const quote = raw[0];
        const inner = raw[1 .. raw.len - 1];
        var buf: std.ArrayList(u8) = .empty;
        try buf.append(self.alloc, '`');
        var i: usize = 0;
        var found = false;
        while (i < inner.len) {
            if (inner[i] == '\\' and i + 1 < inner.len and inner[i + 1] == '{') {
                try buf.append(self.alloc, '{');
                i += 2;
                continue;
            }
            if (inner[i] == '{') {
                var j = i + 1;
                if (j < inner.len and (std.ascii.isAlphabetic(inner[j]) or inner[j] == '_')) {
                    var valid_path = true;
                    j += 1;
                    while (j < inner.len and (std.ascii.isAlphanumeric(inner[j]) or inner[j] == '_')) : (j += 1) {}
                    while (j < inner.len) {
                        if (j + 1 < inner.len and inner[j] == '.' and (std.ascii.isAlphabetic(inner[j + 1]) or inner[j + 1] == '_')) {
                            j += 2;
                            while (j < inner.len and (std.ascii.isAlphanumeric(inner[j]) or inner[j] == '_')) : (j += 1) {}
                        } else if (inner[j] == '[' and j + 1 < inner.len and std.ascii.isDigit(inner[j + 1])) {
                            j += 1;
                            while (j < inner.len and std.ascii.isDigit(inner[j])) : (j += 1) {}
                            if (j < inner.len and inner[j] == ']') {
                                j += 1;
                            } else {
                                valid_path = false;
                                break;
                            }
                        } else {
                            break;
                        }
                    }
                    if (valid_path and j < inner.len and inner[j] == '}') {
                        try buf.appendSlice(self.alloc, "${");
                        try buf.appendSlice(self.alloc, inner[i + 1 .. j]);
                        try buf.append(self.alloc, '}');
                        found = true;
                        i = j + 1;
                        continue;
                    }
                }
            }
            if (inner[i] == '`' or (inner[i] == '$' and i + 1 < inner.len and inner[i + 1] == '{')) {
                try buf.append(self.alloc, '\\');
            }
            if (inner[i] == quote and quote == '"') {
                try buf.append(self.alloc, '"');
                i += 1;
                continue;
            }
            try buf.append(self.alloc, inner[i]);
            i += 1;
        }
        if (!found and std.mem.indexOf(u8, inner, "\\{") == null) return raw;
        try buf.append(self.alloc, '`');
        return buf.toOwnedSlice(self.alloc);
    }

    fn parsePrimary(self: *Compiler) anyerror![]const u8 {
        const t = self.peek();
        if (t.kind == .string) {
            _ = self.next();
            return try self.interpolateString(t.text);
        } else if (t.kind == .number) {
            _ = self.next();
            return t.text;
        } else if (t.kind == .ident) {
            _ = self.next();
            var expr = t.text;
            if (self.peek().kind == .op and std.mem.eql(u8, self.peek().text, "(")) {
                _ = self.next();
                var args_buf: std.ArrayList(u8) = .empty;
                var first = true;
                while (self.peek().kind != .eof and !(self.peek().kind == .op and std.mem.eql(u8, self.peek().text, ")"))) {
                    if (!first) try args_buf.appendSlice(self.alloc, ", ");
                    first = false;
                    const arg = try self.parseExpr();
                    try args_buf.appendSlice(self.alloc, arg);
                    if (self.peek().kind == .op and std.mem.eql(u8, self.peek().text, ",")) _ = self.next();
                }
                if (self.peek().kind == .op and std.mem.eql(u8, self.peek().text, ")")) _ = self.next();
                const mapped: []const u8 = if (std.mem.eql(u8, expr, "floor")) "Math.floor"
                    else if (std.mem.eql(u8, expr, "ceil")) "Math.ceil"
                    else if (std.mem.eql(u8, expr, "round")) "Math.round"
                    else if (std.mem.eql(u8, expr, "abs")) "Math.abs"
                    else if (std.mem.eql(u8, expr, "sqrt")) "Math.sqrt"
                    else if (std.mem.eql(u8, expr, "min")) "Math.min"
                    else if (std.mem.eql(u8, expr, "max")) "Math.max"
                    else expr;
                expr = try std.fmt.allocPrint(self.alloc, "{s}({s})", .{ mapped, args_buf.items });
            }
            while (self.peek().kind == .op and (std.mem.eql(u8, self.peek().text, "[") or std.mem.eql(u8, self.peek().text, "."))) {
                if (std.mem.eql(u8, self.peek().text, "[")) {
                    _ = self.next();
                    const idx_expr = try self.parseExpr();
                    if (self.peek().kind == .op and std.mem.eql(u8, self.peek().text, "]")) _ = self.next();
                    expr = try std.fmt.allocPrint(self.alloc, "{s}[{s}]", .{ expr, idx_expr });
                } else {
                    _ = self.next();
                    const field_tok = self.next();
                    expr = try std.fmt.allocPrint(self.alloc, "{s}.{s}", .{ expr, field_tok.text });
                }
            }
            return expr;
        } else if (t.kind == .op and std.mem.eql(u8, t.text, "(")) {
            _ = self.next();
            self.skipNewlines();
            const inner = try self.parseExpr();
            self.skipNewlines();
            if (self.peek().kind == .op and std.mem.eql(u8, self.peek().text, ")")) _ = self.next();
            return try std.fmt.allocPrint(self.alloc, "({s})", .{inner});
        }
        var expr_hint: []const u8 = "Expected a number, string, variable, or '('.";
        for (cmd_docs.ALL_DOCS) |d| {
            if (std.mem.eql(u8, d.name, self.cur_cmd)) {
                expr_hint = try std.fmt.allocPrint(self.alloc, "Syntax: `{s}`", .{d.syntax});
                break;
            }
        }
        return self.fail(t, "Unexpected token in expression", expr_hint);
    }

    pub fn parseBlock(self: *Compiler, stop_a: ?[]const u8, stop_b: ?[]const u8, stop_c: ?[]const u8, opener: ?Token, out: *std.ArrayList(u8)) anyerror!void {
        while (self.peek().kind != .eof) {
            self.skipNewlines();
            if (self.peek().kind == .eof) break;
            if (self.peek().kind == .ident) {
                if (stop_a) |sa| if (std.mem.eql(u8, self.peek().text, sa)) return;
                if (stop_b) |sb| if (std.mem.eql(u8, self.peek().text, sb)) return;
                if (stop_c) |sc| if (std.mem.eql(u8, self.peek().text, sc)) return;
            }
            try self.parseStmt(out);
        }
        if (stop_a != null) {
            const at = opener orelse self.peek();
            return self.fail(at, "Unclosed block", "Add a matching `end` for this block.");
        }
    }

    fn unquote(s: []const u8) []const u8 {
        if (s.len >= 2 and s[0] == '"' and s[s.len - 1] == '"') return s[1 .. s.len - 1];
        return s;
    }

    fn parseStmt(self: *Compiler, out: *std.ArrayList(u8)) anyerror!void {
        var tok = self.next();
        if (tok.kind != .ident) return self.fail(tok, "Expected a command", "Every line in Zunder starts with a command name.");
        if (std.mem.eql(u8, tok.text, "call") and self.peek().kind == .ident and requiredLib(self.peek().text) != null) {
            tok = self.next();
        }
        const cmd = tok.text;
        self.cur_cmd = cmd;
        if (std.mem.eql(u8, cmd, "end") or std.mem.eql(u8, cmd, "else") or std.mem.eql(u8, cmd, "elif") or std.mem.eql(u8, cmd, "catch") or std.mem.eql(u8, cmd, "case") or std.mem.eql(u8, cmd, "default")) {
            return self.fail(tok, "Unexpected block keyword", "Remove extra `end`/`else`/`elif`/`catch` or open a matching block.");
        }
        const tgt = self.target();
        
        if (requiredLib(cmd)) |req| {
            if (!self.used_libs.contains(req)) {
                const msg = try std.fmt.allocPrint(self.alloc, "Command '{s}' requires library '{s}'", .{ cmd, req });
                const hint = try std.fmt.allocPrint(self.alloc, "Add `use \"{s}\"` at the top of your file.", .{req});
                return self.fail(tok, msg, hint);
            }
        }

        if (std.mem.eql(u8, cmd, "use")) {
            const lib_name = unquote(self.next().text);
            const builtins = [_][]const u8{ "ui", "canvas", "threeD", "input", "audio", "net", "math", "str", "fs", "sys", "anim", "db", "charts", "gamepad" };
            const aliases = .{
                .{ "mathPlus", "math" }, .{ "convert", "math" }, .{ "easing", "anim" },
                .{ "sfx", "audio" }, .{ "camera3D", "threeD" }, .{ "particles", "canvas" },
                .{ "sprites", "canvas" }, .{ "validate", "str" },
            };
            inline for (aliases) |al| {
                if (std.mem.eql(u8, lib_name, al[0])) {
                    try self.used_libs.put(al[1], {});
                    if (std.mem.eql(u8, al[1], "threeD")) self.has_three_d = true;
                    return;
                }
            }
            for (builtins) |b| {
                if (std.mem.eql(u8, lib_name, b)) {
                    try self.used_libs.put(b, {});
                    if (std.mem.eql(u8, b, "threeD")) self.has_three_d = true;
                    return;
                }
            }
            if (std.mem.eql(u8, lib_name, "core") or self.used_libs.contains(lib_name)) return;
            const p1 = try std.fmt.allocPrint(self.alloc, "{s}/src/lib/{s}.zunder", .{ self.repo_dir, lib_name });
            const p2 = try std.fmt.allocPrint(self.alloc, "{s}/src/lib/{s}.zndr", .{ self.repo_dir, lib_name });
            const cwd = std.Io.Dir.cwd();
            const lib_path = if (cwd.access(self.io, p1, .{})) |_| p1 else |_| p2;
            const sub_src = cwd.readFileAlloc(self.io, lib_path, self.alloc, .limited(1024 * 1024)) catch {
                const msg = try std.fmt.allocPrint(self.alloc, "Unknown standard library '{s}'", .{lib_name});
                return self.fail(tok, msg, "Run `zunder libs` to see all available libraries.");
            };
            try self.used_libs.put(lib_name, {});
            const sub_toks = try tokenize(self.alloc, sub_src);
            var sub_comp = try Compiler.init(self.alloc, self.io, sub_toks, self.base_dir, self.repo_dir);
            sub_comp.used_libs = self.used_libs;
            try sub_comp.parseBlock(null, null, null, null, out);
            self.used_libs = sub_comp.used_libs;
            if (sub_comp.has_three_d) self.has_three_d = true;
        } else if (std.mem.eql(u8, cmd, "title")) {
            self.title = unquote(self.next().text);
        } else if (std.mem.eql(u8, cmd, "windowTitle")) {
            const wt = try self.parseExpr();
            try out.print(self.alloc, "{{ const _wt = String({s}); document.title = _wt; try {{ window.webkit?.messageHandlers?.zunderTitle?.postMessage(_wt); }} catch (_) {{}} }}\n", .{wt});
        } else if (std.mem.eql(u8, cmd, "progress")) {
            const val = try self.parseExpr();
            const mx = try self.parseExpr();
            self.counter += 1;
            const evar = try std.fmt.allocPrint(self.alloc, "_el_{d}", .{self.counter});
            try out.print(self.alloc, "const {s} = document.createElement('progress'); {s}.value = Number({s}); {s}.max = Number({s}); {s}.style.cssText = 'width:100%;height:10px;accent-color:#f97316;border-radius:999px;display:block;margin:8px 0'; {s}.appendChild({s}); (window._zDyn = window._zDyn || []).push(() => {{ {s}.value = Number({s}); {s}.max = Number({s}); }});\n", .{ evar, evar, val, evar, mx, evar, tgt, evar, evar, val, evar, mx });
        } else if (std.mem.eql(u8, cmd, "divider")) {
            try out.print(self.alloc, "{s}.insertAdjacentHTML(\"beforeend\", `<hr style=\"border:none;border-top:1px solid rgba(255,255,255,0.12);margin:14px 0\">`);\n", .{tgt});
        } else if (std.mem.eql(u8, cmd, "badge")) {
            const txt = try self.parseExpr();
            const col = try self.parseExpr();
            self.counter += 1;
            const evar = try std.fmt.allocPrint(self.alloc, "_el_{d}", .{self.counter});
            try out.print(self.alloc, "const {s} = document.createElement('span'); {s}.textContent = String({s}); {s}.style.cssText = 'display:inline-block;padding:3px 10px;border-radius:999px;font-size:12px;font-weight:600;color:#111;margin-right:6px'; {s}.style.background = String({s}); {s}.appendChild({s}); (window._zDyn = window._zDyn || []).push(() => {{ {s}.textContent = String({s}); {s}.style.background = String({s}); }});\n", .{ evar, evar, txt, evar, evar, col, tgt, evar, evar, txt, evar, col });
        } else if (std.mem.eql(u8, cmd, "theme")) {
            const mode = try self.parseExpr();
            try out.print(self.alloc, "{{ const _m = String({s}).toLowerCase(); if (_m === 'light') {{ document.body.style.background = '#f8fafc'; document.body.style.color = '#0f172a'; }} else {{ document.body.style.background = '#111318'; document.body.style.color = '#f1f5f9'; }} }}\n", .{mode});
        } else if (std.mem.eql(u8, cmd, "icon")) {
            self.icon = unquote(self.next().text);
        } else if (std.mem.eql(u8, cmd, "let")) {
            const v = self.next().text;
            var compound_op: ?u8 = null;
            if (self.peek().kind == .ident and (std.mem.eql(u8, self.peek().text, "to") or std.mem.eql(u8, self.peek().text, "as"))) {
                _ = self.next();
            } else if (self.peek().kind == .op and std.mem.eql(u8, self.peek().text, "=")) {
                _ = self.next();
            } else if (self.peek().kind == .op and self.peek().text.len == 2 and self.peek().text[1] == '=' and (self.peek().text[0] == '+' or self.peek().text[0] == '-' or self.peek().text[0] == '*' or self.peek().text[0] == '/' or self.peek().text[0] == '%')) {
                compound_op = self.next().text[0];
            }
            const expr = try self.parseExpr();
            if (compound_op) |cop| {
                try out.print(self.alloc, "{s} = Number({s}) {c} Number({s}); updateBindings();\n", .{ v, v, cop, expr });
            } else {
                try out.print(self.alloc, "if (typeof {s} === 'undefined') {{ window.{s} = {s}; }} else {{ {s} = {s}; }} updateBindings();\n", .{ v, v, expr, v, expr });
            }
        } else if (std.mem.eql(u8, cmd, "watch")) {
            const v = self.next().text;
            try self.bound_vars.put(v, {});
            try out.print(self.alloc, "{s}.insertAdjacentHTML(\"beforeend\", `<div class=\"box\" id=\"bind-{s}\">${{{s}}}</div>`);\n", .{ tgt, v, v });
        } else if (std.mem.eql(u8, cmd, "add") or std.mem.eql(u8, cmd, "sub") or std.mem.eql(u8, cmd, "mul") or std.mem.eql(u8, cmd, "div")) {
            const v = self.next().text;
            self.skipFiller();
            const e = try self.parseExpr();
            const op = if (std.mem.eql(u8, cmd, "add")) "+" else if (std.mem.eql(u8, cmd, "sub")) "-" else if (std.mem.eql(u8, cmd, "mul")) "*" else "/";
            try out.print(self.alloc, "{s} = Number({s}) {s} Number({s}); updateBindings();\n", .{ v, v, op, e });
        } else if (std.mem.eql(u8, cmd, "mod")) {
            const v = self.next().text;
            self.skipFiller();
            if (self.peek().kind == .op and std.mem.eql(u8, self.peek().text, "%")) _ = self.next();
            try out.print(self.alloc, "{s} %= Number({s}); updateBindings();\n", .{ v, try self.parseExpr() });
        } else if (std.mem.eql(u8, cmd, "pow")) {
            const v = self.next().text;
            self.skipFiller();
            try out.print(self.alloc, "{s} = Math.pow(Number({s}), Number({s})); updateBindings();\n", .{ v, v, try self.parseExpr() });
        } else if (std.mem.eql(u8, cmd, "floor") and self.peek().kind != .string) {
            const v = self.next().text;
            try out.print(self.alloc, "{s} = Math.floor(Number({s})); updateBindings();\n", .{ v, v });
        } else if (std.mem.eql(u8, cmd, "ceil")) {
            const v = self.next().text;
            try out.print(self.alloc, "{s} = Math.ceil(Number({s})); updateBindings();\n", .{ v, v });
        } else if (std.mem.eql(u8, cmd, "break")) {
            try out.appendSlice(self.alloc, "break;\n");
        } else if (std.mem.eql(u8, cmd, "continue")) {
            try out.appendSlice(self.alloc, "continue;\n");
        } else if (std.mem.eql(u8, cmd, "try")) {
            self.skipNewlines();
            try out.appendSlice(self.alloc, "try {\n");
            try self.parseBlock("catch", "end", null, tok, out);
            if (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "catch")) {
                _ = self.next();
                var err_var: ?[]const u8 = null;
                if (self.peek().kind == .ident) err_var = self.next().text;
                self.skipNewlines();
                try out.appendSlice(self.alloc, "} catch (_err) {\n");
                if (err_var) |ev| {
                    try out.print(self.alloc, "window.{s} = (_err && _err.message) ? _err.message : String(_err); updateBindings();\n", .{ev});
                }
                try self.parseBlock("end", null, null, tok, out);
            }
            if (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "end")) _ = self.next();
            try out.appendSlice(self.alloc, "}\n");
        } else if (std.mem.eql(u8, cmd, "sortList")) {
            const l = self.next().text;
            try out.print(self.alloc, "{s}.sort((a, b) => (typeof a === 'number' && typeof b === 'number') ? a - b : String(a).localeCompare(String(b)));\n", .{l});
        } else if (std.mem.eql(u8, cmd, "reverseList")) {
            const l = self.next().text;
            try out.print(self.alloc, "{s}.reverse();\n", .{l});
        } else if (std.mem.eql(u8, cmd, "hasItem")) {
            const out_v = self.next().text;
            const l = self.next().text;
            const val = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = {s}.includes({s}); updateBindings();\n", .{ out_v, l, val });
        } else if (std.mem.eql(u8, cmd, "toNum")) {
            const out_v = self.next().text;
            const val = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Number({s}) || 0; updateBindings();\n", .{ out_v, val });
        } else if (std.mem.eql(u8, cmd, "toStr")) {
            const out_v = self.next().text;
            const val = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = String({s}); updateBindings();\n", .{ out_v, val });
        } else if (std.mem.eql(u8, cmd, "typeOf")) {
            const out_v = self.next().text;
            const val = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Array.isArray({s}) ? 'list' : typeof {s}; updateBindings();\n", .{ out_v, val, val });
        } else if (std.mem.eql(u8, cmd, "abs")) {
            const out_v = self.next().text;
            const val = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Math.abs(Number({s})); updateBindings();\n", .{ out_v, val });
        } else if (std.mem.eql(u8, cmd, "sqrt")) {
            const out_v = self.next().text;
            const val = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Math.sqrt(Number({s})); updateBindings();\n", .{ out_v, val });
        } else if (std.mem.eql(u8, cmd, "sin")) {
            const out_v = self.next().text;
            const val = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Math.sin(Number({s})); updateBindings();\n", .{ out_v, val });
        } else if (std.mem.eql(u8, cmd, "cos")) {
            const out_v = self.next().text;
            const val = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Math.cos(Number({s})); updateBindings();\n", .{ out_v, val });
        } else if (std.mem.eql(u8, cmd, "tan")) {
            const out_v = self.next().text;
            const val = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Math.tan(Number({s})); updateBindings();\n", .{ out_v, val });
        } else if (std.mem.eql(u8, cmd, "atan2")) {
            const out_v = self.next().text;
            const y = try self.parseExpr();
            const x = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Math.atan2(Number({s}), Number({s})); updateBindings();\n", .{ out_v, y, x });
        } else if (std.mem.eql(u8, cmd, "abs")) {
            const out_v = self.next().text;
            const val = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Math.abs(Number({s})); updateBindings();\n", .{ out_v, val });
        } else if (std.mem.eql(u8, cmd, "sqrt")) {
            const out_v = self.next().text;
            const val = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Math.sqrt(Number({s})); updateBindings();\n", .{ out_v, val });
        } else if (std.mem.eql(u8, cmd, "sin")) {
            const out_v = self.next().text;
            const val = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Math.sin(Number({s})); updateBindings();\n", .{ out_v, val });
        } else if (std.mem.eql(u8, cmd, "cos")) {
            const out_v = self.next().text;
            const val = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Math.cos(Number({s})); updateBindings();\n", .{ out_v, val });
        } else if (std.mem.eql(u8, cmd, "tan")) {
            const out_v = self.next().text;
            const val = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Math.tan(Number({s})); updateBindings();\n", .{ out_v, val });
        } else if (std.mem.eql(u8, cmd, "atan2")) {
            const out_v = self.next().text;
            const y = try self.parseExpr();
            const x = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Math.atan2(Number({s}), Number({s})); updateBindings();\n", .{ out_v, y, x });
        } else if (std.mem.eql(u8, cmd, "round")) {
            const v = self.next().text;
            try out.print(self.alloc, "{s} = Math.round(Number({s})); updateBindings();\n", .{ v, v });
        } else if (std.mem.eql(u8, cmd, "list")) {
            try out.print(self.alloc, "window.{s} = [];\n", .{self.next().text});
        } else if (std.mem.eql(u8, cmd, "push")) {
            const l = self.next().text;
            self.skipFiller();
            try out.print(self.alloc, "{s}.push({s});\n", .{ l, try self.parseExpr() });
        } else if (std.mem.eql(u8, cmd, "get")) {
            const v = self.next().text;
            self.skipFiller();
            const l = self.next().text;
            self.skipFiller();
            try out.print(self.alloc, "window.{s} = {s}[Number({s})]; updateBindings();\n", .{ v, l, try self.parseExpr() });
        } else if (std.mem.eql(u8, cmd, "remove")) {
            const l = self.next().text;
            self.skipFiller();
            try out.print(self.alloc, "{s}.splice(Number({s}), 1);\n", .{ l, try self.parseExpr() });
        } else if (std.mem.eql(u8, cmd, "len")) {
            const v = self.next().text;
            self.skipFiller();
            try out.print(self.alloc, "window.{s} = {s}.length; updateBindings();\n", .{ v, self.next().text });
        } else if (std.mem.eql(u8, cmd, "clearList")) {
            try out.print(self.alloc, "{s}.length = 0;\n", .{self.next().text});
        } else if (std.mem.eql(u8, cmd, "if")) {
            const cond = try self.parseExpr();
            self.skipNewlines();
            try out.print(self.alloc, "if ({s}) {{\n", .{cond});
            try self.parseBlock("elif", "else", "end", tok, out);
            while (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "elif")) {
                const elif_tok = self.next();
                const elif_cond = try self.parseExpr();
                self.skipNewlines();
                try out.print(self.alloc, "}} else if ({s}) {{\n", .{elif_cond});
                try self.parseBlock("elif", "else", "end", elif_tok, out);
            }
            if (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "else")) {
                _ = self.next();
                self.skipNewlines();
                try out.appendSlice(self.alloc, "} else {\n");
                try self.parseBlock("end", null, null, tok, out);
            }
            if (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "end")) _ = self.next();
            try out.appendSlice(self.alloc, "}\n");
        } else if (std.mem.eql(u8, cmd, "useCanvas")) {
            const cid = unquote(self.next().text);
            self.active_canvas = if (std.mem.eql(u8, cid, "none") or std.mem.eql(u8, cid, "clear")) "" else cid;
            return;
        } else if (std.mem.eql(u8, cmd, "repeat")) {
            const cnt = try self.parseExpr();
            var loop_var: ?[]const u8 = null;
            if (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "as")) {
                _ = self.next();
                loop_var = self.next().text;
            }
            self.skipNewlines();
            if (loop_var) |lv| {
                try out.print(self.alloc, "for (let {s} = 0; {s} < {s}; {s}++) {{\n", .{ lv, lv, cnt, lv });
            } else {
                try out.print(self.alloc, "for (let _i = 0; _i < {s}; _i++) {{\n", .{cnt});
            }
            try self.parseBlock("end", null, null, tok, out);
            if (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "end")) _ = self.next();
            try out.appendSlice(self.alloc, "}\n");
        } else if (std.mem.eql(u8, cmd, "while")) {
            const cond = try self.parseExpr();
            self.skipNewlines();
            try out.print(self.alloc, "while ({s}) {{\n", .{cond});
            try self.parseBlock("end", null, null, tok, out);
            if (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "end")) _ = self.next();
            try out.appendSlice(self.alloc, "}\n");
        } else if (std.mem.eql(u8, cmd, "each")) {
            const item = self.next().text;
            self.skipFiller();
            const l = self.next().text;
            self.skipNewlines();
            try out.print(self.alloc, "for (const {s} of {s}) {{\n", .{ item, l });
            try self.parseBlock("end", null, null, tok, out);
            if (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "end")) _ = self.next();
            try out.appendSlice(self.alloc, "}\n");
        } else if (std.mem.eql(u8, cmd, "fn")) {
            const fn_name = self.next().text;
            try out.print(self.alloc, "window.{s} = async function(", .{fn_name});
            var first = true;
            while (self.peek().kind == .ident) {
                if (!first) try out.appendSlice(self.alloc, ", ");
                try out.appendSlice(self.alloc, self.next().text);
                first = false;
            }
            try out.appendSlice(self.alloc, ") {\n");
            self.skipNewlines();
            try self.parseBlock("end", null, null, tok, out);
            if (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "end")) _ = self.next();
            try out.appendSlice(self.alloc, "};\n");
        } else if (std.mem.eql(u8, cmd, "struct")) {
            const sname = self.next().text;
            try out.print(self.alloc, "window._zStruct_{s} = [", .{sname});
            var first_f = true;
            while (self.peek().kind != .newline and self.peek().kind != .eof) {
                const ft = self.next();
                if (ft.kind == .op and std.mem.eql(u8, ft.text, ",")) continue;
                if (!first_f) try out.appendSlice(self.alloc, ", ");
                try out.print(self.alloc, "\"{s}\"", .{ft.text});
                first_f = false;
            }
            try out.appendSlice(self.alloc, "];\n");
        } else if (std.mem.eql(u8, cmd, "make")) {
            const var_name = self.next().text;
            const sname = self.next().text;
            var args_list: std.ArrayList([]const u8) = .empty;
            while (self.peek().kind != .newline and self.peek().kind != .eof) {
                if (self.peek().kind == .op and std.mem.eql(u8, self.peek().text, ",")) {
                    _ = self.next();
                    continue;
                }
                try args_list.append(self.alloc, try self.parseExpr());
            }
            try out.print(self.alloc, "window.{s} = ((fields, vals) => {{ const o = {{ _type: \"{s}\" }}; fields.forEach((f, i) => o[f] = i < vals.length ? vals[i] : null); return o; }})(window._zStruct_{s} || [], [", .{ var_name, sname, sname });
            for (args_list.items, 0..) |a, idx| {
                if (idx > 0) try out.appendSlice(self.alloc, ", ");
                try out.appendSlice(self.alloc, a);
            }
            try out.appendSlice(self.alloc, "]); updateBindings();\n");
        } else if (std.mem.eql(u8, cmd, "setField")) {
            const obj_name = self.next().text;
            const field_expr = if (self.peek().kind == .ident)
                try std.fmt.allocPrint(self.alloc, "\"{s}\"", .{self.next().text})
            else
                try self.parseExpr();
            self.skipFiller();
            const val_expr = try self.parseExpr();
            try out.print(self.alloc, "{s}[{s}] = {s}; updateBindings();\n", .{ obj_name, field_expr, val_expr });
        } else if (std.mem.eql(u8, cmd, "dict")) {
            try out.print(self.alloc, "window.{s} = {{}};\n", .{self.next().text});
        } else if (std.mem.eql(u8, cmd, "setKey")) {
            const d = self.next().text;
            const k = try self.parseExpr();
            self.skipFiller();
            const v = try self.parseExpr();
            try out.print(self.alloc, "{s}[{s}] = {s};\n", .{ d, k, v });
        } else if (std.mem.eql(u8, cmd, "getKey")) {
            const out_v = self.next().text;
            self.skipFiller();
            const d = self.next().text;
            const k = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = {s}[{s}]; updateBindings();\n", .{ out_v, d, k });
        } else if (std.mem.eql(u8, cmd, "hasKey")) {
            const out_v = self.next().text;
            const d = self.next().text;
            const k = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Object.prototype.hasOwnProperty.call({s}, {s}); updateBindings();\n", .{ out_v, d, k });
        } else if (std.mem.eql(u8, cmd, "callOut")) {
            const out_v = self.next().text;
            const fn_name = self.next().text;
            try out.print(self.alloc, "window.{s} = await {s}(", .{ out_v, fn_name });
            var first = true;
            while (self.peek().kind != .newline and self.peek().kind != .eof) {
                if (!first) try out.appendSlice(self.alloc, ", ");
                try out.appendSlice(self.alloc, try self.parseExpr());
                first = false;
            }
            try out.appendSlice(self.alloc, "); updateBindings();\n");
        } else if (std.mem.eql(u8, cmd, "call")) {
            const fn_name = self.next().text;
            try out.print(self.alloc, "await {s}(", .{fn_name});
            var first = true;
            while (self.peek().kind != .newline and self.peek().kind != .eof) {
                if (!first) try out.appendSlice(self.alloc, ", ");
                try out.appendSlice(self.alloc, try self.parseExpr());
                first = false;
            }
            try out.appendSlice(self.alloc, ");\n");
        } else if (std.mem.eql(u8, cmd, "return")) {
            try out.print(self.alloc, "return {s};\n", .{try self.parseExpr()});
        } else if (std.mem.eql(u8, cmd, "heading") or std.mem.eql(u8, cmd, "subheading") or std.mem.eql(u8, cmd, "text")) {
            const expr = try self.parseExpr();
            const tag = if (std.mem.eql(u8, cmd, "heading")) "h1" else if (std.mem.eql(u8, cmd, "subheading")) "h2" else "p";
            self.counter += 1;
            const evar = try std.fmt.allocPrint(self.alloc, "_el_{d}", .{self.counter});
            try out.print(
                self.alloc,
                "const {s} = document.createElement('{s}'); {s}.textContent = String({s}); {s}.appendChild({s}); (window._zDyn = window._zDyn || []).push(() => {{ {s}.textContent = String({s}); }});\n",
                .{ evar, tag, evar, expr, tgt, evar, evar, expr },
            );
        } else if (std.mem.eql(u8, cmd, "box")) {
            try out.print(self.alloc, "{s}.insertAdjacentHTML(\"beforeend\", `<div class=\"box\">${{{s}}}</div>`);\n", .{ tgt, try self.parseExpr() });
        } else if (std.mem.eql(u8, cmd, "card") or std.mem.eql(u8, cmd, "row") or std.mem.eql(u8, cmd, "hud")) {
            self.counter += 1;
            const cvar = try std.fmt.allocPrint(self.alloc, "_c_{d}", .{self.counter});
            const cls = if (std.mem.eql(u8, cmd, "card")) "card" else if (std.mem.eql(u8, cmd, "row")) "row" else "hud";
            self.skipNewlines();
            try self.container_stack.append(self.alloc, cvar);
            try out.print(self.alloc, "const {s} = document.createElement('div'); {s}.className = '{s}'; {s}.appendChild({s});\n", .{ cvar, cvar, cls, tgt, cvar });
            try self.parseBlock("end", null, null, tok, out);
            if (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "end")) _ = self.next();
            _ = self.container_stack.pop();
        } else if (std.mem.eql(u8, cmd, "page")) {
            const pid = unquote(self.next().text);
            self.counter += 1;
            const pvar = try std.fmt.allocPrint(self.alloc, "_p_{d}", .{self.counter});
            self.skipNewlines();
            try self.container_stack.append(self.alloc, pvar);
            try out.print(self.alloc, "const {s} = document.createElement('div'); {s}.className = 'zunder-page'; {s}.id = 'page-{s}'; {s}.appendChild({s});\n", .{ pvar, pvar, pvar, pid, tgt, pvar });
            try self.parseBlock("end", null, null, tok, out);
            if (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "end")) _ = self.next();
            _ = self.container_stack.pop();
            try out.print(self.alloc, "if (window.location.hash === '#{s}' || (!window.location.hash && document.querySelectorAll('.zunder-page').length === 1)) {s}.classList.add('active');\n", .{ pid, pvar });
        } else if (std.mem.eql(u8, cmd, "navLink")) {
            const lbl = try self.parseExpr();
            const pid = try self.parseExpr();
            try out.print(self.alloc, "{s}.insertAdjacentHTML(\"beforeend\", `<a class=\"nav-link\" href=\"#${{{s}}}\" onclick=\"event.preventDefault(); window.zunderGoTo('${{{s}}}');\">${{{s}}}</a>`);\n", .{ tgt, pid, pid, lbl });
        } else if (std.mem.eql(u8, cmd, "goTo")) {
            try out.print(self.alloc, "window.zunderGoTo({s});\n", .{try self.parseExpr()});
        } else if (std.mem.eql(u8, cmd, "button")) {
            const lbl = try self.parseExpr();
            self.counter += 1;
            const bfn = try std.fmt.allocPrint(self.alloc, "_btn_{d}", .{self.counter});
            const bvar = try std.fmt.allocPrint(self.alloc, "_el_{d}", .{self.counter});
            self.skipNewlines();
            try out.print(self.alloc, "window.{s} = async function() {{\n", .{bfn});
            try self.parseBlock("end", null, null, tok, out);
            if (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "end")) _ = self.next();
            try out.print(
                self.alloc,
                "}};\nconst {s} = document.createElement('button'); {s}.textContent = String({s}); {s}.onclick = window.{s}; {s}.appendChild({s}); (window._zDyn = window._zDyn || []).push(() => {{ {s}.textContent = String({s}); }});\n",
                .{ bvar, bvar, lbl, bvar, bfn, tgt, bvar, bvar, lbl },
            );
        } else if (std.mem.eql(u8, cmd, "input")) {
            const v = self.next().text;
            const ph = try self.parseExpr();
            try out.print(self.alloc, "{s}.insertAdjacentHTML(\"beforeend\", `<input type=\"text\" placeholder=\"${{{s}}}\" oninput=\"window.{s} = this.value; updateBindings();\">`);\n", .{ tgt, ph, v });
        } else if (std.mem.eql(u8, cmd, "editor")) {
            const v = self.next().text;
            const rows = try self.parseExpr();
            const ph = try self.parseExpr();
            try self.bound_vars.put(v, {});
            if (ph.len > 0 and ph[0] != '"') try self.bound_vars.put(ph, {});
            try out.print(self.alloc, "{s}.insertAdjacentHTML(\"beforeend\", `<textarea id=\"ed-{s}\" data-ph=\"{s}\" class=\"zunder-editor\" rows=\"${{{s}}}\" placeholder=\"${{{s}}}\" spellcheck=\"false\" oninput=\"window.{s} = this.value;\">${{{s} || \"\"}}</textarea>`);\n", .{ tgt, v, ph, rows, ph, v, v });
        } else if (std.mem.eql(u8, cmd, "frame")) {
            _ = self.next();
            const hv = self.next().text;
            try self.bound_vars.put(hv, {});
            try out.print(self.alloc, "{s}.insertAdjacentHTML(\"beforeend\", `<iframe id=\"frame-{s}\" class=\"zunder-frame\"></iframe>`);\n", .{ tgt, hv });
        } else if (std.mem.eql(u8, cmd, "slider")) {
            const v = self.next().text;
            const mn = try self.parseExpr();
            const mx = try self.parseExpr();
            try out.print(self.alloc, "{s}.insertAdjacentHTML(\"beforeend\", `<input type=\"range\" min=\"${{{s}}}\" max=\"${{{s}}}\" value=\"${{{s}}}\" oninput=\"window.{s} = Number(this.value); updateBindings();\">`);\n", .{ tgt, mn, mx, v, v });
        } else if (std.mem.eql(u8, cmd, "select")) {
            const v = self.next().text;
            try self.bound_vars.put(v, {});
            var opts_html: std.ArrayList(u8) = .empty;
            while (self.peek().kind != .newline and self.peek().kind != .eof) {
                const opt_expr = try self.parseExpr();
                try opts_html.print(self.alloc, "<option value=\"${{{s}}}\">${{{s}}}</option>", .{ opt_expr, opt_expr });
            }
            try out.print(self.alloc, "{s}.insertAdjacentHTML(\"beforeend\", `<select onchange=\"window.{s} = this.value;\">{s}</select>`);\n", .{ tgt, v, opts_html.items });
        } else if (std.mem.eql(u8, cmd, "checkbox")) {
            const v = self.next().text;
            const lbl = try self.parseExpr();
            try self.bound_vars.put(v, {});
            try out.print(self.alloc, "{s}.insertAdjacentHTML(\"beforeend\", `<label style=\"display:inline-flex;align-items:center;gap:6px\"><input type=\"checkbox\" ${{{s} ? 'checked' : ''}} onchange=\"window.{s} = this.checked;\"> ${{{s}}}</label>`);\n", .{ tgt, v, v, lbl });
        } else if (std.mem.eql(u8, cmd, "image")) {
            const src_e = try self.parseExpr();
            try out.print(self.alloc, "{s}.insertAdjacentHTML(\"beforeend\", `<img src=\"${{{s}}}\" style=\"max-width:100%;border-radius:8px\">`);\n", .{ tgt, src_e });
        } else if (std.mem.eql(u8, cmd, "link")) {
            const lbl = try self.parseExpr();
            const href = try self.parseExpr();
            try out.print(self.alloc, "{s}.insertAdjacentHTML(\"beforeend\", `<a href=\"${{{s}}}\" target=\"_blank\">${{{s}}}</a>`);\n", .{ tgt, href, lbl });
        } else if (std.mem.eql(u8, cmd, "clear")) {
            try out.print(self.alloc, "{s}.innerHTML = \"\";\n", .{tgt});
        } else if (std.mem.eql(u8, cmd, "color")) {
            const col = try self.parseExpr();
            try out.print(self.alloc, "{s}.style.color = {s};\n", .{ tgt, col });
        } else if (std.mem.eql(u8, cmd, "bg")) {
            const col = try self.parseExpr();
            try out.print(self.alloc, "{s}.style.backgroundColor = {s};\n", .{ tgt, col });
        } else if (std.mem.eql(u8, cmd, "cursor")) {
            const cur = try self.parseExpr();
            try out.print(self.alloc, "{s}.style.cursor = {s};\n", .{ tgt, cur });
        } else if (std.mem.eql(u8, cmd, "canvas")) {
            const cn = self.next().text;
            const cw = try self.parseExpr();
            const ch = try self.parseExpr();
            try out.print(self.alloc, "{s}.insertAdjacentHTML(\"beforeend\", `<canvas id=\"canvas-{s}\" width=\"${{{s}}}\" height=\"${{{s}}}\"></canvas>`);\n", .{ tgt, cn, cw, ch });
        } else if (std.mem.eql(u8, cmd, "clearCanvas")) {
            const cn = self.next().text;
            try out.print(self.alloc, "{{ const _c = document.getElementById('canvas-' + (typeof {s} === 'string' ? {s} : '{s}')); if (_c) _c.getContext('2d').clearRect(0, 0, _c.width, _c.height); }}\n", .{ cn, cn, cn });
        } else if (std.mem.eql(u8, cmd, "textCanvas")) {
            const cn = self.next().text;
            const txt = try self.parseExpr();
            const x = try self.parseExpr();
            const y = try self.parseExpr();
            const sz = try self.parseExpr();
            const col = try self.parseExpr();
            try out.print(self.alloc, "{{ const _ctx = document.getElementById('canvas-' + (typeof {s} === 'string' ? {s} : '{s}')).getContext('2d'); _ctx.fillStyle = {s}; _ctx.font = `600 ${{{s}}}px -apple-system, sans-serif`; _ctx.fillText(String({s}), {s}, {s}); }}\n", .{ cn, cn, cn, col, sz, txt, x, y });
        } else if (std.mem.eql(u8, cmd, "strokeRect")) {
            const cn = self.next().text;
            const x = try self.parseExpr();
            const y = try self.parseExpr();
            const rw = try self.parseExpr();
            const rh = try self.parseExpr();
            const col = try self.parseExpr();
            const lw = try self.parseExpr();
            try out.print(self.alloc, "{{ const _ctx = document.getElementById('canvas-' + (typeof {s} === 'string' ? {s} : '{s}')).getContext('2d'); _ctx.strokeStyle = {s}; _ctx.lineWidth = Number({s}); _ctx.strokeRect({s}, {s}, {s}, {s}); }}\n", .{ cn, cn, cn, col, lw, x, y, rw, rh });
        } else if (std.mem.eql(u8, cmd, "rect")) {
            const cn = self.next().text;
            const x = try self.parseExpr();
            const y = try self.parseExpr();
            const rw = try self.parseExpr();
            const rh = try self.parseExpr();
            const col = try self.parseExpr();
            try out.print(self.alloc, "{{ const _ctx = document.getElementById('canvas-' + (typeof {s} === 'string' ? {s} : '{s}')).getContext('2d'); _ctx.fillStyle = {s}; _ctx.fillRect({s}, {s}, {s}, {s}); }}\n", .{ cn, cn, cn, col, x, y, rw, rh });
        } else if (std.mem.eql(u8, cmd, "circle")) {
            const cn = self.next().text;
            const x = try self.parseExpr();
            const y = try self.parseExpr();
            const r = try self.parseExpr();
            const col = try self.parseExpr();
            try out.print(self.alloc, "{{ const _ctx = document.getElementById('canvas-' + (typeof {s} === 'string' ? {s} : '{s}')).getContext('2d'); _ctx.fillStyle = {s}; _ctx.beginPath(); _ctx.arc({s}, {s}, {s}, 0, Math.PI * 2); _ctx.fill(); }}\n", .{ cn, cn, cn, col, x, y, r });
        } else if (std.mem.eql(u8, cmd, "line")) {
            const id = self.next().text;
            const x1 = try self.parseExpr();
            const y1 = try self.parseExpr();
            const x2 = try self.parseExpr();
            const y2 = try self.parseExpr();
            const col = try self.parseExpr();
            try out.print(self.alloc, "_ctx_{s}.strokeStyle = {s}; _ctx_{s}.lineWidth = 2; _ctx_{s}.beginPath(); _ctx_{s}.moveTo({s}, {s}); _ctx_{s}.lineTo({s}, {s}); _ctx_{s}.stroke();\n", .{ id, col, id, id, id, x1, y1, id, x2, y2, id });
        } else if (std.mem.eql(u8, cmd, "poly")) {
            const id = self.next().text;
            const x1 = try self.parseExpr();
            const y1 = try self.parseExpr();
            const x2 = try self.parseExpr();
            const y2 = try self.parseExpr();
            const x3 = try self.parseExpr();
            const y3 = try self.parseExpr();
            const col = try self.parseExpr();
            try out.print(self.alloc, "_ctx_{s}.fillStyle = {s}; _ctx_{s}.beginPath(); _ctx_{s}.moveTo({s}, {s}); _ctx_{s}.lineTo({s}, {s}); _ctx_{s}.lineTo({s}, {s}); _ctx_{s}.closePath(); _ctx_{s}.fill();\n", .{ id, col, id, id, x1, y1, id, x2, y2, id, x3, y3, id, id });
        } else if (std.mem.eql(u8, cmd, "scene")) {
            var w_expr: []const u8 = "640";
            var h_expr: []const u8 = "400";
            if (self.peek().kind != .newline and self.peek().kind != .eof) {
                w_expr = try self.parseExpr();
                h_expr = try self.parseExpr();
            }
            try out.print(self.alloc, "window._zScene = new THREE.Scene(); window._zScene.background = new THREE.Color(0x141414); window._zCam = new THREE.PerspectiveCamera(60, ({s})/({s}), 0.1, 1000); window._zCam.position.set(0, 4, 9); window._zCam.lookAt(0, 0, 0); window._zRen = new THREE.WebGLRenderer({{ antialias: true }}); window._zRen.setSize({s}, {s}); {s}.appendChild(window._zRen.domElement); window._zObjs = {{}}; window._zScene.add(new THREE.AmbientLight(0xffffff, 0.7)); function _zLoop() {{ requestAnimationFrame(_zLoop); window._zRen.render(window._zScene, window._zCam); }} _zLoop();\n", .{ w_expr, h_expr, w_expr, h_expr, tgt });
        } else if (std.mem.eql(u8, cmd, "removeObj")) {
            const name = try self.parseExpr();
            try out.print(self.alloc, "if (window._zObjs[{s}]) {{ window._zScene.remove(window._zObjs[{s}]); delete window._zObjs[{s}]; }}\n", .{ name, name, name });
        } else if (std.mem.eql(u8, cmd, "fullScene")) {
            try out.appendSlice(self.alloc, "document.body.style.cssText = 'margin:0;overflow:hidden;max-width:none;padding:0;background:#020617;';\n");
            try out.appendSlice(self.alloc, "window._zScene = new THREE.Scene(); window._zScene.background = new THREE.Color(0x020617);\n");
            try out.appendSlice(self.alloc, "window._zCam = new THREE.PerspectiveCamera(60, window.innerWidth / window.innerHeight, 0.1, 1000); window._zCam.position.set(0, 4, 9); window._zCam.lookAt(0, 0, 0);\n");
            try out.appendSlice(self.alloc, "window._zRen = new THREE.WebGLRenderer({ antialias: true }); window._zRen.setSize(window.innerWidth, window.innerHeight); document.body.appendChild(window._zRen.domElement);\n");
            try out.appendSlice(self.alloc, "window.addEventListener('resize', () => { window._zCam.aspect = window.innerWidth / window.innerHeight; window._zCam.updateProjectionMatrix(); window._zRen.setSize(window.innerWidth, window.innerHeight); });\n");
            try out.appendSlice(self.alloc, "window._zObjs = {}; window._zScene.add(new THREE.AmbientLight(0xffffff, 0.6)); const _dl = new THREE.DirectionalLight(0xffffff, 0.9); _dl.position.set(5, 10, 7); window._zScene.add(_dl);\n");
            try out.appendSlice(self.alloc, "function _zLoop() { requestAnimationFrame(_zLoop); window._zRen.render(window._zScene, window._zCam); } _zLoop();\n");
        } else if (std.mem.eql(u8, cmd, "floor")) {
            const oid = try self.parseExpr();
            const fw = try self.parseExpr();
            const fd = try self.parseExpr();
            const col = try self.parseExpr();
            try out.print(self.alloc, "{{ const _m = new THREE.Mesh(new THREE.PlaneGeometry(Number({s}), Number({s})), new THREE.MeshStandardMaterial({{ color: {s} }})); _m.rotation.x = -Math.PI / 2; window._zScene.add(_m); window._zObjs[{s}] = _m; }}\n", .{ fw, fd, col, oid });
        } else if (std.mem.eql(u8, cmd, "cube")) {
            const oid = try self.parseExpr();
            const x = try self.parseExpr();
            const y = try self.parseExpr();
            const z = try self.parseExpr();
            const sz = try self.parseExpr();
            const col = try self.parseExpr();
            try out.print(self.alloc, "{{ const _m = new THREE.Mesh(new THREE.BoxGeometry(Number({s}), Number({s}), Number({s})), new THREE.MeshStandardMaterial({{ color: {s} }})); _m.position.set(Number({s}), Number({s}), Number({s})); window._zScene.add(_m); window._zObjs[{s}] = _m; }}\n", .{ sz, sz, sz, col, x, y, z, oid });
        } else if (std.mem.eql(u8, cmd, "sphere")) {
            const oid = try self.parseExpr();
            const x = try self.parseExpr();
            const y = try self.parseExpr();
            const z = try self.parseExpr();
            const rad = try self.parseExpr();
            const col = try self.parseExpr();
            try out.print(self.alloc, "{{ const _m = new THREE.Mesh(new THREE.SphereGeometry(Number({s}), 24, 24), new THREE.MeshStandardMaterial({{ color: {s} }})); _m.position.set(Number({s}), Number({s}), Number({s})); window._zScene.add(_m); window._zObjs[{s}] = _m; }}\n", .{ rad, col, x, y, z, oid });
        } else if (std.mem.eql(u8, cmd, "pointLight")) {
            const oid = try self.parseExpr();
            const x = try self.parseExpr();
            const y = try self.parseExpr();
            const z = try self.parseExpr();
            const inten = try self.parseExpr();
            const col = try self.parseExpr();
            try out.print(self.alloc, "{{ const _l = new THREE.PointLight({s}, Number({s}), 25); _l.position.set(Number({s}), Number({s}), Number({s})); window._zScene.add(_l); window._zObjs[{s}] = _l; }}\n", .{ col, inten, x, y, z, oid });
        } else if (std.mem.eql(u8, cmd, "setPos")) {
            const oid = try self.parseExpr();
            const x = try self.parseExpr();
            const y = try self.parseExpr();
            const z = try self.parseExpr();
            try out.print(self.alloc, "if (window._zObjs[{s}]) window._zObjs[{s}].position.set(Number({s}), Number({s}), Number({s}));\n", .{ oid, oid, x, y, z });
        } else if (std.mem.eql(u8, cmd, "moveObj")) {
            const name = try self.parseExpr();
            const dx = try self.parseExpr();
            const dy = try self.parseExpr();
            const dz = try self.parseExpr();
            try out.print(self.alloc, "if (window._zObjs[{s}]) {{ window._zObjs[{s}].position.x += Number({s}); window._zObjs[{s}].position.y += Number({s}); window._zObjs[{s}].position.z += Number({s}); }}\n", .{ name, name, dx, name, dy, name, dz });
        } else if (std.mem.eql(u8, cmd, "imageCanvas")) {
            const cn = self.next().text;
            const src_e = try self.parseExpr();
            const x = try self.parseExpr();
            const y = try self.parseExpr();
            const iw = try self.parseExpr();
            const ih = try self.parseExpr();
            try out.print(self.alloc, "{{ const _img = new Image(); _img.onload = () => document.getElementById('canvas-' + (typeof {s} === 'string' ? {s} : '{s}')).getContext('2d').drawImage(_img, {s}, {s}, {s}, {s}); _img.src = {s}; }}\n", .{ cn, cn, cn, x, y, iw, ih, src_e });
        } else if (std.mem.eql(u8, cmd, "scaleObj")) {
            const oid = try self.parseExpr();
            const sx = try self.parseExpr();
            const sy = try self.parseExpr();
            const sz = try self.parseExpr();
            try out.print(self.alloc, "if (window._zObjs[{s}]) window._zObjs[{s}].scale.set(Number({s}), Number({s}), Number({s}));\n", .{ oid, oid, sx, sy, sz });
        } else if (std.mem.eql(u8, cmd, "rotateObj")) {
            const oid = try self.parseExpr();
            const rx = try self.parseExpr();
            const ry = try self.parseExpr();
            const rz = try self.parseExpr();
            try out.print(self.alloc, "if (window._zObjs[{s}]) {{ window._zObjs[{s}].rotation.x += Number({s}); window._zObjs[{s}].rotation.y += Number({s}); window._zObjs[{s}].rotation.z += Number({s}); }}\n", .{ oid, oid, rx, oid, ry, oid, rz });
        } else if (std.mem.eql(u8, cmd, "checkHit3D")) {
            const hv = self.next().text;
            const ida = try self.parseExpr();
            const idb = try self.parseExpr();
            const md = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Boolean(window._zObjs[{s}] && window._zObjs[{s}] && window._zObjs[{s}].position.distanceTo(window._zObjs[{s}].position) <= Number({s}));\n", .{ hv, ida, idb, ida, idb, md });
        } else if (std.mem.eql(u8, cmd, "setCamera")) {
            const x = try self.parseExpr();
            const y = try self.parseExpr();
            const z = try self.parseExpr();
            try out.print(self.alloc, "if (window._zCam) window._zCam.position.set(Number({s}), Number({s}), Number({s}));\n", .{ x, y, z });
        } else if (std.mem.eql(u8, cmd, "lookAt")) {
            const x = try self.parseExpr();
            const y = try self.parseExpr();
            const z = try self.parseExpr();
            try out.print(self.alloc, "if (window._zCam) window._zCam.lookAt(Number({s}), Number({s}), Number({s}));\n", .{ x, y, z });
        } else if (std.mem.eql(u8, cmd, "setColor3D")) {
            const oid = try self.parseExpr();
            const col = try self.parseExpr();
            try out.print(self.alloc, "if (window._zObjs[{s}] && window._zObjs[{s}].material) window._zObjs[{s}].material.color.set({s});\n", .{ oid, oid, oid, col });
        } else if (std.mem.eql(u8, cmd, "getPos3D")) {
            const ox = self.next().text;
            const oy = self.next().text;
            const oz = self.next().text;
            const oid = try self.parseExpr();
            try out.print(self.alloc, "if (window._zObjs[{s}]) {{ window.{s} = window._zObjs[{s}].position.x; window.{s} = window._zObjs[{s}].position.y; window.{s} = window._zObjs[{s}].position.z; updateBindings(); }}\n", .{ oid, ox, oid, oy, oid, oz, oid });
        } else if (std.mem.eql(u8, cmd, "ambientLight")) {
            const col = try self.parseExpr();
            const inten = try self.parseExpr();
            try out.print(self.alloc, "if (window._zScene) {{ if (window._zAmb) window._zScene.remove(window._zAmb); window._zAmb = new THREE.AmbientLight({s}, Number({s})); window._zScene.add(window._zAmb); }}\n", .{ col, inten });
        } else if (std.mem.eql(u8, cmd, "dirLight")) {
            const lid = try self.parseExpr();
            const x = try self.parseExpr();
            const y = try self.parseExpr();
            const z = try self.parseExpr();
            const col = try self.parseExpr();
            const inten = try self.parseExpr();
            try out.print(self.alloc, "if (window._zScene && window._zRen) {{ window._zRen.shadowMap.enabled = true; window._zRen.shadowMap.type = THREE.PCFSoftShadowMap; const _dl = new THREE.DirectionalLight({s}, Number({s})); _dl.position.set(Number({s}), Number({s}), Number({s})); _dl.castShadow = true; _dl.shadow.mapSize.set(1024, 1024); window._zScene.add(_dl); window._zObjs[{s}] = _dl; }}\n", .{ col, inten, x, y, z, lid });
        } else if (std.mem.eql(u8, cmd, "setShadow")) {
            const oid = try self.parseExpr();
            const en = try self.parseExpr();
            try out.print(self.alloc, "if (window._zObjs[{s}]) {{ const _sh = Boolean({s}); window._zObjs[{s}].castShadow = _sh; window._zObjs[{s}].receiveShadow = _sh; }}\n", .{ oid, en, oid, oid });
        } else if (std.mem.eql(u8, cmd, "setTexture3D")) {
            const oid = try self.parseExpr();
            const style = try self.parseExpr();
            const c1 = try self.parseExpr();
            const c2 = try self.parseExpr();
            try out.print(self.alloc, "if (window._zObjs[{s}] && window._zObjs[{s}].material) {{ const _cv = document.createElement('canvas'); _cv.width = 128; _cv.height = 128; const _cx = _cv.getContext('2d'); const _st = String({s}); _cx.fillStyle = String({s}); _cx.fillRect(0, 0, 128, 128); _cx.fillStyle = String({s}); if (_st === 'checker') {{ _cx.fillRect(0, 0, 64, 64); _cx.fillRect(64, 64, 64, 64); }} else if (_st === 'grid') {{ _cx.fillRect(0, 0, 128, 8); _cx.fillRect(0, 0, 8, 128); }} else if (_st === 'stripes') {{ for (let _i = 0; _i < 128; _i += 32) _cx.fillRect(_i, 0, 16, 128); }} else {{ for (let _y = 0; _y < 128; _y += 16) for (let _x = 0; _x < 128; _x += 16) if (((_x + _y) >> 4) % 2) _cx.fillRect(_x, _y, 16, 16); }} const _tx = new THREE.CanvasTexture(_cv); _tx.wrapS = _tx.wrapT = THREE.RepeatWrapping; _tx.repeat.set(4, 4); window._zObjs[{s}].material.map = _tx; window._zObjs[{s}].material.needsUpdate = true; }}\n", .{ oid, oid, style, c1, c2, oid, oid });
        } else if (std.mem.eql(u8, cmd, "setFog")) {
            const col = try self.parseExpr();
            const near = try self.parseExpr();
            const far = try self.parseExpr();
            try out.print(self.alloc, "if (window._zScene) {{ window._zScene.fog = new THREE.Fog({s}, Number({s}), Number({s})); window._zScene.background = new THREE.Color({s}); }}\n", .{ col, near, far, col });
        } else if (std.mem.eql(u8, cmd, "setSky")) {
            const top = try self.parseExpr();
            const bot = try self.parseExpr();
            try out.print(self.alloc, "if (window._zScene) {{ if (window._zSky) window._zScene.remove(window._zSky); const _sc = document.createElement('canvas'); _sc.width = 16; _sc.height = 256; const _sx = _sc.getContext('2d'); const _gr = _sx.createLinearGradient(0, 0, 0, 256); _gr.addColorStop(0, String({s})); _gr.addColorStop(1, String({s})); _sx.fillStyle = _gr; _sx.fillRect(0, 0, 16, 256); const _stx = new THREE.CanvasTexture(_sc); window._zSky = new THREE.Mesh(new THREE.SphereGeometry(240, 24, 16), new THREE.MeshBasicMaterial({{ map: _stx, side: THREE.BackSide, depthWrite: false }})); window._zScene.add(window._zSky); }}\n", .{ top, bot });
        } else if (std.mem.eql(u8, cmd, "setGlow")) {
            const oid = try self.parseExpr();
            const col = try self.parseExpr();
            const inten = try self.parseExpr();
            try out.print(self.alloc, "if (window._zObjs[{s}] && window._zObjs[{s}].material) {{ window._zObjs[{s}].material.emissive = new THREE.Color({s}); window._zObjs[{s}].material.emissiveIntensity = Number({s}); window._zObjs[{s}].material.needsUpdate = true; }}\n", .{ oid, oid, oid, col, oid, inten, oid });
        } else if (std.mem.eql(u8, cmd, "onKeyDown")) {
            const k = try self.parseExpr();
            self.skipNewlines();
            try out.print(self.alloc, "window.addEventListener('keydown', async (e) => {{ if (e.key === {s} || e.code === {s}) {{\n", .{ k, k });
            try self.parseBlock("end", null, null, tok, out);
            if (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "end")) _ = self.next();
            try out.appendSlice(self.alloc, "}});\n");
        } else if (std.mem.eql(u8, cmd, "onKeyUp")) {
            const k = try self.parseExpr();
            self.skipNewlines();
            try out.print(self.alloc, "window.addEventListener('keyup', async (e) => {{ if (e.key === {s} || e.code === {s}) {{\n", .{ k, k });
            try self.parseBlock("end", null, null, tok, out);
            if (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "end")) _ = self.next();
            try out.appendSlice(self.alloc, "}});\n");
        } else if (std.mem.eql(u8, cmd, "onClick")) {
            self.skipNewlines();
            try out.appendSlice(self.alloc, "window.addEventListener('click', async () => {\n");
            try self.parseBlock("end", null, null, tok, out);
            if (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "end")) _ = self.next();
            try out.appendSlice(self.alloc, "});\n");
        } else if (std.mem.eql(u8, cmd, "onMove")) {
            self.skipNewlines();
            try out.appendSlice(self.alloc, "window.addEventListener('mousemove', async () => {\n");
            try self.parseBlock("end", null, null, tok, out);
            if (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "end")) _ = self.next();
            try out.appendSlice(self.alloc, "});\n");
        } else if (std.mem.eql(u8, cmd, "beep")) {
            const f = try self.parseExpr();
            const d = try self.parseExpr();
            try out.print(self.alloc, "{{ window._zAC = window._zAC || new (window.AudioContext || window.webkitAudioContext)(); window._zOscs = window._zOscs || []; const _o = window._zAC.createOscillator(); const _g = window._zAC.createGain(); _o.frequency.value = Number({s}); _g.gain.value = 0.12; _o.connect(_g); _g.connect(window._zAC.destination); window._zOscs.push(_o); _o.onended = () => {{ window._zOscs = (window._zOscs || []).filter(x => x !== _o); }}; _o.start(); _o.stop(window._zAC.currentTime + Number({s})); }}\n", .{ f, d });
        } else if (std.mem.eql(u8, cmd, "buzz")) {
            const f = try self.parseExpr();
            const d = try self.parseExpr();
            try out.print(self.alloc, "{{ window._zAC = window._zAC || new (window.AudioContext || window.webkitAudioContext)(); window._zOscs = window._zOscs || []; const _now = window._zAC.currentTime; const _dur = Number({s}); const _o = window._zAC.createOscillator(); _o.type = 'square'; _o.frequency.value = Number({s}); const _lfo = window._zAC.createOscillator(); _lfo.type = 'square'; _lfo.frequency.value = 55; const _lfoG = window._zAC.createGain(); _lfoG.gain.value = 0.14; const _g = window._zAC.createGain(); _g.gain.value = 0.14; _lfo.connect(_lfoG); _lfoG.connect(_g.gain); _o.connect(_g); _g.connect(window._zAC.destination); window._zOscs.push(_o, _lfo); _o.onended = () => {{ window._zOscs = (window._zOscs || []).filter(x => x !== _o && x !== _lfo); }}; _o.start(_now); _lfo.start(_now); _o.stop(_now + _dur); _lfo.stop(_now + _dur); }}\n", .{ d, f });
        } else if (std.mem.eql(u8, cmd, "tone")) {
            const f = try self.parseExpr();
            const d = try self.parseExpr();
            const w = try self.parseExpr();
            try out.print(self.alloc, "{{ window._zAC = window._zAC || new (window.AudioContext || window.webkitAudioContext)(); window._zOscs = window._zOscs || []; const _o = window._zAC.createOscillator(); const _g = window._zAC.createGain(); _o.type = String({s}) || 'sine'; _o.frequency.value = Number({s}); _g.gain.value = 0.12; _o.connect(_g); _g.connect(window._zAC.destination); window._zOscs.push(_o); _o.onended = () => {{ window._zOscs = (window._zOscs || []).filter(x => x !== _o); }}; _o.start(); _o.stop(window._zAC.currentTime + Number({s})); }}\n", .{ w, f, d });
        } else if (std.mem.eql(u8, cmd, "spacer")) {
            const h = try self.parseExpr();
            try out.print(self.alloc, "{{ const _sp = document.createElement('div'); _sp.style.height = (Number({s}) || 12) + 'px'; {s}.appendChild(_sp); }}\n", .{ h, tgt });
        } else if (std.mem.eql(u8, cmd, "chord")) {
            const freqs = try self.parseExpr();
            const d = try self.parseExpr();
            try out.print(self.alloc, "{{ const _parts = String({s}).split(',').map(x => Number(x.trim())).filter(n => !isNaN(n) && n > 0); window._zAC = window._zAC || new (window.AudioContext || window.webkitAudioContext)(); window._zOscs = window._zOscs || []; const _ac = window._zAC; const _now = _ac.currentTime; const _dur = Math.max(0.15, Number({s})); for (const _freq of _parts) {{ const _flt = _ac.createBiquadFilter(); _flt.type = 'lowpass'; _flt.frequency.setValueAtTime(Math.min(14000, _freq * 6), _now); _flt.frequency.exponentialRampToValueAtTime(Math.max(220, _freq * 1.8), _now + _dur); _flt.connect(_ac.destination); for (const [_mult, _type, _amp] of [[1, 'triangle', 0.14], [2, 'sine', 0.05]]) {{ const _o = _ac.createOscillator(); const _g = _ac.createGain(); _o.type = _type; _o.frequency.setValueAtTime(_freq * _mult, _now); _g.gain.setValueAtTime(0.0001, _now); _g.gain.linearRampToValueAtTime(_amp, _now + 0.008); _g.gain.exponentialRampToValueAtTime(0.0001, _now + _dur); _o.connect(_g); _g.connect(_flt); window._zOscs.push(_o); _o.onended = () => {{ window._zOscs = (window._zOscs || []).filter(x => x !== _o); }}; _o.start(_now); _o.stop(_now + _dur + 0.02); }} }} }}\n", .{ freqs, d });
        } else if (std.mem.eql(u8, cmd, "piano")) {
            const f = try self.parseExpr();
            const d = try self.parseExpr();
            const vid = if (self.peek().kind != .newline and self.peek().kind != .eof) try self.parseExpr() else "null";
            try out.print(self.alloc, "{{ window._zAC = window._zAC || new (window.AudioContext || window.webkitAudioContext)(); if (window._zAC.state === 'suspended') window._zAC.resume(); window._zOscs = window._zOscs || []; window._zVoices = window._zVoices || {{}}; const _ac = window._zAC; const _now = _ac.currentTime; const _freq = Math.max(20, Number({s})); const _dur = Math.max(0.15, Number({s})); const _vid = {s}; if (_vid !== null && window._zVoices[_vid]) {{ try {{ window._zVoices[_vid].stop(); }} catch (_) {{}} delete window._zVoices[_vid]; }} const _flt = _ac.createBiquadFilter(); _flt.type = 'lowpass'; _flt.frequency.setValueAtTime(Math.min(14000, _freq * 7), _now); _flt.frequency.exponentialRampToValueAtTime(Math.max(220, _freq * 1.8), _now + Math.min(_dur, 3.0)); const _env = _ac.createGain(); _env.gain.setValueAtTime(1.0, _now); _flt.connect(_env); _env.connect(_ac.destination); const _oscs = []; const _partials = [[1, 'triangle', 0.22], [2, 'sine', 0.09], [3, 'sine', 0.04], [4, 'sine', 0.015]]; for (const [_mult, _type, _amp] of _partials) {{ const _o = _ac.createOscillator(); const _g = _ac.createGain(); _o.type = _type; _o.frequency.setValueAtTime(_freq * _mult, _now); _g.gain.setValueAtTime(0.0001, _now); _g.gain.linearRampToValueAtTime(_amp, _now + 0.008); _g.gain.exponentialRampToValueAtTime(_amp * 0.45, _now + Math.min(0.28, _dur * 0.25)); _g.gain.exponentialRampToValueAtTime(0.0001, _now + _dur); _o.connect(_g); _g.connect(_flt); _oscs.push(_o); window._zOscs.push(_o); _o.onended = () => {{ window._zOscs = (window._zOscs || []).filter(x => x !== _o); }}; _o.start(_now); _o.stop(_now + _dur + 0.04); }} if (_vid !== null) {{ window._zVoices[_vid] = {{ stop: () => {{ const _t = _ac.currentTime; _flt.frequency.setTargetAtTime(Math.max(180, _freq * 1.2), _t, 0.14); _env.gain.setTargetAtTime(0.0001, _t, 0.14); for (const _o of _oscs) {{ try {{ _o.stop(_t + 0.65); }} catch (_) {{}} }} }} }}; }} }}\n", .{ f, d, vid });
        } else if (std.mem.eql(u8, cmd, "stopVoice")) {
            const vid = try self.parseExpr();
            try out.print(self.alloc, "{{ const _vid = {s}; if (window._zVoices && window._zVoices[_vid]) {{ try {{ window._zVoices[_vid].stop(); }} catch (_) {{}} delete window._zVoices[_vid]; }} }}\n", .{vid});
        } else if (std.mem.eql(u8, cmd, "stopAudio")) {
            try out.appendSlice(self.alloc, "{ for (const _o of (window._zOscs || [])) { try { _o.stop(); } catch (_) {} } window._zOscs = []; }\n");
        } else if (std.mem.eql(u8, cmd, "onCanvasClick")) {
            const cn = self.next().text;
            const xv = self.next().text;
            const yv = self.next().text;
            self.skipNewlines();
            try out.print(self.alloc, "document.getElementById('canvas-{s}').addEventListener('click', async function(e) {{ const _r = e.target.getBoundingClientRect(); window.{s} = Math.round(e.clientX - _r.left); window.{s} = Math.round(e.clientY - _r.top);\n", .{ cn, xv, yv });
            try self.parseBlock("end", null, null, tok, out);
            if (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "end")) _ = self.next();
            try out.appendSlice(self.alloc, "});\n");
        } else if (std.mem.eql(u8, cmd, "onCanvasMove")) {
            const cn = self.next().text;
            const xv = self.next().text;
            const yv = self.next().text;
            self.skipNewlines();
            try out.print(self.alloc, "document.getElementById('canvas-{s}').addEventListener('mousemove', async function(e) {{ const _r = e.target.getBoundingClientRect(); window.{s} = Math.round(e.clientX - _r.left); window.{s} = Math.round(e.clientY - _r.top);\n", .{ cn, xv, yv });
            try self.parseBlock("end", null, null, tok, out);
            if (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "end")) _ = self.next();
            try out.appendSlice(self.alloc, "});\n");
        } else if (std.mem.eql(u8, cmd, "isKeyDown")) {
            const bv = self.next().text;
            const ke = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Boolean(window._zKeys && window._zKeys[String({s}).toLowerCase()]);\n", .{ bv, ke });
        } else if (std.mem.eql(u8, cmd, "every")) {
            const sec = try self.parseExpr();
            self.skipNewlines();
            try out.appendSlice(self.alloc, "setInterval(async function() {\n");
            try self.parseBlock("end", null, null, tok, out);
            if (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "end")) _ = self.next();
            try out.print(self.alloc, "}}, Number({s}) * 1000);\n", .{sec});
        } else if (std.mem.eql(u8, cmd, "wait")) {
            try out.print(self.alloc, "await new Promise(r => setTimeout(r, Number({s}) * 1000));\n", .{try self.parseExpr()});
        } else if (std.mem.eql(u8, cmd, "random")) {
            const v = self.next().text;
            const mn = try self.parseExpr();
            const mx = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Math.floor(Math.random() * (Number({s}) - Number({s}) + 1)) + Number({s}); updateBindings();\n", .{ v, mx, mn, mn });
        } else if (std.mem.eql(u8, cmd, "min") or std.mem.eql(u8, cmd, "max")) {
            const v = self.next().text;
            const a = try self.parseExpr();
            const b = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Math.{s}(Number({s}), Number({s})); updateBindings();\n", .{ v, cmd, a, b });
        } else if (std.mem.eql(u8, cmd, "sqrt") or std.mem.eql(u8, cmd, "sin") or std.mem.eql(u8, cmd, "cos")) {
            const v = self.next().text;
            const a = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Math.{s}(Number({s})); updateBindings();\n", .{ v, cmd, a });
        } else if (std.mem.eql(u8, cmd, "clamp")) {
            const v = self.next().text;
            const x = try self.parseExpr();
            const mn = try self.parseExpr();
            const mx = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Math.min(Math.max(Number({s}), Number({s})), Number({s})); updateBindings();\n", .{ v, x, mn, mx });
        } else if (std.mem.eql(u8, cmd, "lerp")) {
            const v = self.next().text;
            const a = try self.parseExpr();
            const b = try self.parseExpr();
            const t = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Number({s}) + (Number({s}) - Number({s})) * Number({s}); updateBindings();\n", .{ v, a, b, a, t });
        } else if (std.mem.eql(u8, cmd, "tween")) {
            const v = self.next().text;
            const goal = try self.parseExpr();
            const speed = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Number(window.{s} ?? 0) + (Number({s}) - Number(window.{s} ?? 0)) * Number({s}); updateBindings();\n", .{ v, v, goal, v, speed });
        } else if (std.mem.eql(u8, cmd, "pulse")) {
            const v = self.next().text;
            const lo = try self.parseExpr();
            const hi = try self.parseExpr();
            const spd = try self.parseExpr();
            try out.print(self.alloc, "{{ const _t = (Math.sin(performance.now() * 0.001 * Number({s})) + 1) * 0.5; window.{s} = Number({s}) + (Number({s}) - Number({s})) * _t; updateBindings(); }}\n", .{ spd, v, lo, hi, lo });
        } else if (std.mem.eql(u8, cmd, "spring")) {
            const v = self.next().text;
            const vel = self.next().text;
            const goal = try self.parseExpr();
            const stiff = try self.parseExpr();
            const damp = try self.parseExpr();
            try out.print(self.alloc, "{{ const _f = (Number({s}) - Number(window.{s} ?? 0)) * Number({s}); window.{s} = (Number(window.{s} ?? 0) + _f) * Number({s}); window.{s} = Number(window.{s} ?? 0) + window.{s}; updateBindings(); }}\n", .{ goal, v, stiff, vel, vel, damp, v, v, vel });
        } else if (std.mem.eql(u8, cmd, "shake")) {
            const v = self.next().text;
            const amt = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = (Math.random() * 2 - 1) * Number({s}); updateBindings();\n", .{ v, amt });
        } else if (std.mem.eql(u8, cmd, "save")) {
            const k = try self.parseExpr();
            const v = try self.parseExpr();
            try out.print(self.alloc, "localStorage.setItem({s}, JSON.stringify({s}));\n", .{ k, v });
        } else if (std.mem.eql(u8, cmd, "load")) {
            const k = try self.parseExpr();
            const v = self.next().text;
            try out.print(self.alloc, "{{ const _ld = localStorage.getItem({s}); if (_ld !== null) {{ window.{s} = JSON.parse(_ld); updateBindings(); }} }}\n", .{ k, v });
        } else if (std.mem.eql(u8, cmd, "copy")) {
            try out.print(self.alloc, "if (navigator.clipboard) navigator.clipboard.writeText(String({s})).catch(()=>{{}});\n", .{try self.parseExpr()});
        } else if (std.mem.eql(u8, cmd, "paste")) {
            const v = self.next().text;
            try out.print(self.alloc, "try {{ window.{s} = await navigator.clipboard.readText(); updateBindings(); }} catch(_e) {{}}\n", .{v});
        } else if (std.mem.eql(u8, cmd, "compileZunder")) {
            const sv = self.next().text;
            const ov = self.next().text;
            const pop = try self.parseExpr();
            try out.print(self.alloc, "try {{ const _r = await fetch('http://127.0.0.1:8420', {{ method: 'POST', body: JSON.stringify({{ code: {s}, popup: {s} }}) }}); const _d = await _r.json(); window.{s} = _d.html; updateBindings(); }} catch(_e) {{}}\n", .{ sv, pop, ov });
        } else if (std.mem.eql(u8, cmd, "charAt")) {
            const out_v = self.next().text;
            const s = try self.parseExpr();
            const idx = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = String({s}).charAt(Number({s})); updateBindings();\n", .{ out_v, s, idx });
        } else if (std.mem.eql(u8, cmd, "slice")) {
            const out_v = self.next().text;
            const s = try self.parseExpr();
            const a = try self.parseExpr();
            const b = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = String({s}).slice(Number({s}), Number({s})); updateBindings();\n", .{ out_v, s, a, b });
        } else if (std.mem.eql(u8, cmd, "startsWith")) {
            const out_v = self.next().text;
            const s = try self.parseExpr();
            const pfx = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = String({s}).startsWith(String({s})); updateBindings();\n", .{ out_v, s, pfx });
        } else if (std.mem.eql(u8, cmd, "indexOf")) {
            const out_v = self.next().text;
            const s = try self.parseExpr();
            const sub = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = String({s}).indexOf(String({s})); updateBindings();\n", .{ out_v, s, sub });
        } else if (std.mem.eql(u8, cmd, "charCode")) {
            const out_v = self.next().text;
            const s = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = String({s}).charCodeAt(0) || 0; updateBindings();\n", .{ out_v, s });
        } else if (std.mem.eql(u8, cmd, "appendStr")) {
            const v = self.next().text;
            self.skipFiller();
            const add_s = try self.parseExpr();
            try out.print(self.alloc, "{s} = String({s}) + String({s}); updateBindings();\n", .{ v, v, add_s });
        } else if (std.mem.eql(u8, cmd, "splitStr")) {
            const out_l = self.next().text;
            const s = try self.parseExpr();
            const sep = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = String({s}).split(String({s}));\n", .{ out_l, s, sep });
        } else if (std.mem.eql(u8, cmd, "toLower")) {
            const out_v = self.next().text;
            const s = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = String({s}).toLowerCase(); updateBindings();\n", .{ out_v, s });
        } else if (std.mem.eql(u8, cmd, "toUpper")) {
            const out_v = self.next().text;
            const s = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = String({s}).toUpperCase(); updateBindings();\n", .{ out_v, s });
        } else if (std.mem.eql(u8, cmd, "replaceStr")) {
            const out_v = self.next().text;
            const s = try self.parseExpr();
            const old_s = try self.parseExpr();
            const new_s = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = String({s}).split(String({s})).join(String({s})); updateBindings();\n", .{ out_v, s, old_s, new_s });
        } else if (std.mem.eql(u8, cmd, "contains")) {
            const out_v = self.next().text;
            const s = try self.parseExpr();
            const sub = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = String({s}).includes(String({s})); updateBindings();\n", .{ out_v, s, sub });
        } else if (std.mem.eql(u8, cmd, "joinStr")) {
            const out_v = self.next().text;
            const l = self.next().text;
            const sep = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = {s}.join(String({s})); updateBindings();\n", .{ out_v, l, sep });
        } else if (std.mem.eql(u8, cmd, "parseJson")) {
            const out_v = self.next().text;
            const js_s = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = JSON.parse(String({s})); updateBindings();\n", .{ out_v, js_s });
        } else if (std.mem.eql(u8, cmd, "toJson")) {
            const out_v = self.next().text;
            const obj_v = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = JSON.stringify({s}); updateBindings();\n", .{ out_v, obj_v });
        } else if (std.mem.eql(u8, cmd, "trimStr")) {
            const out_v = self.next().text;
            const s = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = String({s}).trim(); updateBindings();\n", .{ out_v, s });
        } else if (std.mem.eql(u8, cmd, "readFile")) {
            const out_v = self.next().text;
            const fp = try self.parseExpr();
            try out.print(self.alloc, "try {{ const _r = await fetch('http://127.0.0.1:8420/fs/read', {{ method: 'POST', body: JSON.stringify({{ path: {s} }}) }}); const _d = await _r.json(); window.{s} = _d.data || ''; updateBindings(); }} catch(_e) {{ window.{s} = ''; }}\n", .{ fp, out_v, out_v });
        } else if (std.mem.eql(u8, cmd, "writeFile")) {
            const fp = try self.parseExpr();
            const data = try self.parseExpr();
            try out.print(self.alloc, "try {{ await fetch('http://127.0.0.1:8420/fs/write', {{ method: 'POST', body: JSON.stringify({{ path: {s}, data: String({s}) }}) }}); }} catch(_e) {{}}\n", .{ fp, data });
        } else if (std.mem.eql(u8, cmd, "openFileDialog")) {
            const out_code = self.next().text;
            const out_path = self.next().text;
            try out.print(self.alloc, "if(window.webkit&&window.webkit.messageHandlers&&window.webkit.messageHandlers.zunderDialog){{const _d=await new Promise(_r=>{{window.__zunderDialogDone=_r;window.webkit.messageHandlers.zunderDialog.postMessage({{action:'open'}});}});if(_d&&_d.ok){{window.{s}=String(_d.data??'');window.{s}=String(_d.path??'');updateBindings();}}}}else{{try{{const _r=await fetch('http://127.0.0.1:8420/fs/openDialog',{{method:'POST',body:'{{}}'}});const _d=await _r.json();if(_d&&_d.ok&&typeof _d.data==='string'){{window.{s}=_d.data;window.{s}=String(_d.path??'');updateBindings();}}}}catch(_e){{}}}}\n", .{ out_code, out_path, out_code, out_path });
        } else if (std.mem.eql(u8, cmd, "saveFileDialog")) {
            const in_code = self.next().text;
            const cur_path = self.next().text;
            try out.print(self.alloc, "const _txt=String({s}??'');const _nm=String({s}||'')||'app.zndr';if(window.webkit&&window.webkit.messageHandlers&&window.webkit.messageHandlers.zunderDialog){{const _d=await new Promise(_r=>{{window.__zunderDialogDone=_r;window.webkit.messageHandlers.zunderDialog.postMessage({{action:'save',data:_txt,path:_nm}});}});if(_d&&_d.ok&&_d.path){{window.{s}=String(_d.path);updateBindings();}}}}else{{try{{const _r=await fetch('http://127.0.0.1:8420/fs/saveDialog',{{method:'POST',body:JSON.stringify({{data:_txt,path:_nm}})}});const _d=await _r.json();if(_d&&_d.ok&&_d.path){{window.{s}=String(_d.path);updateBindings();}}}}catch(_e){{}}}}\n", .{ in_code, cur_path, cur_path, cur_path });
        } else if (std.mem.eql(u8, cmd, "fileExists")) {
            const out_v = self.next().text;
            const fp = try self.parseExpr();
            try out.print(self.alloc, "try {{ const _r = await fetch('http://127.0.0.1:8420/fs/exists', {{ method: 'POST', body: JSON.stringify({{ path: {s} }}) }}); const _d = await _r.json(); window.{s} = Boolean(_d.exists); updateBindings(); }} catch(_e) {{ window.{s} = false; }}\n", .{ fp, out_v, out_v });
        } else if (std.mem.eql(u8, cmd, "getArgs")) {
            const out_l = self.next().text;
            try out.print(self.alloc, "window.{s} = window._zArgs || [];\n", .{out_l});
        } else if (std.mem.eql(u8, cmd, "execCmd")) {
            const out_v = self.next().text;
            const cmd_s = try self.parseExpr();
            try out.print(self.alloc, "try {{ const _r = await fetch('http://127.0.0.1:8420/sys/exec', {{ method: 'POST', body: JSON.stringify({{ cmd: String({s}) }}) }}); const _d = await _r.json(); window.{s} = _d.out || ''; updateBindings(); }} catch(_e) {{}}\n", .{ cmd_s, out_v });
        } else if (std.mem.eql(u8, cmd, "printLine")) {
            const msg = try self.parseExpr();
            try out.print(self.alloc, "console.log({s}); try {{ await fetch('http://127.0.0.1:8420/sys/print', {{ method: 'POST', body: JSON.stringify({{ text: String({s}) }}) }}); }} catch(_e) {{}}\n", .{ msg, msg });
        } else if (std.mem.eql(u8, cmd, "exitApp")) {
            const code_e = if (self.peek().kind != .newline and self.peek().kind != .eof) try self.parseExpr() else "0";
            try out.print(self.alloc, "try {{ await fetch('http://127.0.0.1:8420/sys/exit', {{ method: 'POST', body: JSON.stringify({{ code: Number({s}) || 0 }}) }}); }} catch(_e) {{}} window.close();\n", .{code_e});
        } else if (std.mem.eql(u8, cmd, "fetchJson")) {
            const out_v = self.next().text;
            const url_e = try self.parseExpr();
            try out.print(self.alloc, "try {{ const _fr = await fetch({s}); window.{s} = await _fr.json(); updateBindings(); }} catch(_e) {{}}\n", .{ url_e, out_v });
        } else if (std.mem.eql(u8, cmd, "openUrl")) {
            const url_e = try self.parseExpr();
            try out.print(self.alloc, "window.open({s}, '_blank');\n", .{url_e});
        } else if (std.mem.eql(u8, cmd, "onRoute")) {
            const path_e = try self.parseExpr();
            const req_v = self.next().text;
            self.skipNewlines();
            try out.print(self.alloc, "window._zRoutes = window._zRoutes || {{}}; window._zRoutes[String({s})] = async function(_payload) {{ window.{s} = _payload; window._zApiRes = {{ ok: true }};\n", .{ path_e, req_v });
            try self.parseBlock("end", null, null, tok, out);
            if (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "end")) _ = self.next();
            try out.appendSlice(self.alloc, "return window._zApiRes; };\n");
        } else if (std.mem.eql(u8, cmd, "apiReply")) {
            const res_e = try self.parseExpr();
            try out.print(self.alloc, "window._zApiRes = {s};\n", .{res_e});
        } else if (std.mem.eql(u8, cmd, "callRoute")) {
            const out_v = self.next().text;
            const path_e = try self.parseExpr();
            const pay_e = if (self.peek().kind != .newline and self.peek().kind != .eof) try self.parseExpr() else "{}";
            try out.print(self.alloc, "{{ const _rp = String({s}); if (window._zRoutes && window._zRoutes[_rp]) {{ window.{s} = await window._zRoutes[_rp]({s}); }} else {{ try {{ const _rr = await fetch('http://127.0.0.1:8420' + _rp, {{ method: 'POST', body: JSON.stringify({s}) }}); window.{s} = await _rr.json(); }} catch(_e) {{ window.{s} = {{ ok: false }}; }} }} updateBindings(); }}\n", .{ path_e, out_v, pay_e, pay_e, out_v, out_v });
        } else if (std.mem.eql(u8, cmd, "time")) {
            const out_v = self.next().text;
            try out.print(self.alloc, "window.{s} = Date.now(); updateBindings();\n", .{out_v});
        } else if (std.mem.eql(u8, cmd, "notify")) {
            const first = try self.parseExpr();
            const nxt = self.peek();
            const has_body = nxt.kind != .newline and nxt.kind != .eof and
                !(nxt.kind == .ident and (std.mem.eql(u8, nxt.text, "end") or std.mem.eql(u8, nxt.text, "else") or std.mem.eql(u8, nxt.text, "elif")));
            if (has_body) {
                const body = try self.parseExpr();
                try out.print(self.alloc, "{{ const _h = String({s}); const _b = String({s}); const _t = document.createElement('div'); _t.className = 'toast show'; _t.innerText = _h + ': ' + _b; _t.style.cssText = 'position:fixed!important;top:16px!important;right:16px!important;bottom:auto!important;left:auto!important;z-index:99999!important;display:block!important;opacity:1!important;visibility:visible!important;transform:none!important;background:#1f1f1f!important;color:#facc15!important;border:1px solid #f97316!important;border-radius:10px!important;padding:10px 14px!important;font:600 14px system-ui,sans-serif!important;box-shadow:0 8px 24px rgba(0,0,0,.45)!important'; document.body.appendChild(_t); setTimeout(() => _t.remove(), 3500); try {{ window.webkit?.messageHandlers?.zunderNotify?.postMessage({{ title: _h, body: _b }}); }} catch (_) {{}} if (window.Notification) {{ if (Notification.permission === 'granted') new Notification(_h, {{ body: _b }}); else if (Notification.permission !== 'denied') Notification.requestPermission().then(p => {{ if (p === 'granted') new Notification(_h, {{ body: _b }}); }}); }} }}\n", .{ first, body });
            } else {
                try out.print(self.alloc, "{{ const _m = String({s}); const _t = document.createElement('div'); _t.className = 'toast show'; _t.innerText = _m; _t.style.cssText = 'position:fixed!important;top:16px!important;right:16px!important;bottom:auto!important;left:auto!important;z-index:99999!important;display:block!important;opacity:1!important;visibility:visible!important;transform:none!important;background:#1f1f1f!important;color:#facc15!important;border:1px solid #f97316!important;border-radius:10px!important;padding:10px 14px!important;font:600 14px system-ui,sans-serif!important;box-shadow:0 8px 24px rgba(0,0,0,.45)!important'; document.body.appendChild(_t); setTimeout(() => _t.remove(), 3500); try {{ window.webkit?.messageHandlers?.zunderNotify?.postMessage({{ title: 'Zunder', body: _m }}); }} catch (_) {{}} if (window.Notification) {{ if (Notification.permission === 'granted') new Notification(_m); else if (Notification.permission !== 'denied') Notification.requestPermission().then(p => {{ if (p === 'granted') new Notification(_m); }}); }} }}\n", .{first});
            }
        } else if (std.mem.eql(u8, cmd, "inc")) {
            const v = self.next().text;
            try out.print(self.alloc, "window.{s} = Number(window.{s} || 0) + 1; updateBindings();\n", .{ v, v });
        } else if (std.mem.eql(u8, cmd, "dec")) {
            const v = self.next().text;
            try out.print(self.alloc, "window.{s} = Number(window.{s} || 0) - 1; updateBindings();\n", .{ v, v });
        } else if (std.mem.eql(u8, cmd, "swap")) {
            const a = self.next().text;
            const b = self.next().text;
            try out.print(self.alloc, "{{ const _tmp = window.{s}; window.{s} = window.{s}; window.{s} = _tmp; updateBindings(); }}\n", .{ a, a, b, b });
        } else if (std.mem.eql(u8, cmd, "assert")) {
            const cond = try self.parseExpr();
            const msg = if (self.peek().kind != .newline and self.peek().kind != .eof) try self.parseExpr() else "\"Assertion failed\"";
            try out.print(self.alloc, "if (!({s})) throw new Error(String({s}) + \" (line {d})\");\n", .{ cond, msg, tok.line });
        } else if (std.mem.eql(u8, cmd, "throw")) {
            const msg = if (self.peek().kind != .newline and self.peek().kind != .eof) try self.parseExpr() else "\"Error\"";
            try out.print(self.alloc, "throw new Error(String({s}));\n", .{msg});
        } else if (std.mem.eql(u8, cmd, "unreachable")) {
            const msg = if (self.peek().kind != .newline and self.peek().kind != .eof) try self.parseExpr() else "\"Reached unreachable code\"";
            try out.print(self.alloc, "throw new Error(String({s}) + \" (line {d})\");\n", .{ msg, tok.line });
        } else if (std.mem.eql(u8, cmd, "todo")) {
            const note = if (self.peek().kind != .newline and self.peek().kind != .eof) unquote(self.next().text) else "unfinished";
            std.debug.print("warning (line {d}): TODO: {s}\n", .{ tok.line, note });
            try out.print(self.alloc, "/* TODO (line {d}): {s} */\n", .{ tok.line, note });
        } else if (std.mem.eql(u8, cmd, "defer")) {
            self.skipNewlines();
            var dbody: std.ArrayList(u8) = .empty;
            try self.parseBlock("end", null, null, tok, &dbody);
            if (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "end")) _ = self.next();
            try out.print(self.alloc, "(window.__zunderDefers = window.__zunderDefers || []).push(async () => {{\n{s}}});\n", .{dbody.items});
        } else if (std.mem.eql(u8, cmd, "bench")) {
            const label = if (self.peek().kind != .newline and self.peek().kind != .eof) try self.parseExpr() else "\"bench\"";
            self.skipNewlines();
            self.counter += 1;
            const bid = self.counter;
            try out.print(self.alloc, "{{ const _bStart{d} = performance.now(); const _bLabel{d} = {s};\n", .{ bid, bid, label });
            try self.parseBlock("end", null, null, tok, out);
            if (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "end")) _ = self.next();
            try out.print(self.alloc, "console.log(`[bench] ${{_bLabel{d}}}: ${{(performance.now() - _bStart{d}).toFixed(3)}}ms`); }}\n", .{ bid, bid });
        } else if (std.mem.eql(u8, cmd, "match")) {
            const subj = try self.parseExpr();
            self.skipNewlines();
            self.counter += 1;
            const mid = self.counter;
            try out.print(self.alloc, "{{ const _m{d} = ({s});\n", .{ mid, subj });
            var first_case = true;
            while (self.peek().kind != .eof) {
                self.skipNewlines();
                if (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "end")) {
                    _ = self.next();
                    break;
                } else if (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "case")) {
                    _ = self.next();
                    const pat = try self.parseExpr();
                    self.skipNewlines();
                    if (first_case) {
                        try out.print(self.alloc, "if (_m{d} === ({s})) {{\n", .{ mid, pat });
                        first_case = false;
                    } else {
                        try out.print(self.alloc, "}} else if (_m{d} === ({s})) {{\n", .{ mid, pat });
                    }
                    try self.parseBlock("case", "default", "end", tok, out);
                } else if (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "default")) {
                    _ = self.next();
                    self.skipNewlines();
                    if (first_case) {
                        try out.appendSlice(self.alloc, "{\n");
                        first_case = false;
                    } else {
                        try out.appendSlice(self.alloc, "} else {\n");
                    }
                    try self.parseBlock("end", null, null, tok, out);
                } else {
                    return self.fail(self.peek(), "Expected 'case', 'default', or 'end' inside 'match'", "Start branches with `case <value>` or `default`.");
                }
            }
            if (!first_case) try out.appendSlice(self.alloc, "}\n");
            try out.appendSlice(self.alloc, "}\n");
        } else if (std.mem.eql(u8, cmd, "range")) {
            const ivar = self.next().text;
            const start_e = try self.parseExpr();
            const end_e = try self.parseExpr();
            const step_e = if (self.peek().kind != .newline and self.peek().kind != .eof) try self.parseExpr() else "1";
            self.skipNewlines();
            self.counter += 1;
            const rid = self.counter;
            try out.print(self.alloc, "{{ const _rEnd{d} = Number({s}), _rStep{d} = Number({s}) || 1; for (let _rv{d} = Number({s}); _rStep{d} > 0 ? _rv{d} <= _rEnd{d} : _rv{d} >= _rEnd{d}; _rv{d} += _rStep{d}) {{ window.{s} = _rv{d};\n", .{ rid, end_e, rid, step_e, rid, start_e, rid, rid, rid, rid, rid, rid, rid, ivar, rid });
            try self.parseBlock("end", null, null, tok, out);
            if (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "end")) _ = self.next();
            try out.appendSlice(self.alloc, "} updateBindings(); }\n");
        } else if (std.mem.eql(u8, cmd, "set")) {
            const sname = self.next().text;
            try out.print(self.alloc, "window.{s} = new Set(); updateBindings();\n", .{sname});
        } else if (std.mem.eql(u8, cmd, "addSet")) {
            const sname = self.next().text;
            const val = try self.parseExpr();
            try out.print(self.alloc, "window.{s}.add({s}); updateBindings();\n", .{ sname, val });
        } else if (std.mem.eql(u8, cmd, "hasSet")) {
            const out_v = self.next().text;
            const sname = self.next().text;
            const val = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = window.{s}.has({s}); updateBindings();\n", .{ out_v, sname, val });
        } else if (std.mem.eql(u8, cmd, "delSet")) {
            const sname = self.next().text;
            const val = try self.parseExpr();
            try out.print(self.alloc, "window.{s}.delete({s}); updateBindings();\n", .{ sname, val });
        } else if (std.mem.eql(u8, cmd, "bitAnd")) {
            const out_v = self.next().text;
            const a = try self.parseExpr();
            const b = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = (({s}) | 0) & (({s}) | 0); updateBindings();\n", .{ out_v, a, b });
        } else if (std.mem.eql(u8, cmd, "bitOr")) {
            const out_v = self.next().text;
            const a = try self.parseExpr();
            const b = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = (({s}) | 0) | (({s}) | 0); updateBindings();\n", .{ out_v, a, b });
        } else if (std.mem.eql(u8, cmd, "bitXor")) {
            const out_v = self.next().text;
            const a = try self.parseExpr();
            const b = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = (({s}) | 0) ^ (({s}) | 0); updateBindings();\n", .{ out_v, a, b });
        } else if (std.mem.eql(u8, cmd, "bitNot")) {
            const out_v = self.next().text;
            const a = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = ~(({s}) | 0); updateBindings();\n", .{ out_v, a });
        } else if (std.mem.eql(u8, cmd, "shl")) {
            const out_v = self.next().text;
            const a = try self.parseExpr();
            const b = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = (({s}) | 0) << (({s}) | 0); updateBindings();\n", .{ out_v, a, b });
        } else if (std.mem.eql(u8, cmd, "shr")) {
            const out_v = self.next().text;
            const a = try self.parseExpr();
            const b = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = (({s}) | 0) >> (({s}) | 0); updateBindings();\n", .{ out_v, a, b });
        } else if (std.mem.eql(u8, cmd, "sleep")) {
            const ms = try self.parseExpr();
            try out.print(self.alloc, "await new Promise(r => setTimeout(r, Number({s})));\n", .{ms});
        } else if (std.mem.eql(u8, cmd, "clone")) {
            const out_v = self.next().text;
            const src_e = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = JSON.parse(JSON.stringify({s})); updateBindings();\n", .{ out_v, src_e });
        } else if (std.mem.eql(u8, cmd, "keys")) {
            const out_v = self.next().text;
            const d = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Object.keys({s} || {{}}); updateBindings();\n", .{ out_v, d });
        } else if (std.mem.eql(u8, cmd, "values")) {
            const out_v = self.next().text;
            const d = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Object.values({s} || {{}}); updateBindings();\n", .{ out_v, d });
        } else if (std.mem.eql(u8, cmd, "delKey")) {
            const d = self.next().text;
            const k = try self.parseExpr();
            try out.print(self.alloc, "if (window.{s}) delete window.{s}[String({s})]; updateBindings();\n", .{ d, d, k });
        } else if (std.mem.eql(u8, cmd, "mergeDict")) {
            const dst = self.next().text;
            const src_e = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Object.assign({{}}, window.{s} || {{}}, {s} || {{}}); updateBindings();\n", .{ dst, dst, src_e });
        } else if (std.mem.eql(u8, cmd, "sliceList")) {
            const out_v = self.next().text;
            const lst = try self.parseExpr();
            const a = try self.parseExpr();
            const b = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = ({s} || []).slice(Number({s}), Number({s})); updateBindings();\n", .{ out_v, lst, a, b });
        } else if (std.mem.eql(u8, cmd, "indexOfItem")) {
            const out_v = self.next().text;
            const lst = try self.parseExpr();
            const item = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = ({s} || []).indexOf({s}); updateBindings();\n", .{ out_v, lst, item });
        } else if (std.mem.eql(u8, cmd, "joinList")) {
            const out_v = self.next().text;
            const lst = try self.parseExpr();
            const sep = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = ({s} || []).join(String({s})); updateBindings();\n", .{ out_v, lst, sep });
        } else if (std.mem.eql(u8, cmd, "sumList")) {
            const out_v = self.next().text;
            const lst = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = ({s} || []).reduce((a, b) => Number(a) + Number(b), 0); updateBindings();\n", .{ out_v, lst });
        } else if (std.mem.eql(u8, cmd, "avgList")) {
            const out_v = self.next().text;
            const lst = try self.parseExpr();
            try out.print(self.alloc, "{{ const _l = {s} || []; window.{s} = _l.length ? _l.reduce((a, b) => Number(a) + Number(b), 0) / _l.length : 0; updateBindings(); }}\n", .{ lst, out_v });
        } else if (std.mem.eql(u8, cmd, "minList")) {
            const out_v = self.next().text;
            const lst = try self.parseExpr();
            try out.print(self.alloc, "{{ const _l = ({s} || []).map(Number); window.{s} = _l.length ? Math.min(..._l) : 0; updateBindings(); }}\n", .{ lst, out_v });
        } else if (std.mem.eql(u8, cmd, "maxList")) {
            const out_v = self.next().text;
            const lst = try self.parseExpr();
            try out.print(self.alloc, "{{ const _l = ({s} || []).map(Number); window.{s} = _l.length ? Math.max(..._l) : 0; updateBindings(); }}\n", .{ lst, out_v });
        } else if (std.mem.eql(u8, cmd, "shuffleList")) {
            const lst = self.next().text;
            try out.print(self.alloc, "for (let _i = (window.{s} || []).length - 1; _i > 0; _i--) {{ const _j = Math.floor(Math.random() * (_i + 1)); [window.{s}[_i], window.{s}[_j]] = [window.{s}[_j], window.{s}[_i]]; }} updateBindings();\n", .{ lst, lst, lst, lst, lst });
        } else if (std.mem.eql(u8, cmd, "uniqueList")) {
            const out_v = self.next().text;
            const lst = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Array.from(new Set({s} || [])); updateBindings();\n", .{ out_v, lst });
        } else if (std.mem.eql(u8, cmd, "countItem")) {
            const out_v = self.next().text;
            const lst = try self.parseExpr();
            const val = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = ({s} || []).filter(x => x === {s}).length; updateBindings();\n", .{ out_v, lst, val });
        } else if (std.mem.eql(u8, cmd, "fillList")) {
            const out_v = self.next().text;
            const n = try self.parseExpr();
            const val = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Array(Math.max(0, Number({s}))).fill({s}); updateBindings();\n", .{ out_v, n, val });
        } else if (std.mem.eql(u8, cmd, "rangeList")) {
            const out_v = self.next().text;
            const a = try self.parseExpr();
            const b = try self.parseExpr();
            try out.print(self.alloc, "{{ const _s = Number({s}), _e = Number({s}), _r = []; for (let _i = _s; _i < _e; _i++) _r.push(_i); window.{s} = _r; updateBindings(); }}\n", .{ a, b, out_v });
        } else if (std.mem.eql(u8, cmd, "isNumber")) {
            const out_v = self.next().text;
            const x = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = typeof ({s}) === 'number' && !Number.isNaN({s}); updateBindings();\n", .{ out_v, x, x });
        } else if (std.mem.eql(u8, cmd, "isString")) {
            const out_v = self.next().text;
            const x = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = typeof ({s}) === 'string'; updateBindings();\n", .{ out_v, x });
        } else if (std.mem.eql(u8, cmd, "isList")) {
            const out_v = self.next().text;
            const x = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Array.isArray({s}); updateBindings();\n", .{ out_v, x });
        } else if (std.mem.eql(u8, cmd, "isDict")) {
            const out_v = self.next().text;
            const x = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = typeof ({s}) === 'object' && ({s}) !== null && !Array.isArray({s}); updateBindings();\n", .{ out_v, x, x, x });
        } else if (std.mem.eql(u8, cmd, "isBool")) {
            const out_v = self.next().text;
            const x = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = typeof ({s}) === 'boolean'; updateBindings();\n", .{ out_v, x });
        } else if (std.mem.eql(u8, cmd, "isEmpty")) {
            const out_v = self.next().text;
            const x = try self.parseExpr();
            try out.print(self.alloc, "{{ const _v = {s}; window.{s} = _v == null || _v === '' || (Array.isArray(_v) && _v.length === 0) || (typeof _v === 'object' && Object.keys(_v).length === 0); updateBindings(); }}\n", .{ x, out_v });
        } else if (std.mem.eql(u8, cmd, "coalesce")) {
            const out_v = self.next().text;
            const a = try self.parseExpr();
            const b = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = ({s} !== null && {s} !== undefined && {s} !== '') ? {s} : {s}; updateBindings();\n", .{ out_v, a, a, a, a, b });
        } else if (std.mem.eql(u8, cmd, "clampNum")) {
            const v = self.next().text;
            const x = try self.parseExpr();
            const mn = try self.parseExpr();
            const mx = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Math.min(Math.max(Number({s}), Number({s})), Number({s})); updateBindings();\n", .{ v, x, mn, mx });
        } else if (std.mem.eql(u8, cmd, "lerpNum")) {
            const v = self.next().text;
            const a = try self.parseExpr();
            const b = try self.parseExpr();
            const t = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Number({s}) + (Number({s}) - Number({s})) * Number({s}); updateBindings();\n", .{ v, a, b, a, t });
        } else if (std.mem.eql(u8, cmd, "invLerp")) {
            const v = self.next().text;
            const a = try self.parseExpr();
            const b = try self.parseExpr();
            const val = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = (Number({s}) - Number({s})) / ((Number({s}) - Number({s})) || 1); updateBindings();\n", .{ v, val, a, b, a });
        } else if (std.mem.eql(u8, cmd, "remap")) {
            const v = self.next().text;
            const val = try self.parseExpr();
            const in_min = try self.parseExpr();
            const in_max = try self.parseExpr();
            const o1 = try self.parseExpr();
            const o2 = try self.parseExpr();
            try out.print(self.alloc, "{{ const _t = (Number({s}) - Number({s})) / ((Number({s}) - Number({s})) || 1); window.{s} = Number({s}) + (Number({s}) - Number({s})) * _t; updateBindings(); }}\n", .{ val, in_min, in_max, in_min, v, o1, o2, o1 });
        } else if (std.mem.eql(u8, cmd, "sign") or std.mem.eql(u8, cmd, "log") or std.mem.eql(u8, cmd, "log10") or std.mem.eql(u8, cmd, "log2") or std.mem.eql(u8, cmd, "exp") or std.mem.eql(u8, cmd, "asin") or std.mem.eql(u8, cmd, "acos") or std.mem.eql(u8, cmd, "atan") or std.mem.eql(u8, cmd, "sinh") or std.mem.eql(u8, cmd, "cosh") or std.mem.eql(u8, cmd, "tanh")) {
            const v = self.next().text;
            const a = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Math.{s}(Number({s})); updateBindings();\n", .{ v, cmd, a });
        } else if (std.mem.eql(u8, cmd, "hypot")) {
            const v = self.next().text;
            const a = try self.parseExpr();
            const b = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Math.hypot(Number({s}), Number({s})); updateBindings();\n", .{ v, a, b });
        } else if (std.mem.eql(u8, cmd, "dist2D")) {
            const v = self.next().text;
            const x1 = try self.parseExpr();
            const y1 = try self.parseExpr();
            const x2 = try self.parseExpr();
            const y2 = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Math.hypot(Number({s}) - Number({s}), Number({s}) - Number({s})); updateBindings();\n", .{ v, x2, x1, y2, y1 });
        } else if (std.mem.eql(u8, cmd, "dist3D")) {
            const v = self.next().text;
            const x1 = try self.parseExpr();
            const y1 = try self.parseExpr();
            const z1 = try self.parseExpr();
            const x2 = try self.parseExpr();
            const y2 = try self.parseExpr();
            const z2 = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Math.hypot(Number({s}) - Number({s}), Number({s}) - Number({s}), Number({s}) - Number({s})); updateBindings();\n", .{ v, x2, x1, y2, y1, z2, z1 });
        } else if (std.mem.eql(u8, cmd, "angle2D")) {
            const v = self.next().text;
            const x1 = try self.parseExpr();
            const y1 = try self.parseExpr();
            const x2 = try self.parseExpr();
            const y2 = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Math.atan2(Number({s}) - Number({s}), Number({s}) - Number({s})); updateBindings();\n", .{ v, y2, y1, x2, x1 });
        } else if (std.mem.eql(u8, cmd, "degToRad")) {
            const v = self.next().text;
            const d = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Number({s}) * Math.PI / 180; updateBindings();\n", .{ v, d });
        } else if (std.mem.eql(u8, cmd, "radToDeg")) {
            const v = self.next().text;
            const r = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Number({s}) * 180 / Math.PI; updateBindings();\n", .{ v, r });
        } else if (std.mem.eql(u8, cmd, "gcd")) {
            const v = self.next().text;
            const a = try self.parseExpr();
            const b = try self.parseExpr();
            try out.print(self.alloc, "{{ let _x = Math.abs(Math.floor(Number({s}))), _y = Math.abs(Math.floor(Number({s}))); while (_y) {{ const _t = _y; _y = _x % _y; _x = _t; }} window.{s} = _x; updateBindings(); }}\n", .{ a, b, v });
        } else if (std.mem.eql(u8, cmd, "lcm")) {
            const v = self.next().text;
            const a = try self.parseExpr();
            const b = try self.parseExpr();
            try out.print(self.alloc, "{{ let _a = Math.abs(Math.floor(Number({s}))), _b = Math.abs(Math.floor(Number({s}))), _x = _a, _y = _b; while (_y) {{ const _t = _y; _y = _x % _y; _x = _t; }} window.{s} = _x ? (_a * _b) / _x : 0; updateBindings(); }}\n", .{ a, b, v });
        } else if (std.mem.eql(u8, cmd, "factorial")) {
            const v = self.next().text;
            const n = try self.parseExpr();
            try out.print(self.alloc, "{{ let _n = Math.floor(Number({s})), _r = 1; for (let _i = 2; _i <= _n; _i++) _r *= _i; window.{s} = _r; updateBindings(); }}\n", .{ n, v });
        } else if (std.mem.eql(u8, cmd, "isPrime")) {
            const v = self.next().text;
            const n = try self.parseExpr();
            try out.print(self.alloc, "{{ const _n = Math.floor(Number({s})); let _p = _n > 1; for (let _i = 2; _i * _i <= _n; _i++) if (_n % _i === 0) {{ _p = false; break; }} window.{s} = _p; updateBindings(); }}\n", .{ n, v });
        } else if (std.mem.eql(u8, cmd, "randomInt")) {
            const v = self.next().text;
            const mn = try self.parseExpr();
            const mx = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Math.floor(Math.random() * (Number({s}) - Number({s}) + 1)) + Number({s}); updateBindings();\n", .{ v, mx, mn, mn });
        } else if (std.mem.eql(u8, cmd, "randomFloat")) {
            const v = self.next().text;
            const mn = try self.parseExpr();
            const mx = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Math.random() * (Number({s}) - Number({s})) + Number({s}); updateBindings();\n", .{ v, mx, mn, mn });
        } else if (std.mem.eql(u8, cmd, "cToF")) {
            const v = self.next().text;
            const c = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Number({s}) * 1.8 + 32; updateBindings();\n", .{ v, c });
        } else if (std.mem.eql(u8, cmd, "fToC")) {
            const v = self.next().text;
            const f = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = (Number({s}) - 32) / 1.8; updateBindings();\n", .{ v, f });
        } else if (std.mem.eql(u8, cmd, "kmToMi")) {
            const v = self.next().text;
            const km = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Number({s}) * 0.621371; updateBindings();\n", .{ v, km });
        } else if (std.mem.eql(u8, cmd, "miToKm")) {
            const v = self.next().text;
            const mi = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Number({s}) / 0.621371; updateBindings();\n", .{ v, mi });
        } else if (std.mem.eql(u8, cmd, "kgToLb")) {
            const v = self.next().text;
            const kg = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Number({s}) * 2.20462; updateBindings();\n", .{ v, kg });
        } else if (std.mem.eql(u8, cmd, "lbToKg")) {
            const v = self.next().text;
            const lb = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Number({s}) / 2.20462; updateBindings();\n", .{ v, lb });
        } else if (std.mem.eql(u8, cmd, "easeInQuad")) {
            const v = self.next().text;
            const t = try self.parseExpr();
            try out.print(self.alloc, "{{ const _t = Number({s}); window.{s} = _t * _t; updateBindings(); }}\n", .{ t, v });
        } else if (std.mem.eql(u8, cmd, "easeOutQuad")) {
            const v = self.next().text;
            const t = try self.parseExpr();
            try out.print(self.alloc, "{{ const _t = Number({s}); window.{s} = _t * (2 - _t); updateBindings(); }}\n", .{ t, v });
        } else if (std.mem.eql(u8, cmd, "easeInQuadQuad")) {
            const v = self.next().text;
            const t = try self.parseExpr();
            try out.print(self.alloc, "{{ const _t = Number({s}); window.{s} = _t < 0.5 ? 2 * _t * _t : -1 + (4 - 2 * _t) * _t; updateBindings(); }}\n", .{ t, v });
        } else if (std.mem.eql(u8, cmd, "easeInCubic")) {
            const v = self.next().text;
            const t = try self.parseExpr();
            try out.print(self.alloc, "{{ const _t = Number({s}); window.{s} = _t * _t * _t; updateBindings(); }}\n", .{ t, v });
        } else if (std.mem.eql(u8, cmd, "easeOutCubic")) {
            const v = self.next().text;
            const t = try self.parseExpr();
            try out.print(self.alloc, "{{ const _t = Number({s}) - 1; window.{s} = _t * _t * _t + 1; updateBindings(); }}\n", .{ t, v });
        } else if (std.mem.eql(u8, cmd, "easeInQuadCubic")) {
            const v = self.next().text;
            const t = try self.parseExpr();
            try out.print(self.alloc, "{{ const _t = Number({s}); window.{s} = _t < 0.5 ? 4 * _t * _t * _t : (_t - 1) * (2 * _t - 2) * (2 * _t - 2) + 1; updateBindings(); }}\n", .{ t, v });
        } else if (std.mem.eql(u8, cmd, "easeInElastic")) {
            const v = self.next().text;
            const t = try self.parseExpr();
            try out.print(self.alloc, "{{ const _t = Number({s}); window.{s} = _t === 0 ? 0 : _t === 1 ? 1 : -Math.pow(2, 10 * _t - 10) * Math.sin((_t * 10 - 10.75) * (2 * Math.PI / 3)); updateBindings(); }}\n", .{ t, v });
        } else if (std.mem.eql(u8, cmd, "easeOutElastic")) {
            const v = self.next().text;
            const t = try self.parseExpr();
            try out.print(self.alloc, "{{ const _t = Number({s}); window.{s} = _t === 0 ? 0 : _t === 1 ? 1 : Math.pow(2, -10 * _t) * Math.sin((_t * 10 - 0.75) * (2 * Math.PI / 3)) + 1; updateBindings(); }}\n", .{ t, v });
        } else if (std.mem.eql(u8, cmd, "easeOutBounce")) {
            const v = self.next().text;
            const t = try self.parseExpr();
            try out.print(self.alloc, "{{ let _t = Number({s}); const n1 = 7.5625, d1 = 2.75; window.{s} = _t < 1/d1 ? n1*_t*_t : _t < 2/d1 ? n1*(_t-=1.5/d1)*_t+0.75 : _t < 2.5/d1 ? n1*(_t-=2.25/d1)*_t+0.9375 : n1*(_t-=2.625/d1)*_t+0.984375; updateBindings(); }}\n", .{ t, v });
        } else if (std.mem.eql(u8, cmd, "smoothstep")) {
            const v = self.next().text;
            const e0 = try self.parseExpr();
            const e1 = try self.parseExpr();
            const x = try self.parseExpr();
            try out.print(self.alloc, "{{ const _t = Math.min(Math.max((Number({s}) - Number({s})) / ((Number({s}) - Number({s})) || 1), 0), 1); window.{s} = _t * _t * (3 - 2 * _t); updateBindings(); }}\n", .{ x, e0, e1, e0, v });
        } else if (std.mem.eql(u8, cmd, "smootherstep")) {
            const v = self.next().text;
            const e0 = try self.parseExpr();
            const e1 = try self.parseExpr();
            const x = try self.parseExpr();
            try out.print(self.alloc, "{{ const _t = Math.min(Math.max((Number({s}) - Number({s})) / ((Number({s}) - Number({s})) || 1), 0), 1); window.{s} = _t * _t * _t * (_t * (_t * 6 - 15) + 10); updateBindings(); }}\n", .{ x, e0, e1, e0, v });
        } else if (std.mem.eql(u8, cmd, "moveTowards")) {
            const v = self.next().text;
            const cur = try self.parseExpr();
            const tgt_e = try self.parseExpr();
            const step = try self.parseExpr();
            try out.print(self.alloc, "{{ const _c = Number({s}), _g = Number({s}), _d = Number({s}); window.{s} = Math.abs(_g - _c) <= _d ? _g : _c + Math.sign(_g - _c) * _d; updateBindings(); }}\n", .{ cur, tgt_e, step, v });
        } else if (std.mem.eql(u8, cmd, "damp")) {
            const v = self.next().text;
            const a = try self.parseExpr();
            const b = try self.parseExpr();
            const lam = try self.parseExpr();
            const dt = try self.parseExpr();
            try out.print(self.alloc, "{{ const _f = 1 - Math.exp(-Number({s}) * Number({s})); window.{s} = Number({s}) + (Number({s}) - Number({s})) * _f; updateBindings(); }}\n", .{ lam, dt, v, a, b, a });
        } else if (std.mem.eql(u8, cmd, "wave")) {
            const v = self.next().text;
            const t = try self.parseExpr();
            const amp = try self.parseExpr();
            const freq = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Math.sin(Number({s}) * Number({s}) * Math.PI * 2) * Number({s}); updateBindings();\n", .{ v, t, freq, amp });
        } else if (std.mem.eql(u8, cmd, "pingPong")) {
            const v = self.next().text;
            const t = try self.parseExpr();
            const len_e = try self.parseExpr();
            try out.print(self.alloc, "{{ const _l = Number({s}) || 1, _m = ((Number({s}) % (_l * 2)) + (_l * 2)) % (_l * 2); window.{s} = _l - Math.abs(_m - _l); updateBindings(); }}\n", .{ len_e, t, v });
        } else if (std.mem.eql(u8, cmd, "playFreq")) {
            const f = try self.parseExpr();
            const d = try self.parseExpr();
            try out.print(self.alloc, "{{ window._zAC = window._zAC || new (window.AudioContext || window.webkitAudioContext)(); const _o = window._zAC.createOscillator(), _g = window._zAC.createGain(); _o.frequency.value = Number({s}); _g.gain.value = window._zVol ?? 0.14; _o.connect(_g); _g.connect(window._zAC.destination); _o.start(); _o.stop(window._zAC.currentTime + Number({s})); }}\n", .{ f, d });
        } else if (std.mem.eql(u8, cmd, "sweep")) {
            const f1 = try self.parseExpr();
            const f2 = try self.parseExpr();
            const d = try self.parseExpr();
            try out.print(self.alloc, "{{ window._zAC = window._zAC || new (window.AudioContext || window.webkitAudioContext)(); const _now = window._zAC.currentTime, _dur = Number({s}), _o = window._zAC.createOscillator(), _g = window._zAC.createGain(); _o.frequency.setValueAtTime(Number({s}), _now); _o.frequency.exponentialRampToValueAtTime(Math.max(20, Number({s})), _now + _dur); _g.gain.value = window._zVol ?? 0.14; _o.connect(_g); _g.connect(window._zAC.destination); _o.start(_now); _o.stop(_now + _dur); }}\n", .{ d, f1, f2 });
        } else if (std.mem.eql(u8, cmd, "noise")) {
            const d = try self.parseExpr();
            try out.print(self.alloc, "{{ window._zAC = window._zAC || new (window.AudioContext || window.webkitAudioContext)(); const _dur = Number({s}), _sr = window._zAC.sampleRate, _buf = window._zAC.createBuffer(1, _sr * _dur, _sr), _ch = _buf.getChannelData(0); for (let _i = 0; _i < _ch.length; _i++) _ch[_i] = Math.random() * 2 - 1; const _src = window._zAC.createBufferSource(), _g = window._zAC.createGain(); _src.buffer = _buf; _g.gain.value = window._zVol ?? 0.14; _src.connect(_g); _g.connect(window._zAC.destination); _src.start(); }}\n", .{d});
        } else if (std.mem.eql(u8, cmd, "kick")) {
            try out.appendSlice(self.alloc, "{ window._zAC = window._zAC || new (window.AudioContext || window.webkitAudioContext)(); const _t = window._zAC.currentTime, _o = window._zAC.createOscillator(), _g = window._zAC.createGain(); _o.frequency.setValueAtTime(150, _t); _o.frequency.exponentialRampToValueAtTime(35, _t + 0.18); _g.gain.setValueAtTime(window._zVol ?? 0.25, _t); _g.gain.exponentialRampToValueAtTime(0.001, _t + 0.2); _o.connect(_g); _g.connect(window._zAC.destination); _o.start(_t); _o.stop(_t + 0.2); }\n");
        } else if (std.mem.eql(u8, cmd, "snare")) {
            try out.appendSlice(self.alloc, "{ window._zAC = window._zAC || new (window.AudioContext || window.webkitAudioContext)(); const _t = window._zAC.currentTime, _sr = window._zAC.sampleRate, _b = window._zAC.createBuffer(1, _sr * 0.15, _sr), _d = _b.getChannelData(0); for (let _i = 0; _i < _d.length; _i++) _d[_i] = Math.random() * 2 - 1; const _s = window._zAC.createBufferSource(), _g = window._zAC.createGain(); _s.buffer = _b; _g.gain.setValueAtTime(window._zVol ?? 0.18, _t); _g.gain.exponentialRampToValueAtTime(0.001, _t + 0.15); _s.connect(_g); _g.connect(window._zAC.destination); _s.start(_t); }\n");
        } else if (std.mem.eql(u8, cmd, "clap")) {
            try out.appendSlice(self.alloc, "window.__zNoise && window.__zNoise(0.09);\n");
        } else if (std.mem.eql(u8, cmd, "tom")) {
            try out.appendSlice(self.alloc, "window.__zTone && window.__zTone(110, 0.14, 'sine');\n");
        } else if (std.mem.eql(u8, cmd, "rim")) {
            try out.appendSlice(self.alloc, "window.__zTone && window.__zTone(820, 0.04, 'triangle');\n");
        } else if (std.mem.eql(u8, cmd, "audioTime")) {
            const dst = self.next().text;
            try out.print(self.alloc, "let {s} = (window.__zAudioCtx ? window.__zAudioCtx.currentTime : (performance.now() / 1000));\n", .{dst});
        } else if (std.mem.eql(u8, cmd, "assertTrue")) {
            const cond = try self.parseExpr();
            try out.print(self.alloc, "if (!({s})) throw new Error('Assertion failed on line {d}');\n", .{ cond, tok.line });
        } else if (std.mem.eql(u8, cmd, "assertEq")) {
            const lhs = try self.parseExpr();
            const rhs = try self.parseExpr();
            try out.print(self.alloc, "if (({s}) !== ({s})) throw new Error('assertEq failed on line {d}: ' + ({s}) + ' !== ' + ({s}));\n", .{ lhs, rhs, tok.line, lhs, rhs });
        } else if (std.mem.eql(u8, cmd, "hihat")) {
            try out.appendSlice(self.alloc, "{ window._zAC = window._zAC || new (window.AudioContext || window.webkitAudioContext)(); const _t = window._zAC.currentTime, _sr = window._zAC.sampleRate, _b = window._zAC.createBuffer(1, _sr * 0.05, _sr), _d = _b.getChannelData(0); for (let _i = 0; _i < _d.length; _i++) _d[_i] = Math.random() * 2 - 1; const _s = window._zAC.createBufferSource(), _f = window._zAC.createBiquadFilter(), _g = window._zAC.createGain(); _f.type = 'highpass'; _f.frequency.value = 7000; _s.buffer = _b; _g.gain.value = window._zVol ?? 0.12; _s.connect(_f); _f.connect(_g); _g.connect(window._zAC.destination); _s.start(_t); }\n");
        } else if (std.mem.eql(u8, cmd, "setVolume")) {
            const v = try self.parseExpr();
            try out.print(self.alloc, "window._zVol = Math.min(1, Math.max(0, Number({s})));\n", .{v});
        } else if (std.mem.eql(u8, cmd, "muteAudio")) {
            try out.appendSlice(self.alloc, "window._zPrevVol = window._zVol ?? 0.14; window._zVol = 0;\n");
        } else if (std.mem.eql(u8, cmd, "unmuteAudio")) {
            try out.appendSlice(self.alloc, "window._zVol = window._zPrevVol ?? 0.14;\n");
        } else if (std.mem.eql(u8, cmd, "playMelody")) {
            const notes = try self.parseExpr();
            const tempo = try self.parseExpr();
            try out.print(self.alloc, "{{ window._zAC = window._zAC || new (window.AudioContext || window.webkitAudioContext)(); const _ns = String({s}).split(',').map(Number), _step = 60 / (Number({s}) || 120); _ns.forEach((_f, _i) => {{ if (_f > 0) {{ const _o = window._zAC.createOscillator(), _g = window._zAC.createGain(); _o.frequency.value = _f; _g.gain.value = window._zVol ?? 0.12; _o.connect(_g); _g.connect(window._zAC.destination); const _st = window._zAC.currentTime + _i * _step; _o.start(_st); _o.stop(_st + _step * 0.85); }} }}); }}\n", .{ notes, tempo });
        } else if (std.mem.eql(u8, cmd, "sfxCoin")) {
            try out.appendSlice(self.alloc, "{ window._zAC = window._zAC || new (window.AudioContext || window.webkitAudioContext)(); const _t = window._zAC.currentTime; [988, 1319].forEach((_f, _i) => { const _o = window._zAC.createOscillator(), _g = window._zAC.createGain(); _o.frequency.value = _f; _g.gain.value = 0.12; _o.connect(_g); _g.connect(window._zAC.destination); _o.start(_t + _i * 0.07); _o.stop(_t + _i * 0.07 + 0.12); }); }\n");
        } else if (std.mem.eql(u8, cmd, "sfxHit")) {
            try out.appendSlice(self.alloc, "{ window._zAC = window._zAC || new (window.AudioContext || window.webkitAudioContext)(); const _t = window._zAC.currentTime; [160, 110].forEach((_f, _i) => { const _o = window._zAC.createOscillator(), _g = window._zAC.createGain(); _o.type = 'sawtooth'; _o.frequency.value = _f; _g.gain.value = 0.14; _o.connect(_g); _g.connect(window._zAC.destination); _o.start(_t + _i * 0.08); _o.stop(_t + _i * 0.08 + 0.14); }); }\n");
        } else if (std.mem.eql(u8, cmd, "sfxJump")) {
            try out.appendSlice(self.alloc, "{ window._zAC = window._zAC || new (window.AudioContext || window.webkitAudioContext)(); const _t = window._zAC.currentTime, _o = window._zAC.createOscillator(), _g = window._zAC.createGain(); _o.frequency.setValueAtTime(280, _t); _o.frequency.exponentialRampToValueAtTime(620, _t + 0.15); _g.gain.value = 0.12; _o.connect(_g); _g.connect(window._zAC.destination); _o.start(_t); _o.stop(_t + 0.15); }\n");
        } else if (std.mem.eql(u8, cmd, "sfxPowerup")) {
            try out.appendSlice(self.alloc, "{ window._zAC = window._zAC || new (window.AudioContext || window.webkitAudioContext)(); const _t = window._zAC.currentTime; [440, 554, 659, 880].forEach((_f, _i) => { const _o = window._zAC.createOscillator(), _g = window._zAC.createGain(); _o.frequency.value = _f; _g.gain.value = 0.12; _o.connect(_g); _g.connect(window._zAC.destination); _o.start(_t + _i * 0.05); _o.stop(_t + _i * 0.05 + 0.1); }); }\n");
        } else if (std.mem.eql(u8, cmd, "sfxWin")) {
            try out.appendSlice(self.alloc, "{ window._zAC = window._zAC || new (window.AudioContext || window.webkitAudioContext)(); const _t = window._zAC.currentTime; [523, 659, 784, 1047].forEach((_f, _i) => { const _o = window._zAC.createOscillator(), _g = window._zAC.createGain(); _o.frequency.value = _f; _g.gain.value = 0.14; _o.connect(_g); _g.connect(window._zAC.destination); _o.start(_t + _i * 0.07); _o.stop(_t + _i * 0.07 + 0.18); }); }\n");
        } else if (std.mem.eql(u8, cmd, "sfxLaser")) {
            try out.appendSlice(self.alloc, "{ window._zAC = window._zAC || new (window.AudioContext || window.webkitAudioContext)(); const _t = window._zAC.currentTime, _o = window._zAC.createOscillator(), _g = window._zAC.createGain(); _o.type = 'sawtooth'; _o.frequency.setValueAtTime(920, _t); _o.frequency.exponentialRampToValueAtTime(140, _t + 0.14); _g.gain.value = 0.12; _o.connect(_g); _g.connect(window._zAC.destination); _o.start(_t); _o.stop(_t + 0.14); }\n");
        } else if (std.mem.eql(u8, cmd, "sfxExplosion")) {
            try out.appendSlice(self.alloc, "{ window._zAC = window._zAC || new (window.AudioContext || window.webkitAudioContext)(); const _t = window._zAC.currentTime, _sr = window._zAC.sampleRate, _b = window._zAC.createBuffer(1, _sr * 0.35, _sr), _d = _b.getChannelData(0); for (let _i = 0; _i < _d.length; _i++) _d[_i] = Math.random() * 2 - 1; const _s = window._zAC.createBufferSource(), _f = window._zAC.createBiquadFilter(), _g = window._zAC.createGain(); _f.type = 'lowpass'; _f.frequency.value = 420; _s.buffer = _b; _g.gain.setValueAtTime(0.24, _t); _g.gain.exponentialRampToValueAtTime(0.001, _t + 0.35); _s.connect(_f); _f.connect(_g); _g.connect(window._zAC.destination); _s.start(_t); }\n");
        } else if (std.mem.eql(u8, cmd, "padStart")) {
            const v = self.next().text;
            const s_e = try self.parseExpr();
            const n = try self.parseExpr();
            const ch = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = String({s}).padStart(Number({s}), String({s})); updateBindings();\n", .{ v, s_e, n, ch });
        } else if (std.mem.eql(u8, cmd, "padEnd")) {
            const v = self.next().text;
            const s_e = try self.parseExpr();
            const n = try self.parseExpr();
            const ch = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = String({s}).padEnd(Number({s}), String({s})); updateBindings();\n", .{ v, s_e, n, ch });
        } else if (std.mem.eql(u8, cmd, "repeatStr")) {
            const v = self.next().text;
            const s_e = try self.parseExpr();
            const n = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = String({s}).repeat(Math.max(0, Number({s}))); updateBindings();\n", .{ v, s_e, n });
        } else if (std.mem.eql(u8, cmd, "reverseStr")) {
            const v = self.next().text;
            const s_e = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = String({s}).split('').reverse().join(''); updateBindings();\n", .{ v, s_e });
        } else if (std.mem.eql(u8, cmd, "countSubstr")) {
            const v = self.next().text;
            const s_e = try self.parseExpr();
            const sub = try self.parseExpr();
            try out.print(self.alloc, "{{ const _sub = String({s}); window.{s} = _sub ? String({s}).split(_sub).length - 1 : 0; updateBindings(); }}\n", .{ sub, v, s_e });
        } else if (std.mem.eql(u8, cmd, "endsWith")) {
            const v = self.next().text;
            const s_e = try self.parseExpr();
            const sfx = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = String({s}).endsWith(String({s})); updateBindings();\n", .{ v, s_e, sfx });
        } else if (std.mem.eql(u8, cmd, "capitalize")) {
            const v = self.next().text;
            const s_e = try self.parseExpr();
            try out.print(self.alloc, "{{ const _s = String({s}); window.{s} = _s ? _s[0].toUpperCase() + _s.slice(1) : ''; updateBindings(); }}\n", .{ s_e, v });
        } else if (std.mem.eql(u8, cmd, "titleCase")) {
            const v = self.next().text;
            const s_e = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = String({s}).replace(/\\b\\w/g, c => c.toUpperCase()); updateBindings();\n", .{ v, s_e });
        } else if (std.mem.eql(u8, cmd, "camelCase")) {
            const v = self.next().text;
            const s_e = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = String({s}).trim().toLowerCase().replace(/[^a-z0-9]+(.)/g, (_, c) => c.toUpperCase()); updateBindings();\n", .{ v, s_e });
        } else if (std.mem.eql(u8, cmd, "snakeCase")) {
            const v = self.next().text;
            const s_e = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = String({s}).trim().toLowerCase().replace(/[^a-z0-9]+/g, '_').replace(/^_|_$/g, ''); updateBindings();\n", .{ v, s_e });
        } else if (std.mem.eql(u8, cmd, "kebabCase")) {
            const v = self.next().text;
            const s_e = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = String({s}).trim().toLowerCase().replace(/[^a-z0-9]+/g, '-').replace(/^-|-$/g, ''); updateBindings();\n", .{ v, s_e });
        } else if (std.mem.eql(u8, cmd, "isAlpha")) {
            const v = self.next().text;
            const s_e = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = /^[A-Za-z]+$/.test(String({s})); updateBindings();\n", .{ v, s_e });
        } else if (std.mem.eql(u8, cmd, "isDigit")) {
            const v = self.next().text;
            const s_e = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = /^\\d+$/.test(String({s})); updateBindings();\n", .{ v, s_e });
        } else if (std.mem.eql(u8, cmd, "isAlnum")) {
            const v = self.next().text;
            const s_e = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = /^[A-Za-z0-9]+$/.test(String({s})); updateBindings();\n", .{ v, s_e });
        } else if (std.mem.eql(u8, cmd, "isEmail")) {
            const v = self.next().text;
            const s_e = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = /^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$/.test(String({s})); updateBindings();\n", .{ v, s_e });
        } else if (std.mem.eql(u8, cmd, "isUrl")) {
            const v = self.next().text;
            const s_e = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = /^https?:\\/\\/.+/.test(String({s})); updateBindings();\n", .{ v, s_e });
        } else if (std.mem.eql(u8, cmd, "hasMinLength")) {
            const v = self.next().text;
            const s_e = try self.parseExpr();
            const n = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = String({s}).length >= Number({s}); updateBindings();\n", .{ v, s_e, n });
        } else if (std.mem.eql(u8, cmd, "regexMatch")) {
            const v = self.next().text;
            const s_e = try self.parseExpr();
            const pat = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = new RegExp(String({s})).test(String({s})); updateBindings();\n", .{ v, pat, s_e });
        } else if (std.mem.eql(u8, cmd, "regexReplace")) {
            const v = self.next().text;
            const s_e = try self.parseExpr();
            const pat = try self.parseExpr();
            const rep = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = String({s}).replace(new RegExp(String({s}), 'g'), String({s})); updateBindings();\n", .{ v, s_e, pat, rep });
        } else if (std.mem.eql(u8, cmd, "formatNum")) {
            const v = self.next().text;
            const num = try self.parseExpr();
            const dec_e = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = Number({s}).toFixed(Math.max(0, Number({s}))); updateBindings();\n", .{ v, num, dec_e });
        } else if (std.mem.eql(u8, cmd, "words")) {
            const v = self.next().text;
            const s_e = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = String({s}).trim().split(/\\s+/).filter(Boolean); updateBindings();\n", .{ v, s_e });
        } else if (std.mem.eql(u8, cmd, "lines")) {
            const v = self.next().text;
            const s_e = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = String({s}).split(/\\r?\\\\n/); updateBindings();\n", .{ v, s_e });
        } else if (std.mem.eql(u8, cmd, "stripHtml")) {
            const v = self.next().text;
            const s_e = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = String({s}).replace(/<[^>]*>/g, ''); updateBindings();\n", .{ v, s_e });
        } else if (std.mem.eql(u8, cmd, "alertBox")) {
            const txt = try self.parseExpr();
            const col = try self.parseExpr();
            try out.print(self.alloc, "{s}.insertAdjacentHTML('beforeend', `<div style=\"padding:10px 14px;border-radius:10px;margin:8px 0;border-left:4px solid ${{String({s})}};background:rgba(255,255,255,0.06)\">${{String({s})}}</div>`);\n", .{ tgt, col, txt });
        } else if (std.mem.eql(u8, cmd, "spinner")) {
            try out.print(self.alloc, "{s}.insertAdjacentHTML('beforeend', `<div style=\"width:24px;height:24px;border:3px solid rgba(255,255,255,0.2);border-top-color:#f97316;border-radius:50%;animation:zspin 0.8s linear infinite;margin:8px 0\"></div><style>@keyframes zspin{{to{{transform:rotate(360deg)}}}}</style>`);\n", .{tgt});
        } else if (std.mem.eql(u8, cmd, "avatar")) {
            const url_e = try self.parseExpr();
            const sz = try self.parseExpr();
            try out.print(self.alloc, "{s}.insertAdjacentHTML('beforeend', `<img src=\"${{String({s})}}\" style=\"width:${{Number({s})}}px;height:${{Number({s})}}px;border-radius:50%;object-fit:cover;border:2px solid #f97316\">`);\n", .{ tgt, url_e, sz, sz });
        } else if (std.mem.eql(u8, cmd, "textarea")) {
            const v = self.next().text;
            const ph = try self.parseExpr();
            try out.print(self.alloc, "{{ const _ta = document.createElement('textarea'); _ta.placeholder = String({s}); _ta.value = window.{s} ?? ''; _ta.style.cssText = 'width:100%;min-height:90px;padding:10px;border-radius:8px;background:#1e293b;color:#f8fafc;border:1px solid #334155;margin:6px 0'; _ta.oninput = () => {{ window.{s} = _ta.value; updateBindings(); }}; {s}.appendChild(_ta); }}\n", .{ ph, v, v, tgt });
        } else if (std.mem.eql(u8, cmd, "numberInput")) {
            const v = self.next().text;
            const ph = try self.parseExpr();
            try out.print(self.alloc, "{{ const _ni = document.createElement('input'); _ni.type = 'number'; _ni.placeholder = String({s}); _ni.value = window.{s} ?? 0; _ni.style.cssText = 'padding:8px 12px;border-radius:8px;background:#1e293b;color:#f8fafc;border:1px solid #334155;margin:6px 0'; _ni.oninput = () => {{ window.{s} = Number(_ni.value); updateBindings(); }}; {s}.appendChild(_ni); }}\n", .{ ph, v, v, tgt });
        } else if (std.mem.eql(u8, cmd, "dateInput")) {
            const v = self.next().text;
            try out.print(self.alloc, "{{ const _di = document.createElement('input'); _di.type = 'date'; _di.value = window.{s} ?? ''; _di.style.cssText = 'padding:8px 12px;border-radius:8px;background:#1e293b;color:#f8fafc;border:1px solid #334155;margin:6px 0'; _di.onchange = () => {{ window.{s} = _di.value; updateBindings(); }}; {s}.appendChild(_di); }}\n", .{ v, v, tgt });
        } else if (std.mem.eql(u8, cmd, "colorInput")) {
            const v = self.next().text;
            try out.print(self.alloc, "{{ const _ci = document.createElement('input'); _ci.type = 'color'; _ci.value = window.{s} || '#f97316'; _ci.oninput = () => {{ window.{s} = _ci.value; updateBindings(); }}; {s}.appendChild(_ci); }}\n", .{ v, v, tgt });
        } else if (std.mem.eql(u8, cmd, "toggle")) {
            const v = self.next().text;
            const lbl = try self.parseExpr();
            try out.print(self.alloc, "{{ const _lb = document.createElement('label'); _lb.style.cssText = 'display:inline-flex;align-items:center;gap:8px;cursor:pointer;margin:6px 0'; const _cb = document.createElement('input'); _cb.type = 'checkbox'; _cb.checked = Boolean(window.{s}); _cb.onchange = () => {{ window.{s} = _cb.checked; updateBindings(); }}; _lb.append(_cb, String({s})); {s}.appendChild(_lb); }}\n", .{ v, v, lbl, tgt });
        } else if (std.mem.eql(u8, cmd, "spacer")) {
            const h = try self.parseExpr();
            try out.print(self.alloc, "{s}.insertAdjacentHTML('beforeend', `<div style=\"height:${{Number({s})}}px\"></div>`);\n", .{ tgt, h });
        } else if (std.mem.eql(u8, cmd, "hide")) {
            const sel = try self.parseExpr();
            try out.print(self.alloc, "document.querySelectorAll(String({s})).forEach(el => el.style.display = 'none');\n", .{sel});
        } else if (std.mem.eql(u8, cmd, "show")) {
            const sel = try self.parseExpr();
            try out.print(self.alloc, "document.querySelectorAll(String({s})).forEach(el => el.style.display = '');\n", .{sel});
        } else if (std.mem.eql(u8, cmd, "focus")) {
            const sel = try self.parseExpr();
            try out.print(self.alloc, "document.querySelector(String({s}))?.focus();\n", .{sel});
        } else if (std.mem.eql(u8, cmd, "scrollTo")) {
            const y = try self.parseExpr();
            try out.print(self.alloc, "window.scrollTo({{ top: Number({s}), behavior: 'smooth' }});\n", .{y});
        } else if (std.mem.eql(u8, cmd, "modal")) {
            const ttl = try self.parseExpr();
            const body = try self.parseExpr();
            try out.print(self.alloc, "{{ const _m = document.createElement('div'); _m.id = 'zunder-modal'; _m.style.cssText = 'position:fixed;inset:0;background:rgba(0,0,0,0.65);display:flex;align-items:center;justify-content:center;z-index:9999'; _m.innerHTML = `<div style=\"background:#1e293b;padding:20px;border-radius:14px;max-width:420px;width:90%;border:1px solid #475569\"><h3 style=\"margin:0 0 8px\">${{String({s})}}</h3><p style=\"margin:0 0 14px\">${{String({s})}}</p><button onclick=\"this.closest('#zunder-modal').remove()\" style=\"padding:6px 14px;border-radius:8px;background:#f97316;color:#111;font-weight:700;border:none\">Close</button></div>`; document.body.appendChild(_m); }}\n", .{ ttl, body });
        } else if (std.mem.eql(u8, cmd, "closeModal")) {
            try out.appendSlice(self.alloc, "document.getElementById('zunder-modal')?.remove();\n");
        } else if (std.mem.eql(u8, cmd, "codeBlock")) {
            const txt = try self.parseExpr();
            try out.print(self.alloc, "{s}.insertAdjacentHTML('beforeend', `<pre style=\"background:#0f172a;padding:12px;border-radius:8px;overflow:auto;font-family:monospace;font-size:13px\">${{String({s}).replace(/</g,'&lt;')}}</pre>`);\n", .{ tgt, txt });
        } else if (std.mem.eql(u8, cmd, "arc")) {
            const cn = self.next().text;
            const x = try self.parseExpr();
            const y = try self.parseExpr();
            const r = try self.parseExpr();
            const a1 = try self.parseExpr();
            const a2 = try self.parseExpr();
            const col = try self.parseExpr();
            try out.print(self.alloc, "{{ const _ctx = document.getElementById('canvas-' + (typeof {s} === 'string' ? {s} : '{s}')).getContext('2d'); _ctx.strokeStyle = {s}; _ctx.beginPath(); _ctx.arc({s}, {s}, {s}, {s}, {s}); _ctx.stroke(); }}\n", .{ cn, cn, cn, col, x, y, r, a1, a2 });
        } else if (std.mem.eql(u8, cmd, "ellipse")) {
            const cn = self.next().text;
            const x = try self.parseExpr();
            const y = try self.parseExpr();
            const rx = try self.parseExpr();
            const ry = try self.parseExpr();
            const col = try self.parseExpr();
            try out.print(self.alloc, "{{ const _ctx = document.getElementById('canvas-' + (typeof {s} === 'string' ? {s} : '{s}')).getContext('2d'); _ctx.fillStyle = {s}; _ctx.beginPath(); _ctx.ellipse({s}, {s}, {s}, {s}, 0, 0, Math.PI * 2); _ctx.fill(); }}\n", .{ cn, cn, cn, col, x, y, rx, ry });
        } else if (std.mem.eql(u8, cmd, "roundRect")) {
            const cn = self.next().text;
            const x = try self.parseExpr();
            const y = try self.parseExpr();
            const w = try self.parseExpr();
            const h = try self.parseExpr();
            const r = try self.parseExpr();
            const col = try self.parseExpr();
            try out.print(self.alloc, "{{ const _ctx = document.getElementById('canvas-' + (typeof {s} === 'string' ? {s} : '{s}')).getContext('2d'); _ctx.fillStyle = {s}; _ctx.beginPath(); _ctx.roundRect({s}, {s}, {s}, {s}, {s}); _ctx.fill(); }}\n", .{ cn, cn, cn, col, x, y, w, h, r });
        } else if (std.mem.eql(u8, cmd, "triangle")) {
            const cn = self.next().text;
            const x1 = try self.parseExpr();
            const y1 = try self.parseExpr();
            const x2 = try self.parseExpr();
            const y2 = try self.parseExpr();
            const x3 = try self.parseExpr();
            const y3 = try self.parseExpr();
            const col = try self.parseExpr();
            try out.print(self.alloc, "{{ const _ctx = document.getElementById('canvas-' + (typeof {s} === 'string' ? {s} : '{s}')).getContext('2d'); _ctx.fillStyle = {s}; _ctx.beginPath(); _ctx.moveTo({s}, {s}); _ctx.lineTo({s}, {s}); _ctx.lineTo({s}, {s}); _ctx.closePath(); _ctx.fill(); }}\n", .{ cn, cn, cn, col, x1, y1, x2, y2, x3, y3 });
        } else if (std.mem.eql(u8, cmd, "star")) {
            const cn = self.next().text;
            const cx = try self.parseExpr();
            const cy = try self.parseExpr();
            const pts = try self.parseExpr();
            const r1 = try self.parseExpr();
            const r2 = try self.parseExpr();
            const col = try self.parseExpr();
            try out.print(self.alloc, "{{ const _ctx = document.getElementById('canvas-' + (typeof {s} === 'string' ? {s} : '{s}')).getContext('2d'); _ctx.fillStyle = {s}; _ctx.beginPath(); const _n = Number({s}) * 2; for (let _i = 0; _i < _n; _i++) {{ const _r = _i % 2 === 0 ? Number({s}) : Number({s}), _a = (_i * Math.PI) / Number({s}) - Math.PI / 2; const _px = Number({s}) + Math.cos(_a) * _r, _py = Number({s}) + Math.sin(_a) * _r; _i === 0 ? _ctx.moveTo(_px, _py) : _ctx.lineTo(_px, _py); }} _ctx.closePath(); _ctx.fill(); }}\n", .{ cn, cn, cn, col, pts, r1, r2, pts, cx, cy });
        } else if (std.mem.eql(u8, cmd, "drawGrid")) {
            const cn = self.next().text;
            const step = try self.parseExpr();
            const col = try self.parseExpr();
            try out.print(self.alloc, "{{ const _el = document.getElementById('canvas-' + (typeof {s} === 'string' ? {s} : '{s}')), _ctx = _el.getContext('2d'); _ctx.strokeStyle = {s}; _ctx.lineWidth = 1; for (let _x = 0; _x <= _el.width; _x += Number({s})) {{ _ctx.beginPath(); _ctx.moveTo(_x, 0); _ctx.lineTo(_x, _el.height); _ctx.stroke(); }} for (let _y = 0; _y <= _el.height; _y += Number({s})) {{ _ctx.beginPath(); _ctx.moveTo(0, _y); _ctx.lineTo(_el.width, _y); _ctx.stroke(); }} }}\n", .{ cn, cn, cn, col, step, step });
        } else if (std.mem.eql(u8, cmd, "setAlpha")) {
            const cn = self.next().text;
            const a = try self.parseExpr();
            try out.print(self.alloc, "document.getElementById('canvas-' + (typeof {s} === 'string' ? {s} : '{s}')).getContext('2d').globalAlpha = Number({s});\n", .{ cn, cn, cn, a });
        } else if (std.mem.eql(u8, cmd, "setLineWidth")) {
            const cn = self.next().text;
            const w = try self.parseExpr();
            try out.print(self.alloc, "document.getElementById('canvas-' + (typeof {s} === 'string' ? {s} : '{s}')).getContext('2d').lineWidth = Number({s});\n", .{ cn, cn, cn, w });
        } else if (std.mem.eql(u8, cmd, "setShadow2D")) {
            const cn = self.next().text;
            const blur = try self.parseExpr();
            const col = try self.parseExpr();
            try out.print(self.alloc, "{{ const _ctx = document.getElementById('canvas-' + (typeof {s} === 'string' ? {s} : '{s}')).getContext('2d'); _ctx.shadowBlur = Number({s}); _ctx.shadowColor = {s}; }}\n", .{ cn, cn, cn, blur, col });
        } else if (std.mem.eql(u8, cmd, "clearShadow2D")) {
            const cn = self.next().text;
            try out.print(self.alloc, "document.getElementById('canvas-' + (typeof {s} === 'string' ? {s} : '{s}')).getContext('2d').shadowBlur = 0;\n", .{ cn, cn, cn });
        } else if (std.mem.eql(u8, cmd, "saveCanvas")) {
            const cn = self.next().text;
            try out.print(self.alloc, "document.getElementById('canvas-' + (typeof {s} === 'string' ? {s} : '{s}')).getContext('2d').save();\n", .{ cn, cn, cn });
        } else if (std.mem.eql(u8, cmd, "restoreCanvas")) {
            const cn = self.next().text;
            try out.print(self.alloc, "document.getElementById('canvas-' + (typeof {s} === 'string' ? {s} : '{s}')).getContext('2d').restore();\n", .{ cn, cn, cn });
        } else if (std.mem.eql(u8, cmd, "translateCanvas")) {
            const cn = self.next().text;
            const x = try self.parseExpr();
            const y = try self.parseExpr();
            try out.print(self.alloc, "document.getElementById('canvas-' + (typeof {s} === 'string' ? {s} : '{s}')).getContext('2d').translate(Number({s}), Number({s}));\n", .{ cn, cn, cn, x, y });
        } else if (std.mem.eql(u8, cmd, "rotateCanvas")) {
            const cn = self.next().text;
            const r = try self.parseExpr();
            try out.print(self.alloc, "document.getElementById('canvas-' + (typeof {s} === 'string' ? {s} : '{s}')).getContext('2d').rotate(Number({s}));\n", .{ cn, cn, cn, r });
        } else if (std.mem.eql(u8, cmd, "scaleCanvas")) {
            const cn = self.next().text;
            const sx = try self.parseExpr();
            const sy = try self.parseExpr();
            try out.print(self.alloc, "document.getElementById('canvas-' + (typeof {s} === 'string' ? {s} : '{s}')).getContext('2d').scale(Number({s}), Number({s}));\n", .{ cn, cn, cn, sx, sy });
        } else if (std.mem.eql(u8, cmd, "drawSprite")) {
            const cn = self.next().text;
            const x = try self.parseExpr();
            const y = try self.parseExpr();
            const sz = try self.parseExpr();
            const c1 = try self.parseExpr();
            const c2 = try self.parseExpr();
            try out.print(self.alloc, "{{ const _ctx = document.getElementById('canvas-' + (typeof {s} === 'string' ? {s} : '{s}')).getContext('2d'), _s = Number({s}); _ctx.fillStyle = {s}; _ctx.fillRect({s}, {s}, _s, _s); _ctx.fillStyle = {s}; _ctx.fillRect(Number({s}) + _s * 0.2, Number({s}) + _s * 0.2, _s * 0.6, _s * 0.6); }}\n", .{ cn, cn, cn, sz, c1, x, y, c2, x, y });
        } else if (std.mem.eql(u8, cmd, "drawAnimSprite")) {
            const cn = self.next().text;
            const x = try self.parseExpr();
            const y = try self.parseExpr();
            const sz = try self.parseExpr();
            const fr = try self.parseExpr();
            const c1 = try self.parseExpr();
            const c2 = try self.parseExpr();
            const c3 = try self.parseExpr();
            try out.print(self.alloc, "{{ const _ctx = document.getElementById('canvas-' + (typeof {s} === 'string' ? {s} : '{s}')).getContext('2d'), _s = Number({s}), _f = Math.floor(Number({s})) % 4, _by = Number({s}) - ((_f % 2) * _s * 0.1); _ctx.fillStyle = {s}; _ctx.fillRect({s}, _by, _s, _s); _ctx.fillStyle = (_f % 2 === 0) ? {s} : {s}; _ctx.fillRect(Number({s}) + _s * 0.2, _by + _s * 0.2, _s * 0.6, _s * 0.6); }}\n", .{ cn, cn, cn, sz, fr, y, c1, x, c2, c3, x });
        } else if (std.mem.eql(u8, cmd, "drawTileMap")) {
            const cn = self.next().text;
            const cols = try self.parseExpr();
            const rows = try self.parseExpr();
            const ts = try self.parseExpr();
            const c1 = try self.parseExpr();
            const c2 = try self.parseExpr();
            try out.print(self.alloc, "{{ const _ctx = document.getElementById('canvas-' + (typeof {s} === 'string' ? {s} : '{s}')).getContext('2d'), _ts = Number({s}); for (let _r = 0; _r < Number({s}); _r++) for (let _c = 0; _c < Number({s}); _c++) {{ _ctx.fillStyle = ((_r + _c) % 2 === 0) ? {s} : {s}; _ctx.fillRect(_c * _ts, _r * _ts, _ts, _ts); }} }}\n", .{ cn, cn, cn, ts, rows, cols, c1, c2 });
        } else if (std.mem.eql(u8, cmd, "checkTileHit")) {
            const out_v = self.next().text;
            const x = try self.parseExpr();
            const y = try self.parseExpr();
            const ts = try self.parseExpr();
            const tc = try self.parseExpr();
            const tr = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = (Math.floor(Number({s}) / Number({s})) === Number({s}) && Math.floor(Number({s}) / Number({s})) === Number({s})); updateBindings();\n", .{ out_v, x, ts, tc, y, ts, tr });
        } else if (std.mem.eql(u8, cmd, "burst")) {
            const cn = self.next().text;
            const cx = try self.parseExpr();
            const cy = try self.parseExpr();
            const cnt = try self.parseExpr();
            const rad = try self.parseExpr();
            const col = try self.parseExpr();
            try out.print(self.alloc, "{{ const _ctx = document.getElementById('canvas-' + (typeof {s} === 'string' ? {s} : '{s}')).getContext('2d'); _ctx.fillStyle = {s}; for (let _i = 0; _i < Number({s}); _i++) {{ _ctx.beginPath(); _ctx.arc(Number({s}) + (Math.random() * 2 - 1) * Number({s}), Number({s}) + (Math.random() * 2 - 1) * Number({s}), 3, 0, Math.PI * 2); _ctx.fill(); }} }}\n", .{ cn, cn, cn, col, cnt, cx, rad, cy, rad });
        } else if (std.mem.eql(u8, cmd, "cylinder")) {
            const oid = try self.parseExpr();
            const x = try self.parseExpr();
            const y = try self.parseExpr();
            const z = try self.parseExpr();
            const r = try self.parseExpr();
            const h = try self.parseExpr();
            const col = try self.parseExpr();
            try out.print(self.alloc, "if (window._zScene) {{ const _m = new THREE.Mesh(new THREE.CylinderGeometry(Number({s}), Number({s}), Number({s}), 24), new THREE.MeshStandardMaterial({{ color: {s} }})); _m.position.set(Number({s}), Number({s}), Number({s})); window._zScene.add(_m); window._zObjs[{s}] = _m; }}\n", .{ r, r, h, col, x, y, z, oid });
        } else if (std.mem.eql(u8, cmd, "cone")) {
            const oid = try self.parseExpr();
            const x = try self.parseExpr();
            const y = try self.parseExpr();
            const z = try self.parseExpr();
            const r = try self.parseExpr();
            const h = try self.parseExpr();
            const col = try self.parseExpr();
            try out.print(self.alloc, "if (window._zScene) {{ const _m = new THREE.Mesh(new THREE.ConeGeometry(Number({s}), Number({s}), 24), new THREE.MeshStandardMaterial({{ color: {s} }})); _m.position.set(Number({s}), Number({s}), Number({s})); window._zScene.add(_m); window._zObjs[{s}] = _m; }}\n", .{ r, h, col, x, y, z, oid });
        } else if (std.mem.eql(u8, cmd, "torus")) {
            const oid = try self.parseExpr();
            const x = try self.parseExpr();
            const y = try self.parseExpr();
            const z = try self.parseExpr();
            const r = try self.parseExpr();
            const tube = try self.parseExpr();
            const col = try self.parseExpr();
            try out.print(self.alloc, "if (window._zScene) {{ const _m = new THREE.Mesh(new THREE.TorusGeometry(Number({s}), Number({s}), 16, 36), new THREE.MeshStandardMaterial({{ color: {s} }})); _m.position.set(Number({s}), Number({s}), Number({s})); window._zScene.add(_m); window._zObjs[{s}] = _m; }}\n", .{ r, tube, col, x, y, z, oid });
        } else if (std.mem.eql(u8, cmd, "plane")) {
            const oid = try self.parseExpr();
            const x = try self.parseExpr();
            const y = try self.parseExpr();
            const z = try self.parseExpr();
            const w = try self.parseExpr();
            const d = try self.parseExpr();
            const col = try self.parseExpr();
            try out.print(self.alloc, "if (window._zScene) {{ const _m = new THREE.Mesh(new THREE.PlaneGeometry(Number({s}), Number({s})), new THREE.MeshStandardMaterial({{ color: {s}, side: THREE.DoubleSide }})); _m.rotation.x = -Math.PI / 2; _m.position.set(Number({s}), Number({s}), Number({s})); window._zScene.add(_m); window._zObjs[{s}] = _m; }}\n", .{ w, d, col, x, y, z, oid });
        } else if (std.mem.eql(u8, cmd, "capsule")) {
            const oid = try self.parseExpr();
            const x = try self.parseExpr();
            const y = try self.parseExpr();
            const z = try self.parseExpr();
            const r = try self.parseExpr();
            const len_e = try self.parseExpr();
            const col = try self.parseExpr();
            try out.print(self.alloc, "if (window._zScene) {{ const _m = new THREE.Mesh(new THREE.CapsuleGeometry(Number({s}), Number({s}), 8, 16), new THREE.MeshStandardMaterial({{ color: {s} }})); _m.position.set(Number({s}), Number({s}), Number({s})); window._zScene.add(_m); window._zObjs[{s}] = _m; }}\n", .{ r, len_e, col, x, y, z, oid });
        } else if (std.mem.eql(u8, cmd, "ring3D")) {
            const oid = try self.parseExpr();
            const x = try self.parseExpr();
            const y = try self.parseExpr();
            const z = try self.parseExpr();
            const r1 = try self.parseExpr();
            const r2 = try self.parseExpr();
            const col = try self.parseExpr();
            try out.print(self.alloc, "if (window._zScene) {{ const _m = new THREE.Mesh(new THREE.RingGeometry(Number({s}), Number({s}), 32), new THREE.MeshStandardMaterial({{ color: {s}, side: THREE.DoubleSide }})); _m.position.set(Number({s}), Number({s}), Number({s})); window._zScene.add(_m); window._zObjs[{s}] = _m; }}\n", .{ r1, r2, col, x, y, z, oid });
        } else if (std.mem.eql(u8, cmd, "spotLight")) {
            const lid = try self.parseExpr();
            const x = try self.parseExpr();
            const y = try self.parseExpr();
            const z = try self.parseExpr();
            const col = try self.parseExpr();
            const inten = try self.parseExpr();
            try out.print(self.alloc, "if (window._zScene) {{ const _l = new THREE.SpotLight({s}, Number({s})); _l.position.set(Number({s}), Number({s}), Number({s})); window._zScene.add(_l); window._zObjs[{s}] = _l; }}\n", .{ col, inten, x, y, z, lid });
        } else if (std.mem.eql(u8, cmd, "hemiLight")) {
            const sky = try self.parseExpr();
            const gnd = try self.parseExpr();
            const inten = try self.parseExpr();
            try out.print(self.alloc, "if (window._zScene) window._zScene.add(new THREE.HemisphereLight({s}, {s}, Number({s})));\n", .{ sky, gnd, inten });
        } else if (std.mem.eql(u8, cmd, "hideObj")) {
            const oid = try self.parseExpr();
            try out.print(self.alloc, "if (window._zObjs[{s}]) window._zObjs[{s}].visible = false;\n", .{ oid, oid });
        } else if (std.mem.eql(u8, cmd, "showObj")) {
            const oid = try self.parseExpr();
            try out.print(self.alloc, "if (window._zObjs[{s}]) window._zObjs[{s}].visible = true;\n", .{ oid, oid });
        } else if (std.mem.eql(u8, cmd, "setWireframe")) {
            const oid = try self.parseExpr();
            const wf = try self.parseExpr();
            try out.print(self.alloc, "if (window._zObjs[{s}]?.material) window._zObjs[{s}].material.wireframe = Boolean({s});\n", .{ oid, oid, wf });
        } else if (std.mem.eql(u8, cmd, "setOpacity3D")) {
            const oid = try self.parseExpr();
            const op = try self.parseExpr();
            try out.print(self.alloc, "if (window._zObjs[{s}]?.material) {{ window._zObjs[{s}].material.transparent = true; window._zObjs[{s}].material.opacity = Number({s}); }}\n", .{ oid, oid, oid, op });
        } else if (std.mem.eql(u8, cmd, "distance3D")) {
            const out_v = self.next().text;
            const a = try self.parseExpr();
            const b = try self.parseExpr();
            try out.print(self.alloc, "{{ const _a = window._zObjs[{s}], _b = window._zObjs[{s}]; window.{s} = (_a && _b) ? _a.position.distanceTo(_b.position) : 0; updateBindings(); }}\n", .{ a, b, out_v });
        } else if (std.mem.eql(u8, cmd, "lookAtObj")) {
            const oid = try self.parseExpr();
            const x = try self.parseExpr();
            const y = try self.parseExpr();
            const z = try self.parseExpr();
            try out.print(self.alloc, "if (window._zObjs[{s}]) window._zObjs[{s}].lookAt(Number({s}), Number({s}), Number({s}));\n", .{ oid, oid, x, y, z });
        } else if (std.mem.eql(u8, cmd, "cloneObj")) {
            const src_id = try self.parseExpr();
            const dst_id = try self.parseExpr();
            try out.print(self.alloc, "if (window._zScene && window._zObjs[{s}]) {{ const _c = window._zObjs[{s}].clone(); window._zScene.add(_c); window._zObjs[{s}] = _c; }}\n", .{ src_id, src_id, dst_id });
        } else if (std.mem.eql(u8, cmd, "orbitCamera3D")) {
            const ang = try self.parseExpr();
            const rad = try self.parseExpr();
            const h = try self.parseExpr();
            try out.print(self.alloc, "if (window._zCam) {{ window._zCam.position.set(Math.sin(Number({s})) * Number({s}), Number({s}), Math.cos(Number({s})) * Number({s})); window._zCam.lookAt(0, 0, 0); }}\n", .{ ang, rad, h, ang, rad });
        } else if (std.mem.eql(u8, cmd, "shakeCamera3D")) {
            const amt = try self.parseExpr();
            try out.print(self.alloc, "if (window._zCam) {{ window._zCam.position.x += (Math.random() - 0.5) * Number({s}); window._zCam.position.y += (Math.random() - 0.5) * Number({s}); }}\n", .{ amt, amt });
        } else if (std.mem.eql(u8, cmd, "followObj3D")) {
            const oid = try self.parseExpr();
            const ox = try self.parseExpr();
            const oy = try self.parseExpr();
            const oz = try self.parseExpr();
            try out.print(self.alloc, "if (window._zCam && window._zObjs[{s}]) {{ const _p = window._zObjs[{s}].position; window._zCam.position.set(_p.x + Number({s}), _p.y + Number({s}), _p.z + Number({s})); window._zCam.lookAt(_p); }}\n", .{ oid, oid, ox, oy, oz });
        } else if (std.mem.eql(u8, cmd, "onMouseDown")) {
            self.skipNewlines();
            try out.appendSlice(self.alloc, "window.addEventListener('mousedown', async (e) => {\n");
            try self.parseBlock("end", null, null, tok, out);
            if (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "end")) _ = self.next();
            try out.appendSlice(self.alloc, "});\n");
        } else if (std.mem.eql(u8, cmd, "onMouseUp")) {
            self.skipNewlines();
            try out.appendSlice(self.alloc, "window.addEventListener('mouseup', async (e) => {\n");
            try self.parseBlock("end", null, null, tok, out);
            if (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "end")) _ = self.next();
            try out.appendSlice(self.alloc, "});\n");
        } else if (std.mem.eql(u8, cmd, "onDoubleClick")) {
            self.skipNewlines();
            try out.appendSlice(self.alloc, "window.addEventListener('dblclick', async (e) => {\n");
            try self.parseBlock("end", null, null, tok, out);
            if (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "end")) _ = self.next();
            try out.appendSlice(self.alloc, "});\n");
        } else if (std.mem.eql(u8, cmd, "onRightClick")) {
            self.skipNewlines();
            try out.appendSlice(self.alloc, "window.addEventListener('contextmenu', async (e) => { e.preventDefault();\n");
            try self.parseBlock("end", null, null, tok, out);
            if (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "end")) _ = self.next();
            try out.appendSlice(self.alloc, "});\n");
        } else if (std.mem.eql(u8, cmd, "onResize")) {
            self.skipNewlines();
            try out.appendSlice(self.alloc, "window.addEventListener('resize', async () => {\n");
            try self.parseBlock("end", null, null, tok, out);
            if (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "end")) _ = self.next();
            try out.appendSlice(self.alloc, "});\n");
        } else if (std.mem.eql(u8, cmd, "onWheel")) {
            const dy_v = self.next().text;
            self.skipNewlines();
            try out.print(self.alloc, "window.addEventListener('wheel', async (e) => {{ window.{s} = e.deltaY; updateBindings();\n", .{dy_v});
            try self.parseBlock("end", null, null, tok, out);
            if (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "end")) _ = self.next();
            try out.appendSlice(self.alloc, "});\n");
        } else if (std.mem.eql(u8, cmd, "isMouseDown")) {
            const out_v = self.next().text;
            try out.print(self.alloc, "window._zMInit || (window._zMInit = true, window.addEventListener('mousedown', () => window._zMD = true), window.addEventListener('mouseup', () => window._zMD = false)); window.{s} = Boolean(window._zMD); updateBindings();\n", .{out_v});
        } else if (std.mem.eql(u8, cmd, "getMousePos")) {
            const xv = self.next().text;
            const yv = self.next().text;
            try out.print(self.alloc, "window._zMPInit || (window._zMPInit = true, window.addEventListener('mousemove', e => {{ window._zMX = e.clientX; window._zMY = e.clientY; }})); window.{s} = window._zMX || 0; window.{s} = window._zMY || 0; updateBindings();\n", .{ xv, yv });
        } else if (std.mem.eql(u8, cmd, "getWindowSize")) {
            const wv = self.next().text;
            const hv = self.next().text;
            try out.print(self.alloc, "window.{s} = window.innerWidth; window.{s} = window.innerHeight; updateBindings();\n", .{ wv, hv });
        } else if (std.mem.eql(u8, cmd, "vibrate")) {
            const ms = try self.parseExpr();
            try out.print(self.alloc, "navigator.vibrate?.(Number({s}));\n", .{ms});
        } else if (std.mem.eql(u8, cmd, "httpGet")) {
            const out_v = self.next().text;
            const url_e = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = await (await fetch(String({s}))).text(); updateBindings();\n", .{ out_v, url_e });
        } else if (std.mem.eql(u8, cmd, "httpPost")) {
            const out_v = self.next().text;
            const url_e = try self.parseExpr();
            const body = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = await (await fetch(String({s}), {{ method: 'POST', headers: {{ 'Content-Type': 'application/json' }}, body: typeof {s} === 'string' ? {s} : JSON.stringify({s}) }})).text(); updateBindings();\n", .{ out_v, url_e, body, body, body });
        } else if (std.mem.eql(u8, cmd, "urlEncode")) {
            const out_v = self.next().text;
            const x = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = encodeURIComponent(String({s})); updateBindings();\n", .{ out_v, x });
        } else if (std.mem.eql(u8, cmd, "urlDecode")) {
            const out_v = self.next().text;
            const x = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = decodeURIComponent(String({s})); updateBindings();\n", .{ out_v, x });
        } else if (std.mem.eql(u8, cmd, "queryParam")) {
            const out_v = self.next().text;
            const k = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = new URLSearchParams(window.location.search).get(String({s})) || ''; updateBindings();\n", .{ out_v, k });
        } else if (std.mem.eql(u8, cmd, "setCookie")) {
            const k = try self.parseExpr();
            const v = try self.parseExpr();
            try out.print(self.alloc, "document.cookie = `${{encodeURIComponent(String({s}))}}=${{encodeURIComponent(String({s}))}};path=/`;\n", .{ k, v });
        } else if (std.mem.eql(u8, cmd, "getCookie")) {
            const out_v = self.next().text;
            const k = try self.parseExpr();
            try out.print(self.alloc, "{{ const _m = document.cookie.match(new RegExp('(?:^|; )' + encodeURIComponent(String({s})) + '=([^;]*)')); window.{s} = _m ? decodeURIComponent(_m[1]) : ''; updateBindings(); }}\n", .{ k, out_v });
        } else if (std.mem.eql(u8, cmd, "delCookie")) {
            const k = try self.parseExpr();
            try out.print(self.alloc, "document.cookie = `${{encodeURIComponent(String({s}))}}=;Max-Age=0;path=/`;\n", .{k});
        } else if (std.mem.eql(u8, cmd, "uuid")) {
            const out_v = self.next().text;
            try out.print(self.alloc, "window.{s} = crypto.randomUUID ? crypto.randomUUID() : Math.random().toString(36).slice(2) + Date.now().toString(36); updateBindings();\n", .{out_v});
        } else if (std.mem.eql(u8, cmd, "hashStr")) {
            const out_v = self.next().text;
            const s_e = try self.parseExpr();
            try out.print(self.alloc, "{{ let _h = 2166136261; const _s = String({s}); for (let _i = 0; _i < _s.length; _i++) {{ _h ^= _s.charCodeAt(_i); _h = Math.imul(_h, 16777619); }} window.{s} = (_h >>> 0).toString(16); updateBindings(); }}\n", .{ s_e, out_v });
        } else if (std.mem.eql(u8, cmd, "base64Encode")) {
            const out_v = self.next().text;
            const s_e = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = btoa(unescape(encodeURIComponent(String({s})))); updateBindings();\n", .{ out_v, s_e });
        } else if (std.mem.eql(u8, cmd, "base64Decode")) {
            const out_v = self.next().text;
            const s_e = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = decodeURIComponent(escape(atob(String({s})))); updateBindings();\n", .{ out_v, s_e });
        } else if (std.mem.eql(u8, cmd, "formatDate")) {
            const out_v = self.next().text;
            const ms = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = new Date(Number({s})).toLocaleString(); updateBindings();\n", .{ out_v, ms });
        } else if (std.mem.eql(u8, cmd, "nowISO")) {
            const out_v = self.next().text;
            try out.print(self.alloc, "window.{s} = new Date().toISOString(); updateBindings();\n", .{out_v});
        } else if (std.mem.eql(u8, cmd, "appendFile")) {
            const path_e = try self.parseExpr();
            const data_e = try self.parseExpr();
            try out.print(self.alloc, "if (window.__TAURI__?.fs) await window.__TAURI__.fs.writeTextFile(String({s}), String({s}), {{ append: true }}); else localStorage.setItem('zfs:' + String({s}), (localStorage.getItem('zfs:' + String({s})) || '') + String({s}));\n", .{ path_e, data_e, path_e, path_e, data_e });
        } else if (std.mem.eql(u8, cmd, "deleteFile")) {
            const path_e = try self.parseExpr();
            try out.print(self.alloc, "if (window.__TAURI__?.fs) await window.__TAURI__.fs.remove(String({s})); else localStorage.removeItem('zfs:' + String({s}));\n", .{ path_e, path_e });
        } else if (std.mem.eql(u8, cmd, "pathJoin")) {
            const out_v = self.next().text;
            const a = try self.parseExpr();
            const b = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = String({s}).replace(/\\/+$/, '') + '/' + String({s}).replace(/^\\/+/, ''); updateBindings();\n", .{ out_v, a, b });
        } else if (std.mem.eql(u8, cmd, "pathDir")) {
            const out_v = self.next().text;
            const pe = try self.parseExpr();
            try out.print(self.alloc, "{{ const _p = String({s}), _i = _p.lastIndexOf('/'); window.{s} = _i >= 0 ? _p.slice(0, _i) : '.'; updateBindings(); }}\n", .{ pe, out_v });
        } else if (std.mem.eql(u8, cmd, "pathBase")) {
            const out_v = self.next().text;
            const pe = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = String({s}).split('/').pop() || ''; updateBindings();\n", .{ out_v, pe });
        } else if (std.mem.eql(u8, cmd, "pathExt")) {
            const out_v = self.next().text;
            const pe = try self.parseExpr();
            try out.print(self.alloc, "{{ const _b = String({s}).split('/').pop() || '', _i = _b.lastIndexOf('.'); window.{s} = _i > 0 ? _b.slice(_i) : ''; updateBindings(); }}\n", .{ pe, out_v });
        } else if (std.mem.eql(u8, cmd, "readJson")) {
            const out_v = self.next().text;
            const pe = try self.parseExpr();
            try out.print(self.alloc, "window.{s} = JSON.parse(localStorage.getItem('zfs:' + String({s})) || '{{}}'); updateBindings();\n", .{ out_v, pe });
        } else if (std.mem.eql(u8, cmd, "writeJson")) {
            const pe = try self.parseExpr();
            const obj = try self.parseExpr();
            try out.print(self.alloc, "localStorage.setItem('zfs:' + String({s}), JSON.stringify({s}));\n", .{ pe, obj });
        } else if (std.mem.eql(u8, cmd, "getPlatform")) {
            const out_v = self.next().text;
            try out.print(self.alloc, "window.{s} = navigator.platform || 'unknown'; updateBindings();\n", .{out_v});
        } else if (std.mem.eql(u8, cmd, "getUserAgent")) {
            const out_v = self.next().text;
            try out.print(self.alloc, "window.{s} = navigator.userAgent || ''; updateBindings();\n", .{out_v});
        } else if (std.mem.eql(u8, cmd, "getLanguage")) {
            const out_v = self.next().text;
            try out.print(self.alloc, "window.{s} = navigator.language || 'en-US'; updateBindings();\n", .{out_v});
        } else if (std.mem.eql(u8, cmd, "isOnline")) {
            const out_v = self.next().text;
            try out.print(self.alloc, "window.{s} = Boolean(navigator.onLine); updateBindings();\n", .{out_v});
        } else if (std.mem.eql(u8, cmd, "screenWidth")) {
            const out_v = self.next().text;
            try out.print(self.alloc, "window.{s} = window.screen?.width || window.innerWidth; updateBindings();\n", .{out_v});
        } else if (std.mem.eql(u8, cmd, "screenHeight")) {
            const out_v = self.next().text;
            try out.print(self.alloc, "window.{s} = window.screen?.height || window.innerHeight; updateBindings();\n", .{out_v});
        } else if (std.mem.eql(u8, cmd, "setWindowSize")) {
            const w = try self.parseExpr();
            const h = try self.parseExpr();
            try out.print(self.alloc, "{{ const _w = Number({s}), _h = Number({s}); try {{ window.webkit?.messageHandlers?.zunderWindow?.postMessage({{ op: 'size', w: _w, h: _h }}); }} catch (_) {{}} try {{ window.resizeTo(_w, _h); }} catch (_) {{}} }}\n", .{ w, h });
        } else if (std.mem.eql(u8, cmd, "centerWindow")) {
            try out.appendSlice(self.alloc, "try { window.webkit?.messageHandlers?.zunderWindow?.postMessage({ op: 'center' }); } catch (_) {}\n");
        } else if (std.mem.eql(u8, cmd, "setFullscreen")) {
            const fl = try self.parseExpr();
            try out.print(self.alloc, "{{ const _fs = Boolean({s}); try {{ window.webkit?.messageHandlers?.zunderWindow?.postMessage({{ op: 'fullscreen', flag: _fs }}); }} catch (_) {{}} if (_fs && document.documentElement.requestFullscreen) {{ document.documentElement.requestFullscreen().catch(() => {{}}); }} else if (!_fs && document.fullscreenElement && document.exitFullscreen) {{ document.exitFullscreen().catch(() => {{}}); }} }}\n", .{fl});
        } else if (std.mem.eql(u8, cmd, "setAlwaysOnTop")) {
            const fl = try self.parseExpr();
            try out.print(self.alloc, "try {{ window.webkit?.messageHandlers?.zunderWindow?.postMessage({{ op: 'top', flag: Boolean({s}) }}); }} catch (_) {{}}\n", .{fl});
        } else if (std.mem.eql(u8, cmd, "onFileDrop")) {
            const pvar = self.next().text;
            try out.print(self.alloc, "window.__zunderOnFileDrop = async function(_paths) {{ window.{s} = _paths || [];\n", .{pvar});
            try self.parseBlock("end", null, null, tok, out);
            if (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "end")) _ = self.next();
            try out.appendSlice(self.alloc, "updateBindings(); };\nwindow.addEventListener('dragover', (e) => e.preventDefault());\nwindow.addEventListener('drop', (e) => { e.preventDefault(); const files = Array.from(e.dataTransfer?.files || []).map(f => f.path || f.name); if (files.length && window.__zunderOnFileDrop) window.__zunderOnFileDrop(files); });\n");
        } else if (std.mem.eql(u8, cmd, "dbOpen")) {
            const ns = try self.parseExpr();
            try out.print(self.alloc, "window._zDbNs = '_zdb_' + String({s}) + '_';\n", .{ns});
        } else if (std.mem.eql(u8, cmd, "dbSet")) {
            const k = try self.parseExpr();
            const v = try self.parseExpr();
            try out.print(self.alloc, "{{ const _ns = window._zDbNs || '_zdb_default_'; try {{ localStorage.setItem(_ns + String({s}), JSON.stringify({s})); }} catch (_) {{}} }}\n", .{ k, v });
        } else if (std.mem.eql(u8, cmd, "dbGet")) {
            const out_v = self.next().text;
            const k = try self.parseExpr();
            const def_v = if (self.peek().kind != .newline and self.peek().kind != .eof) try self.parseExpr() else "null";
            try out.print(self.alloc, "{{ const _ns = window._zDbNs || '_zdb_default_'; let _raw = null; try {{ _raw = localStorage.getItem(_ns + String({s})); }} catch (_) {{}} window.{s} = _raw !== null ? JSON.parse(_raw) : ({s}); updateBindings(); }}\n", .{ k, out_v, def_v });
        } else if (std.mem.eql(u8, cmd, "dbHas")) {
            const out_v = self.next().text;
            const k = try self.parseExpr();
            try out.print(self.alloc, "{{ const _ns = window._zDbNs || '_zdb_default_'; let _has = false; try {{ _has = localStorage.getItem(_ns + String({s})) !== null; }} catch (_) {{}} window.{s} = _has; updateBindings(); }}\n", .{ k, out_v });
        } else if (std.mem.eql(u8, cmd, "dbDelete")) {
            const k = try self.parseExpr();
            try out.print(self.alloc, "{{ const _ns = window._zDbNs || '_zdb_default_'; try {{ localStorage.removeItem(_ns + String({s})); }} catch (_) {{}} }}\n", .{k});
        } else if (std.mem.eql(u8, cmd, "dbKeys")) {
            const out_v = self.next().text;
            try out.print(self.alloc, "{{ const _ns = window._zDbNs || '_zdb_default_'; const _ks = []; try {{ for (let i = 0; i < localStorage.length; i++) {{ const k = localStorage.key(i); if (k && k.startsWith(_ns)) _ks.push(k.slice(_ns.length)); }} }} catch (_) {{}} window.{s} = _ks; updateBindings(); }}\n", .{out_v});
        } else if (std.mem.eql(u8, cmd, "dbClear")) {
            try out.appendSlice(self.alloc, "{ const _ns = window._zDbNs || '_zdb_default_'; try { const rm = []; for (let i = 0; i < localStorage.length; i++) { const k = localStorage.key(i); if (k && k.startsWith(_ns)) rm.push(k); } rm.forEach(k => localStorage.removeItem(k)); } catch (_) {} }\n");
        } else if (std.mem.eql(u8, cmd, "barChart")) {
            const vals = try self.parseExpr();
            const labels = try self.parseExpr();
            const col = if (self.peek().kind != .newline and self.peek().kind != .eof) try self.parseExpr() else "'#f97316'";
            try out.print(self.alloc, "{{ const _c = document.querySelector('canvas'); if (_c) {{ const _g = _c.getContext('2d'), _v = ({s}) || [], _l = ({s}) || [], _col = String({s}); const W = _c.width, H = _c.height, pad = 42, plotW = W - pad * 2, plotH = H - pad * 2; const maxV = Math.max(1, ..._v.map(Number)); _g.save(); _g.strokeStyle = 'rgba(255,255,255,0.12)'; _g.lineWidth = 1; for (let s = 0; s <= 4; s++) {{ const gy = pad + (plotH * s) / 4; _g.beginPath(); _g.moveTo(pad, gy); _g.lineTo(W - pad, gy); _g.stroke(); }} const n = Math.max(1, _v.length), step = plotW / n, bw = Math.max(8, step * 0.62); _v.forEach((val, idx) => {{ const num = Number(val) || 0, bh = (num / maxV) * plotH, bx = pad + idx * step + (step - bw) / 2, by = pad + plotH - bh; _g.fillStyle = _col; _g.beginPath(); if (_g.roundRect) _g.roundRect(bx, by, bw, bh, [6, 6, 0, 0]); else _g.rect(bx, by, bw, bh); _g.fill(); _g.fillStyle = '#e5e7eb'; _g.font = '12px sans-serif'; _g.textAlign = 'center'; _g.fillText(String(num), bx + bw / 2, by - 6); if (_l[idx] !== undefined) _g.fillText(String(_l[idx]), bx + bw / 2, H - pad + 18); }}); _g.restore(); }} }}\n", .{ vals, labels, col });
        } else if (std.mem.eql(u8, cmd, "lineChart")) {
            const vals = try self.parseExpr();
            const labels = try self.parseExpr();
            const col = if (self.peek().kind != .newline and self.peek().kind != .eof) try self.parseExpr() else "'#facc15'";
            try out.print(self.alloc, "{{ const _c = document.querySelector('canvas'); if (_c) {{ const _g = _c.getContext('2d'), _v = ({s}) || [], _l = ({s}) || [], _col = String({s}); const W = _c.width, H = _c.height, pad = 42, plotW = W - pad * 2, plotH = H - pad * 2; const nums = _v.map(Number), minV = nums.length ? Math.min(...nums) : 0, maxV = nums.length ? Math.max(...nums) : 1, span = Math.max(0.0001, maxV - minV); _g.save(); _g.strokeStyle = 'rgba(255,255,255,0.12)'; _g.lineWidth = 1; for (let s = 0; s <= 4; s++) {{ const gy = pad + (plotH * s) / 4; _g.beginPath(); _g.moveTo(pad, gy); _g.lineTo(W - pad, gy); _g.stroke(); }} if (nums.length > 0) {{ const pts = nums.map((n, i) => ({{ x: pad + (nums.length === 1 ? plotW / 2 : (plotW * i) / (nums.length - 1)), y: pad + plotH - ((n - minV) / span) * plotH, n }})); _g.strokeStyle = _col; _g.lineWidth = 3; _g.beginPath(); pts.forEach((p, i) => i === 0 ? _g.moveTo(p.x, p.y) : _g.lineTo(p.x, p.y)); _g.stroke(); pts.forEach((p, i) => {{ _g.fillStyle = _col; _g.beginPath(); _g.arc(p.x, p.y, 4.5, 0, Math.PI * 2); _g.fill(); _g.fillStyle = '#e5e7eb'; _g.font = '12px sans-serif'; _g.textAlign = 'center'; _g.fillText(String(p.n), p.x, p.y - 10); if (_l[i] !== undefined) _g.fillText(String(_l[i]), p.x, H - pad + 18); }}); }} _g.restore(); }} }}\n", .{ vals, labels, col });
        } else if (std.mem.eql(u8, cmd, "pieChart")) {
            const vals = try self.parseExpr();
            const labels = try self.parseExpr();
            try out.print(self.alloc, "{{ const _c = document.querySelector('canvas'); if (_c) {{ const _g = _c.getContext('2d'), _v = (({s}) || []).map(Number), _l = ({s}) || []; const pal = ['#f97316', '#facc15', '#38bdf8', '#22c55e', '#a855f7', '#f43f5e']; const sum = _v.reduce((a, b) => a + Math.max(0, b), 0) || 1; const cx = _c.width * 0.36, cy = _c.height * 0.5, r = Math.min(cx, cy) - 24; let ang = -Math.PI / 2; _g.save(); _v.forEach((v, i) => {{ const sl = (Math.max(0, v) / sum) * Math.PI * 2, c = pal[i % pal.length]; _g.fillStyle = c; _g.beginPath(); _g.moveTo(cx, cy); _g.arc(cx, cy, r, ang, ang + sl); _g.closePath(); _g.fill(); ang += sl; const ly = 36 + i * 24, lx = _c.width * 0.66; _g.fillRect(lx, ly - 10, 12, 12); _g.fillStyle = '#e5e7eb'; _g.font = '13px sans-serif'; _g.textAlign = 'left'; _g.fillText((_l[i] !== undefined ? String(_l[i]) + ': ' : '') + String(v), lx + 18, ly); }}); _g.restore(); }} }}\n", .{ vals, labels });
        } else if (std.mem.eql(u8, cmd, "sparkline")) {
            const vals = try self.parseExpr();
            const sx = try self.parseExpr();
            const sy = try self.parseExpr();
            const sw = try self.parseExpr();
            const sh = try self.parseExpr();
            const col = if (self.peek().kind != .newline and self.peek().kind != .eof) try self.parseExpr() else "'#f97316'";
            try out.print(self.alloc, "{{ const _c = document.querySelector('canvas'); if (_c) {{ const _g = _c.getContext('2d'), _v = (({s}) || []).map(Number), x = Number({s}), y = Number({s}), w = Number({s}), h = Number({s}), _col = String({s}); if (_v.length > 1) {{ const mn = Math.min(..._v), mx = Math.max(..._v), sp = Math.max(0.0001, mx - mn); _g.save(); _g.strokeStyle = _col; _g.lineWidth = 2; _g.beginPath(); _v.forEach((n, i) => {{ const px = x + (w * i) / (_v.length - 1), py = y + h - ((n - mn) / sp) * h; i === 0 ? _g.moveTo(px, py) : _g.lineTo(px, py); }}); _g.stroke(); _g.restore(); }} }} }}\n", .{ vals, sx, sy, sw, sh, col });
        } else if (std.mem.eql(u8, cmd, "gamepadConnected")) {
            const out_v = self.next().text;
            const idx = if (self.peek().kind != .newline and self.peek().kind != .eof) try self.parseExpr() else "0";
            try out.print(self.alloc, "{{ const _pads = navigator.getGamepads ? navigator.getGamepads() : []; window.{s} = Boolean(_pads && _pads[Number({s})]); updateBindings(); }}\n", .{ out_v, idx });
        } else if (std.mem.eql(u8, cmd, "gamepadAxis")) {
            const out_v = self.next().text;
            const axis = try self.parseExpr();
            const idx = if (self.peek().kind != .newline and self.peek().kind != .eof) try self.parseExpr() else "0";
            try out.print(self.alloc, "{{ const _pads = navigator.getGamepads ? navigator.getGamepads() : []; const _p = _pads && _pads[Number({s})]; const _raw = (_p && _p.axes && _p.axes[Number({s})]) || 0; window.{s} = Math.abs(_raw) < 0.08 ? 0 : _raw; updateBindings(); }}\n", .{ idx, axis, out_v });
        } else if (std.mem.eql(u8, cmd, "gamepadButton")) {
            const out_v = self.next().text;
            const btn = try self.parseExpr();
            const idx = if (self.peek().kind != .newline and self.peek().kind != .eof) try self.parseExpr() else "0";
            try out.print(self.alloc, "{{ const _pads = navigator.getGamepads ? navigator.getGamepads() : []; const _p = _pads && _pads[Number({s})]; window.{s} = Boolean(_p && _p.buttons && _p.buttons[Number({s})]?.pressed); updateBindings(); }}\n", .{ idx, out_v, btn });
        } else if (std.mem.eql(u8, cmd, "onGamepadButton")) {
            const btn = try self.parseExpr();
            self.counter += 1;
            const fn_id = self.counter;
            try out.print(self.alloc, "async function _zGpCb_{d}() {{\n", .{fn_id});
            try self.parseBlock("end", null, null, tok, out);
            if (self.peek().kind == .ident and std.mem.eql(u8, self.peek().text, "end")) _ = self.next();
            try out.print(self.alloc, "updateBindings(); }}\n(function() {{ let _prev = false; setInterval(() => {{ const _pads = navigator.getGamepads ? navigator.getGamepads() : []; const _p = _pads && _pads[0]; const _cur = Boolean(_p && _p.buttons && _p.buttons[Number({s})]?.pressed); if (_cur && !_prev) _zGpCb_{d}(); _prev = _cur; }}, 16); }})();\n", .{ btn, fn_id });
        } else {
            const msg = try std.fmt.allocPrint(self.alloc, "Unknown command '{s}'", .{cmd});
            const hint = if (suggestCommand(cmd)) |sug|
                try std.fmt.allocPrint(self.alloc, "Did you mean '{s}'? Run `zunder docs {s}` for syntax.", .{ sug, sug })
            else
                "Check spelling (commands use camelCase). Run `zunder libs` for available commands.";
            return self.fail(tok, msg, hint);
        }
    }
};

test "new built-in commands and legacy use aliases" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const alloc = arena.allocator();
    const src =
        \\use "math"
        \\use "str"
        \\use "anim"
        \\use "canvas"
        \\use "threeD"
        \\use "particles"
        \\use "easing"
        \\use "sfx"
        \\use "camera3D"
        \\use "sprites"
        \\use "validate"
        \\use "mathPlus"
        \\use "convert"
        \\let x = 10
        \\add x 5
        \\clamp x x 0 12
        \\cToF f 20
        \\easeInQuad t 0.5
        \\isEmail ok "a@b.com"
        \\canvas c 300 200
        \\star c 100 100 5 40 20 "#fff"
        \\burst c 150 100 10 30 "#f00"
        \\scene 300 200
        \\torus "ring" 0 0 0 2 0.5 "#0ff"
        \\orbitCamera3D 1.0 5.0 2.0
    ;
    const toks = try tokenize(alloc, src);
    var c = try Compiler.init(alloc, std.testing.io, toks, ".", ".");
    var out: std.ArrayList(u8) = .empty;
    c.parseBlock(null, null, null, null, &out) catch |err| { if (c.err) |e| std.debug.print("{d}:{d} {s}\n", .{ e.line, e.col, e.message }); return err; };
    try std.testing.expect(std.mem.indexOf(u8, out.items, "TorusGeometry") != null);
    try std.testing.expect(std.mem.indexOf(u8, out.items, "window.ok =") != null);
}

test "auto-unwrap call on built-in commands" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const alloc = arena.allocator();
    const src =
        \\use "math"
        \\use "threeD"
        \\call cToF tempF 20
        \\call orbitCamera3D 1.0 5.0 2.0
    ;
    const toks = try tokenize(alloc, src);
    var c = try Compiler.init(alloc, std.testing.io, toks, ".", ".");
    var out: std.ArrayList(u8) = .empty;
    try c.parseBlock(null, null, null, null, &out);
    try std.testing.expect(std.mem.indexOf(u8, out.items, "await cToF") == null);
    try std.testing.expect(std.mem.indexOf(u8, out.items, "window.tempF =") != null);
    try std.testing.expect(std.mem.indexOf(u8, out.items, "await orbitCamera3D") == null);
}

test "beta.2 structs, dot-access, diagnostics, db, charts, gamepad, and window commands" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const alloc = arena.allocator();
    const src =
        \\use "db"
        \\use "charts"
        \\use "gamepad"
        \\use "sys"
        \\use "canvas"
        \\struct Player name hp
        \\make hero Player "Aria" 100
        \\setField hero "hp" 85
        \\let summary to "{hero.name}:{hero.hp}"
        \\setWindowSize 1024 768
        \\centerWindow
        \\setAlwaysOnTop true
        \\onFileDrop dropped
        \\    let firstDrop to dropped[0]
        \\end
        \\dbOpen "test_ns"
        \\dbSet "hero" hero
        \\dbGet loaded "hero" null
        \\canvas c 300 200
        \\list vals
        \\push vals 10
        \\push vals 20
        \\list lbls
        \\push lbls "A"
        \\push lbls "B"
        \\barChart vals lbls "#f97316"
        \\gamepadConnected hasPad
        \\gamepadAxis ax 0
    ;
    const toks = try tokenize(alloc, src);
    var comp = try Compiler.init(alloc, std.testing.io, toks, ".", ".");
    var out: std.ArrayList(u8) = .empty;
    try comp.parseBlock(null, null, null, null, &out);
    try std.testing.expect(std.mem.indexOf(u8, out.items, "window._zStruct_Player") != null);
    try std.testing.expect(std.mem.indexOf(u8, out.items, "hero.name") != null);
    try std.testing.expect(std.mem.indexOf(u8, out.items, "__zunderOnFileDrop") != null);
    try std.testing.expect(std.mem.indexOf(u8, out.items, "_zdb_") != null);
    try std.testing.expect(std.mem.indexOf(u8, out.items, "getGamepads") != null);

    const typo_toks = try tokenize(alloc, "headding \"Hi\"\n");
    var typo_comp = try Compiler.init(alloc, std.testing.io, typo_toks, ".", ".");
    var typo_out: std.ArrayList(u8) = .empty;
    try std.testing.expectError(error.SyntaxError, typo_comp.parseBlock(null, null, null, null, &typo_out));
    try std.testing.expect(typo_comp.err != null);
    try std.testing.expect(std.mem.indexOf(u8, typo_comp.err.?.hint, "heading") != null);
}
