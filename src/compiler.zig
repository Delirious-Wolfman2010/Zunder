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
        "select", "checkbox", "image", "link", "color", "bg", "cursor", "clear", "windowTitle", "progress", "divider", "badge", "theme",
    };
    for (ui_cmds) |c| if (std.mem.eql(u8, cmd, c)) return "ui";

    const canvas_cmds = [_][]const u8{ "canvas", "rect", "circle", "imageCanvas", "line", "poly", "clearCanvas", "textCanvas", "strokeRect" };
    for (canvas_cmds) |c| if (std.mem.eql(u8, cmd, c)) return "canvas";

    const three_cmds = [_][]const u8{
        "scene", "fullScene", "cube", "sphere", "pointLight", "ambientLight", "dirLight",
        "setPos", "moveObj", "rotateObj", "scaleObj", "checkHit3D", "setCamera", "lookAt", "removeObj", "setColor3D", "getPos3D", "setShadow", "setTexture3D", "setFog", "setSky", "setGlow",
    };
    for (three_cmds) |c| if (std.mem.eql(u8, cmd, c)) return "threeD";

    const input_cmds = [_][]const u8{
        "onKeyDown", "onKeyUp", "isKeyDown", "onClick", "onMove",
        "onCanvasClick", "onCanvasMove", "every", "wait",
    };
    for (input_cmds) |c| if (std.mem.eql(u8, cmd, c)) return "input";

    if (std.mem.eql(u8, cmd, "beep") or std.mem.eql(u8, cmd, "buzz") or std.mem.eql(u8, cmd, "tone") or std.mem.eql(u8, cmd, "piano") or std.mem.eql(u8, cmd, "chord") or std.mem.eql(u8, cmd, "stopAudio")) return "audio";

    const net_cmds = [_][]const u8{ "save", "load", "fetchJson", "parseJson", "toJson", "copy", "paste", "compileZunder", "openUrl", "notify", "time", "onRoute", "apiReply", "callRoute" };
    for (net_cmds) |c| if (std.mem.eql(u8, cmd, c)) return "net";

    const math_cmds = [_][]const u8{ "random", "min", "max", "abs", "sqrt", "sin", "cos", "tan", "atan2", "clamp", "lerp" };
    for (math_cmds) |c| if (std.mem.eql(u8, cmd, c)) return "math";

    const anim_cmds = [_][]const u8{ "tween", "pulse", "spring", "shake" };
    for (anim_cmds) |c| if (std.mem.eql(u8, cmd, c)) return "anim";

    const str_cmds = [_][]const u8{ "charAt", "slice", "startsWith", "indexOf", "charCode", "appendStr", "splitStr", "trimStr", "toLower", "toUpper", "replaceStr", "contains", "joinStr" };
    for (str_cmds) |c| if (std.mem.eql(u8, cmd, c)) return "str";

    const fs_cmds = [_][]const u8{ "readFile", "writeFile", "fileExists", "openFileDialog", "saveFileDialog" };
    for (fs_cmds) |c| if (std.mem.eql(u8, cmd, c)) return "fs";

    const sys_cmds = [_][]const u8{ "getArgs", "execCmd", "printLine", "exitApp" };
    for (sys_cmds) |c| if (std.mem.eql(u8, cmd, c)) return "sys";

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
        } else if (c == ' ' or c == '\t' or c == '\r') {
            i += 1;
        } else if (c == '/' and i + 1 < src.len and src[i + 1] == '/') {
            while (i < src.len and src[i] != '\n') i += 1;
        } else if (c == '"') {
            const start = i;
            i += 1;
            while (i < src.len and src[i] != '"') {
                if (src[i] == '\\' and i + 1 < src.len) i += 1;
                i += 1;
            }
            if (i < src.len) i += 1;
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
        } else if (t.kind == .number or t.kind == .ident) {
            _ = self.next();
            return t.text;
        } else if (t.kind == .op and std.mem.eql(u8, t.text, "(")) {
            _ = self.next();
            self.skipNewlines();
            const inner = try self.parseExpr();
            self.skipNewlines();
            if (self.peek().kind == .op and std.mem.eql(u8, self.peek().text, ")")) _ = self.next();
            return try std.fmt.allocPrint(self.alloc, "({s})", .{inner});
        }
        return self.fail(t, "Unexpected token in expression", "Expected a number, string, variable, or '('.");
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
        const tok = self.next();
        if (tok.kind != .ident) return self.fail(tok, "Expected a command", "Every line in Zunder starts with a command name.");
        const cmd = tok.text;
        if (std.mem.eql(u8, cmd, "end") or std.mem.eql(u8, cmd, "else") or std.mem.eql(u8, cmd, "elif") or std.mem.eql(u8, cmd, "catch")) {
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
            const builtins = [_][]const u8{ "ui", "canvas", "threeD", "input", "audio", "net", "math", "str", "fs", "sys" };
            for (builtins) |b| {
                if (std.mem.eql(u8, lib_name, b)) {
                    try self.used_libs.put(b, {});
                    if (std.mem.eql(u8, b, "threeD")) self.has_three_d = true;
                    return;
                }
            }
            if (self.used_libs.contains(lib_name)) return;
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
                self.skipNewlines();
                try out.appendSlice(self.alloc, "} catch (_err) {\n");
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
        } else if (std.mem.eql(u8, cmd, "repeat")) {
            const cnt = try self.parseExpr();
            self.skipNewlines();
            try out.print(self.alloc, "for (let _i = 0; _i < {s}; _i++) {{\n", .{cnt});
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
            try out.print(self.alloc, "{{ const _sp = document.createElement('div'); _sp.style.height = (Number({s}) || 12) + 'px'; _parent.appendChild(_sp); }}\n", .{h});
        } else if (std.mem.eql(u8, cmd, "chord")) {
            const freqs = try self.parseExpr();
            const d = try self.parseExpr();
            try out.print(self.alloc, "{{ const _parts = String({s}).split(',').map(x => Number(x.trim())).filter(n => !isNaN(n) && n > 0); window._zAC = window._zAC || new (window.AudioContext || window.webkitAudioContext)(); window._zOscs = window._zOscs || []; const _ac = window._zAC; const _now = _ac.currentTime; const _dur = Math.max(0.15, Number({s})); for (const _freq of _parts) {{ const _flt = _ac.createBiquadFilter(); _flt.type = 'lowpass'; _flt.frequency.setValueAtTime(Math.min(14000, _freq * 6), _now); _flt.frequency.exponentialRampToValueAtTime(Math.max(220, _freq * 1.8), _now + _dur); _flt.connect(_ac.destination); for (const [_mult, _type, _amp] of [[1, 'triangle', 0.14], [2, 'sine', 0.05]]) {{ const _o = _ac.createOscillator(); const _g = _ac.createGain(); _o.type = _type; _o.frequency.setValueAtTime(_freq * _mult, _now); _g.gain.setValueAtTime(0.0001, _now); _g.gain.linearRampToValueAtTime(_amp, _now + 0.008); _g.gain.exponentialRampToValueAtTime(0.0001, _now + _dur); _o.connect(_g); _g.connect(_flt); window._zOscs.push(_o); _o.onended = () => {{ window._zOscs = (window._zOscs || []).filter(x => x !== _o); }}; _o.start(_now); _o.stop(_now + _dur + 0.02); }} }} }}\n", .{ freqs, d });
        } else if (std.mem.eql(u8, cmd, "piano")) {
            const f = try self.parseExpr();
            const d = try self.parseExpr();
            try out.print(self.alloc, "{{ window._zAC = window._zAC || new (window.AudioContext || window.webkitAudioContext)(); window._zOscs = window._zOscs || []; const _ac = window._zAC; const _now = _ac.currentTime; const _freq = Math.max(20, Number({s})); const _dur = Math.max(0.15, Number({s})); const _flt = _ac.createBiquadFilter(); _flt.type = 'lowpass'; _flt.frequency.setValueAtTime(Math.min(14000, _freq * 7), _now); _flt.frequency.exponentialRampToValueAtTime(Math.max(220, _freq * 1.8), _now + _dur); _flt.connect(_ac.destination); const _partials = [[1, 'triangle', 0.22], [2, 'sine', 0.09], [3, 'sine', 0.04], [4, 'sine', 0.015]]; for (const [_mult, _type, _amp] of _partials) {{ const _o = _ac.createOscillator(); const _g = _ac.createGain(); _o.type = _type; _o.frequency.setValueAtTime(_freq * _mult, _now); _g.gain.setValueAtTime(0.0001, _now); _g.gain.linearRampToValueAtTime(_amp, _now + 0.008); _g.gain.exponentialRampToValueAtTime(_amp * 0.35, _now + Math.min(0.25, _dur * 0.3)); _g.gain.exponentialRampToValueAtTime(0.0001, _now + _dur); _o.connect(_g); _g.connect(_flt); window._zOscs.push(_o); _o.onended = () => {{ window._zOscs = (window._zOscs || []).filter(x => x !== _o); }}; _o.start(_now); _o.stop(_now + _dur + 0.02); }} }}\n", .{ f, d });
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
        } else {
            const msg = try std.fmt.allocPrint(self.alloc, "Unknown command '{s}'", .{cmd});
            return self.fail(tok, msg, "Check spelling (commands use camelCase). Run `zunder libs` for available commands.");
        }
    }
};
