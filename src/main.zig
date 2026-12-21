const cmd_docs = @import("command_docs.zig");
const std = @import("std");
const compiler = @import("compiler.zig");

const VERSION = std.mem.trim(u8, @embedFile("VERSION"), " \r\n");
const CYAN = "\x1b[96m";
const GREEN = "\x1b[92m";
const YELLOW = "\x1b[93m";
const RED = "\x1b[91m";
const BOLD = "\x1b[1m";
const RESET = "\x1b[0m";

fn getRepoDir(io: std.Io, alloc: std.mem.Allocator) ![]const u8 {
    const exe_path = try std.process.executablePathAlloc(io, alloc);
    const bin_dir = std.fs.path.dirname(exe_path) orelse ".";
    const parent = std.fs.path.dirname(bin_dir) orelse ".";
    if (std.mem.endsWith(u8, parent, "zig-out")) {
        return std.fs.path.dirname(parent) orelse ".";
    }
    const style_check = try std.fmt.allocPrint(alloc, "{s}/src/style.css", .{parent});
    if (std.Io.Dir.cwd().access(io, style_check, .{})) |_| {
        return parent;
    } else |_| {}
    if (std.c.getenv("HOME")) |home_ptr| {
        const home = std.mem.span(home_ptr);
        const share_dir = try std.fmt.allocPrint(alloc, "{s}/.local/share/zunder", .{home});
        const share_style = try std.fmt.allocPrint(alloc, "{s}/src/style.css", .{share_dir});
        if (std.Io.Dir.cwd().access(io, share_style, .{})) |_| {
            return share_dir;
        } else |_| {}
    }
    return parent;
}

fn resolveZunderSrc(io: std.Io, alloc: std.mem.Allocator, raw_opt: ?[]const u8) ![]const u8 {
    const cwd = std.Io.Dir.cwd();
    if (raw_opt) |raw| {
        if (cwd.access(io, raw, .{})) |_| return raw else |_| {}
        if (!std.mem.endsWith(u8, raw, ".zndr") and !std.mem.endsWith(u8, raw, ".zunder")) {
            const zndr = try std.fmt.allocPrint(alloc, "{s}.zndr", .{raw});
            if (cwd.access(io, zndr, .{})) |_| return zndr else |_| {}
            const zunder = try std.fmt.allocPrint(alloc, "{s}.zunder", .{raw});
            if (cwd.access(io, zunder, .{})) |_| return zunder else |_| {}
        }
        return raw;
    }
    if (cwd.access(io, "app.zndr", .{})) |_| return "app.zndr" else |_| {}
    return "app.zunder";
}

fn compileFileToHtml(io: std.Io, alloc: std.mem.Allocator, src_path: []const u8, repo_dir: []const u8, de: bool) ![]const u8 {
    const cwd = std.Io.Dir.cwd();
    const src = try cwd.readFileAlloc(io, src_path, alloc, .limited(4 * 1024 * 1024));
    const toks = try compiler.tokenize(alloc, src);
    const base_dir = std.fs.path.dirname(src_path) orelse ".";
    var comp = try compiler.Compiler.init(alloc, io, toks, base_dir, repo_dir);
    var js_body: std.ArrayList(u8) = .empty;
    comp.parseBlock(null, null, null, null, &js_body) catch {
        if (comp.err) |e| {
            const hdr = if (de) "Zunder Kompilierungsfehler:" else "Zunder Compile Error:";
            const hlbl = if (de) "Hinweis:" else "Hint:";
            std.debug.print("\n{s}{s}{s}{s} {s}{s}{s}\n  {s}--> {s}:{d}:{d}{s}\n  {s}{s}{s}{s} {s}\n\n", .{
                RED, BOLD, hdr, RESET, BOLD, e.message, RESET, CYAN, src_path, e.line, e.col, RESET, YELLOW, BOLD, hlbl, RESET, e.hint,
            });
        }
        return error.CompileFailed;
    };

    const css_path = try std.fmt.allocPrint(alloc, "{s}/src/style.css", .{repo_dir});
    const css = cwd.readFileAlloc(io, css_path, alloc, .limited(512 * 1024)) catch "";

    var three_tag: []const u8 = "";
    if (comp.has_three_d) {
        const tpath = try std.fmt.allocPrint(alloc, "{s}/src/lib/three.min.js", .{repo_dir});
        if (cwd.readFileAlloc(io, tpath, alloc, .limited(2 * 1024 * 1024))) |tjs| {
            const b64_len = std.base64.standard.Encoder.calcSize(tjs.len);
            const b64_buf = try alloc.alloc(u8, b64_len);
            _ = std.base64.standard.Encoder.encode(b64_buf, tjs);
            three_tag = try std.fmt.allocPrint(alloc, "<script src=\"data:text/javascript;base64,{s}\"></script>", .{b64_buf});
        } else |_| {}
    }

    var updates: std.ArrayList(u8) = .empty;
    var it = comp.bound_vars.keyIterator();
    while (it.next()) |k| {
        try updates.print(alloc, 
            "const el_{s}=document.getElementById('bind-{s}');if(el_{s})el_{s}.innerText={s};document.querySelectorAll('[data-bind=\"{s}\"]').forEach(b=>b.innerText={s});const ed_{s}=document.getElementById('ed-{s}');if(ed_{s})ed_{s}.value={s};document.querySelectorAll('[data-ph=\"{s}\"]').forEach(e=>e.placeholder={s});const fr_{s}=document.getElementById('frame-{s}');if(fr_{s})fr_{s}.srcdoc={s};",
            .{ k.*, k.*, k.*, k.*, k.*, k.*, k.*, k.*, k.*, k.*, k.*, k.*, k.*, k.*, k.*, k.*, k.*, k.*, k.* },
        );
    }

    return std.fmt.allocPrint(alloc,
        \\<!DOCTYPE html><html><head><meta charset="UTF-8"><title>{s}</title>{s}<style>{s}</style></head>
        \\<body><script>
        \\window.zunderGoTo=function(id){{window.location.hash=id;document.querySelectorAll('.zunder-page').forEach(p=>p.classList.remove('active'));const el=document.getElementById('page-'+id);if(el)el.classList.add('active');}};
        \\window.zunderLang='{s}';window._zKeys={{}};if(typeof window.addEventListener==='function')window.addEventListener('keydown',e=>{{if((e.code==='Space'||e.key===' '||e.key==='ArrowUp'||e.key==='ArrowDown'||e.key==='ArrowLeft'||e.key==='ArrowRight')&&!(e.target&&(/^(INPUT|TEXTAREA|SELECT)$/.test(e.target.tagName)||e.target.isContentEditable))){{e.preventDefault();}}window._zKeys[e.key.toLowerCase()]=true;}});window.addEventListener('keyup',e=>{{window._zKeys[e.key.toLowerCase()]=false;}});
        \\function updateBindings(){{ if (window._zDyn) {{ for (const _f of window._zDyn) _f(); }}{s}}}
        \\(async function(){{
        \\{s}
        \\}})();
        \\;(function(){{if(window.__ti84Keys)return;window.__ti84Keys=true;window.__ti84Ans=0;window.__ti84Vars={{}};window.__ti84LastVar='';window.__ti84Rcl=function(){{var s=String(window.exprText||'');var m=s.match(/([A-Z])$/);var k=m?m[1]:window.__ti84LastVar;if(!k)return false;var val=String(Number(window.__ti84Vars[k])||0);window.exprText=m?(s.slice(0,-1)+val):(s+val);if(typeof updateBindings==='function')updateBindings();if(typeof window.renderScreen==='function')window.renderScreen();return true;}};window.__ti84Tokens=['asin(','acos(','atan(','sqrt(','sin(','cos(','tan(','log(','ln(','abs(','Ans','√{{'];window.__ti84Format=function(v){{if(typeof v!=='number'||!isFinite(v))return 0;if(Math.abs(v)<1e-12)return 0;var g=Number(v.toPrecision(12));if(Math.abs(g)<1e-12)return 0;var dm=String(window.decMode||'DEC-10').toUpperCase();if(dm==='FIX4')return Number(g.toFixed(4));if(dm==='SCI')return Number(g.toExponential(6));return Number(g.toPrecision(10));}};window.__ti84Trig=function(fn,v){{var deg=String(window.angleMode||'RAD').toUpperCase()==='DEG';var r=deg?(v*Math.PI/180):v;if(fn==='sin')return Math.sin(r);if(fn==='cos')return Math.cos(r);if(fn==='tan'){{if(deg&&Math.abs(((v%180)+180)%180-90)<1e-12)return NaN;return Math.tan(r);}}var inv=fn==='asin'?Math.asin(v):fn==='acos'?Math.acos(v):Math.atan(v);return deg?(inv*180/Math.PI):inv;}};window.__ti84PopToken=function(){{if(typeof window.exprText!=='string'||!window.exprText.length)return false;for(var i=0;i<window.__ti84Tokens.length;i++){{var tk=window.__ti84Tokens[i];if(window.exprText.endsWith(tk)){{window.exprText=window.exprText.slice(0,-tk.length);if(typeof updateBindings==='function')updateBindings();if(typeof window.renderScreen==='function')window.renderScreen();return true;}}}}return false;}};window.__ti84Eval=function(raw,xv){{try{{var s=String(raw==null?'':raw).trim();if(!s)return 0;var storeVar=null;var sm=s.match(/^(.*?)(?:->|→)\s*([A-Z])$/);if(sm){{s=sm[1].trim();storeVar=sm[2];}}s=s.replace(/×/g,'*').replace(/÷/g,'/').replace(/−/g,'-');s=s.replace(/[\u03c0\u03a0\u220f]/g,' pi ');s=s.replace(/\u221a/g,'√');s=s.replace(/\{{/g,'(').replace(/\}}/g,')');s=s.replace(/√\s*(?!\()(pi|Ans|e|X|x|[A-Z]|[0-9]*\.?[0-9]+)/g,'√($1)');s=s.replace(/√/g,'sqrt');s=s.replace(/\bAns\b/gi,'('+(Number(window.__ti84Ans)||0)+')');s=s.replace(/\bpi\b/gi,'(Math.PI)');s=s.replace(/\bX\b/g,'('+(Number(xv)||0)+')');s=s.replace(/\bx\b/g,'('+(Number(xv)||0)+')');s=s.replace(/\be\b/g,'(Math.E)');s=s.replace(/\b([A-WYZ])\b/g,function(_,ch){{return '('+(Number(window.__ti84Vars[ch])||0)+')';}});s=s.replace(/\b(asin|acos|atan|sin|cos|tan)\s*\(/g,'window.__ti84Trig("$1",');s=s.replace(/\blog\b/g,'Math.log10').replace(/\bln\b/g,'Math.log');s=s.replace(/\bsqrt\b/g,'Math.sqrt').replace(/\babs\b/g,'Math.abs');s=s.replace(/(\d|\))\s*(?=\(|Math\.|window\.)/g,'$1*');s=s.replace(/\)\s*(?=\d|\()/g,')*');s=s.replace(/\^/g,'**');var bal=0,clean='';for(var i=0;i<s.length;i++){{var ch=s[i];if(ch==='('){{bal++;clean+=ch;}}else if(ch===')'){{if(bal>0){{bal--;clean+=ch;}}}}else clean+=ch;}}while(bal>0){{clean+=')';bal--;}}var rawVal=Function('return ('+clean+');')();if(typeof rawVal!=='number'||!isFinite(rawVal)){{window.evalErr=1;return 0;}}var out=window.__ti84Format(rawVal);if(storeVar){{window.__ti84Vars[storeVar]=out;window.__ti84LastVar=storeVar;}}window.__ti84Ans=out;window.evalErr=0;return out;}}catch(_e){{window.evalErr=1;return 0;}}}};if(typeof setInterval==='function')setInterval(function(){{if(typeof window.exprText==='string'&&window.exprText.endsWith('RCL')){{window.exprText=window.exprText.slice(0,-3);if(window.__ti84Rcl)window.__ti84Rcl();}}if(typeof window.evalFormula==='function'&&!window.evalFormula.__ti84Wrapped){{var _wf=function(expr,xv){{return window.__ti84Eval(expr,xv);}};_wf.__ti84Wrapped=true;window.evalFormula=_wf;}}else if(false){{var fn=function(src,xv){{return window.__ti84Eval(src,xv);}};fn.__ti84Wrapped=true;window.evalFormula=fn;}}}},50);if(typeof window.addEventListener==='function')window.addEventListener('keydown',function(e){{if(!document.querySelector('#canvas-graph'))return;var t=(e.target&&e.target.tagName)||'';if(t==='INPUT'||t==='TEXTAREA')return;var press=function(l){{var bs=document.querySelectorAll('button');for(var i=0;i<bs.length;i++){{if((bs[i].textContent||'').trim()===l){{e.preventDefault();bs[i].click();return true;}}}}return false;}};var k=e.key,c=e.code||'';if(k==='ArrowUp')return press('▲');if(k==='ArrowDown')return press('▼');if(k==='ArrowLeft')return press('◀');if(k==='ArrowRight')return press('▶');if(k==='Enter'||c==='NumpadEnter')return press('ENTER');if(k==='Backspace'){{if(window.__ti84PopToken&&window.__ti84PopToken()){{e.preventDefault();return true;}}return press('DEL');}}if(k==='Delete'||k==='Escape')return press('CLEAR');if((k>='0'&&k<='9')||(c.indexOf('Numpad')===0&&k.length===1&&k>='0'&&k<='9'))return press(k);if(k==='.'||c==='NumpadDecimal')return press('.');if(k==='+'||c==='NumpadAdd')return press('+');if(k==='-'||c==='NumpadSubtract')return press('−');if(k==='*'||c==='NumpadMultiply')return press('×');if(k==='/'||c==='NumpadDivide')return press('÷');if(k==='^')return press('^');if(k==='(')return press('(');if(k===')')return press(')');if(k===',')return press(',');}},true);}})();</script></body></html>
    , .{ comp.title, three_tag, css, if (de) "de_DE" else "en_US", updates.items, js_body.items });
}

fn resolveRuntimeBin(io: std.Io, alloc: std.mem.Allocator, repo_dir: []const u8) ![]const u8 {
    const app_bin = try std.fmt.allocPrint(alloc, "{s}/bin/ZunderRuntime.app/Contents/MacOS/zunder-runtime", .{repo_dir});
    std.Io.Dir.cwd().access(io, app_bin, .{}) catch return std.fmt.allocPrint(alloc, "{s}/bin/zunder-runtime", .{repo_dir});
    return app_bin;
}

fn launchAppWindow(io: std.Io, alloc: std.mem.Allocator, html_path: []const u8, title: []const u8, repo_dir: []const u8) !void {
    const rt = try resolveRuntimeBin(io, alloc, repo_dir);
    const ico = try std.fmt.allocPrint(alloc, "{s}/src/assets/default-icon.png", .{repo_dir});
    _ = try std.process.spawn(io, .{ .argv = &.{ rt, html_path, title, ico }, .stdin = .ignore, .stdout = .ignore, .stderr = .ignore });
}

fn exportNativeApp(io: std.Io, alloc: std.mem.Allocator, src_path: []const u8, app_name: []const u8, custom_icon: ?[]const u8, repo_dir: []const u8, de: bool) !void {
    const cwd = std.Io.Dir.cwd();
    const html = try compileFileToHtml(io, alloc, src_path, repo_dir, de);
    const app_dir = try std.fmt.allocPrint(alloc, "{s}.app", .{app_name});
    cwd.deleteTree(io, app_dir) catch {};
    const macos_dir = try std.fmt.allocPrint(alloc, "{s}/Contents/MacOS", .{app_dir});
    const res_dir = try std.fmt.allocPrint(alloc, "{s}/Contents/Resources", .{app_dir});
    try cwd.createDirPath(io, macos_dir);
    try cwd.createDirPath(io, res_dir);

    const rt_src = try std.fmt.allocPrint(alloc, "{s}/bin/zunder-runtime", .{repo_dir});
    const rt_dst = try std.fmt.allocPrint(alloc, "{s}/{s}", .{ macos_dir, app_name });
    try cwd.copyFile(rt_src, cwd, rt_dst, io, .{});

    const html_dst = try std.fmt.allocPrint(alloc, "{s}/index.html", .{res_dir});
    try cwd.writeFile(io, .{ .sub_path = html_dst, .data = html });

    const icon_png = custom_icon orelse try std.fmt.allocPrint(alloc, "{s}/src/assets/default-icon.png", .{repo_dir});
    var icon_entry: []const u8 = "";
    if (cwd.access(io, icon_png, .{})) |_| {
        const iset = "/tmp/zunder_export.iconset";
        cwd.deleteTree(io, iset) catch {};
        try cwd.createDirPath(io, iset);
        const sizes = [_][]const u8{ "16", "32", "128", "256", "512" };
        for (sizes) |sz| {
            const out_p = try std.fmt.allocPrint(alloc, "{s}/icon_{s}x{s}.png", .{ iset, sz, sz });
            _ = try std.process.run(alloc, io, .{ .argv = &.{ "sips", "-z", sz, sz, icon_png, "--out", out_p } });
        }
        const icns_dst = try std.fmt.allocPrint(alloc, "{s}/AppIcon.icns", .{res_dir});
        _ = try std.process.run(alloc, io, .{ .argv = &.{ "iconutil", "-c", "icns", iset, "-o", icns_dst } });
        icon_entry = "<key>CFBundleIconFile</key><string>AppIcon</string>";
    } else |_| {}

    const plist = try std.fmt.allocPrint(alloc,
        \\<?xml version="1.0" encoding="UTF-8"?>
        \\<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://apple.com">
        \\<plist version="1.0"><dict>
        \\<key>CFBundleExecutable</key><string>{s}</string>
        \\<key>CFBundleIdentifier</key><string>com.zunder.{s}</string>
        \\<key>CFBundleName</key><string>{s}</string>
        \\<key>CFBundleVersion</key><string>1.0</string>
        \\<key>CFBundleShortVersionString</key><string>1.0</string>
        \\<key>CFBundlePackageType</key><string>APPL</string>
        \\{s}
        \\</dict></plist>
    , .{ app_name, app_name, app_name, icon_entry });
    const plist_dst = try std.fmt.allocPrint(alloc, "{s}/Contents/Info.plist", .{app_dir});
    try cwd.writeFile(io, .{ .sub_path = plist_dst, .data = plist });

    if (cwd.access(io, icon_png, .{})) |_| {
        const png_dst = try std.fmt.allocPrint(alloc, "{s}/AppIcon.png", .{res_dir});
        try cwd.copyFile(icon_png, cwd, png_dst, io, .{});
    } else |_| {}
    _ = try std.process.run(alloc, io, .{ .argv = &.{ "chmod", "+x", rt_dst } });
    _ = std.process.run(alloc, io, .{ .argv = &.{ "codesign", "--force", "--deep", "--sign", "-", app_dir } }) catch {};
    _ = std.process.run(alloc, io, .{ .argv = &.{ "/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister", "-f", app_dir } }) catch {};
    _ = try std.process.run(alloc, io, .{ .argv = &.{ "touch", app_dir } });
    std.debug.print("{s}✓{s} Exported native app bundle: {s}{s}{s}\n", .{ GREEN, RESET, CYAN, app_dir, RESET });
}

fn jsonEscape(alloc: std.mem.Allocator, raw: []const u8) ![]const u8 {
    var out: std.ArrayList(u8) = .empty;
    for (raw) |ch| {
        switch (ch) {
            '"' => try out.appendSlice(alloc, "\\\""),
            '\\' => try out.appendSlice(alloc, "\\\\"),
            '\n' => try out.appendSlice(alloc, "\\n"),
            '\r' => try out.appendSlice(alloc, "\\r"),
            '\t' => try out.appendSlice(alloc, "\\t"),
            else => try out.append(alloc, ch),
        }
    }
    return out.toOwnedSlice(alloc);
}

fn jsonUnescape(alloc: std.mem.Allocator, raw: []const u8) ![]const u8 {
    var out: std.ArrayList(u8) = .empty;
    var i: usize = 0;
    while (i < raw.len) : (i += 1) {
        if (raw[i] == '\\' and i + 1 < raw.len) {
            i += 1;
            switch (raw[i]) {
                'n' => try out.append(alloc, '\n'),
                'r' => try out.append(alloc, '\r'),
                't' => try out.append(alloc, '\t'),
                '"' => try out.append(alloc, '"'),
                '\\' => try out.append(alloc, '\\'),
                else => try out.append(alloc, raw[i]),
            }
        } else {
            try out.append(alloc, raw[i]);
        }
    }
    return out.toOwnedSlice(alloc);
}

fn extractJsonField(alloc: std.mem.Allocator, body: []const u8, key: []const u8) ![]const u8 {
    const needle = try std.fmt.allocPrint(alloc, "\"{s}\":\"", .{key});
    if (std.mem.indexOf(u8, body, needle)) |idx| {
        const start = idx + needle.len;
        var end = start;
        while (end < body.len) : (end += 1) {
            if (body[end] == '\\') {
                end += 1;
            } else if (body[end] == '"') break;
        }
        return jsonUnescape(alloc, body[start..end]);
    }
    return "";
}

fn runStudioBridge(io: std.Io, alloc: std.mem.Allocator, repo_dir: []const u8) !void {
    const addr = try std.Io.net.IpAddress.parse("127.0.0.1", 8420);
    var server = addr.listen(io, .{ .reuse_address = true }) catch |err| {
        if (err == error.AddressInUse) return;
        return err;
    };
    defer server.deinit(io);

    while (true) {
        const stream = server.accept(io) catch continue;
        defer stream.close(io);

        var req_buf: std.ArrayList(u8) = .empty;
        var tmp: [8192]u8 = undefined;
        var slices = [_][]u8{&tmp};
        var content_len: usize = 0;
        var header_end: ?usize = null;

        while (true) {
            const n = stream.read(io, &slices) catch break;
            if (n == 0) break;
            try req_buf.appendSlice(alloc, tmp[0..n]);
            if (header_end == null) {
                if (std.mem.indexOf(u8, req_buf.items, "\r\n\r\n")) |he| {
                    header_end = he + 4;
                    if ((std.mem.indexOf(u8, req_buf.items[0..he], "Content-Length:") orelse std.mem.indexOf(u8, req_buf.items[0..he], "content-length:"))) |cli| {
                        var ls = cli + 15;
                        while (ls < he and req_buf.items[ls] == ' ') ls += 1;
                        var le = ls;
                        while (le < he and std.ascii.isDigit(req_buf.items[le])) le += 1;
                        content_len = std.fmt.parseInt(usize, req_buf.items[ls..le], 10) catch 0;
                    }
                }
            }
            if (header_end) |he| {
                if (req_buf.items.len >= he + content_len) break;
            }
        }

        const req = req_buf.items;
        if (req.len == 0) continue;

        var wbuf: [4096]u8 = undefined;
        var sw = stream.writer(io, &wbuf);

        if (std.mem.startsWith(u8, req, "OPTIONS")) {
            const opt = "HTTP/1.1 200 OK\r\nAccess-Control-Allow-Origin: *\r\nAccess-Control-Allow-Methods: POST, OPTIONS\r\nAccess-Control-Allow-Headers: *\r\nContent-Length: 0\r\n\r\n";
            sw.interface.writeAll(opt) catch {};
            sw.interface.flush() catch {};
            continue;
        }

        const he = header_end orelse continue;
        const body = req[he..];
        const cwd = std.Io.Dir.cwd();

        if (std.mem.indexOf(u8, req[0..he], "/api/ping")) |_| {
            const jr = "{\"ok\":true,\"pong\":true,\"runtime\":\"zunder\"}";
            const hr = try std.fmt.allocPrint(alloc, "HTTP/1.1 200 OK\r\nContent-Type: application/json\r\nAccess-Control-Allow-Origin: *\r\nContent-Length: {d}\r\n\r\n{s}", .{ jr.len, jr });
            sw.interface.writeAll(hr) catch {};
            sw.interface.flush() catch {};
            continue;
        } else if (std.mem.indexOf(u8, req[0..he], "/api/echo")) |_| {
            const esc = try jsonEscape(alloc, body);
            const jr = try std.fmt.allocPrint(alloc, "{{\"ok\":true,\"echo\":\"{s}\"}}", .{esc});
            const hr = try std.fmt.allocPrint(alloc, "HTTP/1.1 200 OK\r\nContent-Type: application/json\r\nAccess-Control-Allow-Origin: *\r\nContent-Length: {d}\r\n\r\n{s}", .{ jr.len, jr });
            sw.interface.writeAll(hr) catch {};
            sw.interface.flush() catch {};
            continue;
        } else if (std.mem.indexOf(u8, req[0..he], "POST /fs/read")) |_| {
            const p = try extractJsonField(alloc, body, "path");
            const data = cwd.readFileAlloc(io, p, alloc, .limited(8 * 1024 * 1024)) catch "";
            const esc = try jsonEscape(alloc, data);
            const jr = try std.fmt.allocPrint(alloc, "{{\"ok\":true,\"data\":\"{s}\"}}", .{esc});
            const hr = try std.fmt.allocPrint(alloc, "HTTP/1.1 200 OK\r\nContent-Type: application/json\r\nAccess-Control-Allow-Origin: *\r\nContent-Length: {d}\r\n\r\n{s}", .{ jr.len, jr });
            sw.interface.writeAll(hr) catch {};
            sw.interface.flush() catch {};
            continue;
        } else if (std.mem.indexOf(u8, req[0..he], "POST /fs/write")) |_| {
            const p = try extractJsonField(alloc, body, "path");
            const d = try extractJsonField(alloc, body, "data");
            cwd.writeFile(io, .{ .sub_path = p, .data = d }) catch {};
            const jr = "{\"ok\":true}";
            const hr = try std.fmt.allocPrint(alloc, "HTTP/1.1 200 OK\r\nContent-Type: application/json\r\nAccess-Control-Allow-Origin: *\r\nContent-Length: {d}\r\n\r\n{s}", .{ jr.len, jr });
            sw.interface.writeAll(hr) catch {};
            sw.interface.flush() catch {};
            continue;
        } else if (std.mem.indexOf(u8, req[0..he], "POST /fs/exists")) |_| {
            const p = try extractJsonField(alloc, body, "path");
            const ex = if (cwd.access(io, p, .{})) |_| true else |_| false;
            const jr = if (ex) "{\"exists\":true}" else "{\"exists\":false}";
            const hr = try std.fmt.allocPrint(alloc, "HTTP/1.1 200 OK\r\nContent-Type: application/json\r\nAccess-Control-Allow-Origin: *\r\nContent-Length: {d}\r\n\r\n{s}", .{ jr.len, jr });
            sw.interface.writeAll(hr) catch {};
            sw.interface.flush() catch {};
            continue;
        } else if (std.mem.indexOf(u8, req[0..he], "POST /sys/exec")) |_| {
            const c = try extractJsonField(alloc, body, "cmd");
            const res = std.process.run(alloc, io, .{ .argv = &.{ "/bin/zsh", "-c", c } }) catch null;
            const out_s = if (res) |r| r.stdout else "";
            const esc = try jsonEscape(alloc, out_s);
            const jr = try std.fmt.allocPrint(alloc, "{{\"ok\":true,\"out\":\"{s}\"}}", .{esc});
            const hr = try std.fmt.allocPrint(alloc, "HTTP/1.1 200 OK\r\nContent-Type: application/json\r\nAccess-Control-Allow-Origin: *\r\nContent-Length: {d}\r\n\r\n{s}", .{ jr.len, jr });
            sw.interface.writeAll(hr) catch {};
            sw.interface.flush() catch {};
            continue;
        } else if (std.mem.indexOf(u8, req[0..he], "POST /sys/print")) |_| {
            const t = try extractJsonField(alloc, body, "text");
            std.debug.print("{s}\n", .{t});
            const jr = "{\"ok\":true}";
            const hr = try std.fmt.allocPrint(alloc, "HTTP/1.1 200 OK\r\nContent-Type: application/json\r\nAccess-Control-Allow-Origin: *\r\nContent-Length: {d}\r\n\r\n{s}", .{ jr.len, jr });
            sw.interface.writeAll(hr) catch {};
            sw.interface.flush() catch {};
            continue;
        } else if (std.mem.indexOf(u8, req[0..he], "POST /sys/exit")) |_| {
            var exit_code: u8 = 0;
            if (std.mem.indexOf(u8, body, "\"code\":")) |ci| {
                var num_start = ci + 7;
                while (num_start < body.len and body[num_start] == ' ') : (num_start += 1) {}
                var num_end = num_start;
                while (num_end < body.len and body[num_end] >= '0' and body[num_end] <= '9') : (num_end += 1) {}
                if (num_end > num_start) {
                    const parsed = std.fmt.parseInt(u32, body[num_start..num_end], 10) catch 0;
                    exit_code = @intCast(@min(parsed, 255));
                }
            }
            const jr = "{\"ok\":true}";
            const hr = try std.fmt.allocPrint(alloc, "HTTP/1.1 200 OK\r\nContent-Type: application/json\r\nAccess-Control-Allow-Origin: *\r\nContent-Length: {d}\r\n\r\n{s}", .{ jr.len, jr });
            sw.interface.writeAll(hr) catch {};
            sw.interface.flush() catch {};
            std.process.exit(exit_code);
        }
        const popup = std.mem.indexOf(u8, body, "\"popup\":true") != null or std.mem.indexOf(u8, body, "\"popup\": true") != null;

        var src_code: []const u8 = "";
        if (std.mem.indexOf(u8, body, "\"code\":\"")) |ci| {
            const cstart = ci + 8;
            var cend = cstart;
            while (cend < body.len) : (cend += 1) {
                if (body[cend] == '\\') {
                    cend += 1;
                } else if (body[cend] == '"') break;
            }
            src_code = try jsonUnescape(alloc, body[cstart..cend]);
        }

        try cwd.writeFile(io, .{ .sub_path = "/tmp/zunder_studio_buf.zunder", .data = src_code });
        const html = compileFileToHtml(io, alloc, "/tmp/zunder_studio_buf.zunder", repo_dir, false) catch blk: {
            const toks = compiler.tokenize(alloc, src_code) catch break :blk "<pre style='color:#f97316;background:#141414;padding:16px;font-family:monospace;'>Compile error - check syntax.</pre>";
            var ec = compiler.Compiler.init(alloc, io, toks, repo_dir, repo_dir) catch break :blk "<pre style='color:#f97316;background:#141414;padding:16px;font-family:monospace;'>Compile error - check syntax.</pre>";
            var eb: std.ArrayList(u8) = .empty;
            ec.parseBlock(null, null, null, null, &eb) catch {};
            if (ec.err) |ce| {
                break :blk try std.fmt.allocPrint(alloc, "<pre style='color:#f97316;background:#141414;padding:16px;font-family:monospace;white-space:pre-wrap;'>Zunder Compile Error (line {d}:{d}): {s}\nHint: {s}</pre>", .{ ce.line, ce.col, ce.message, ce.hint });
            }
            break :blk "<pre style='color:#f97316;background:#141414;padding:16px;font-family:monospace;'>Compile error - check syntax.</pre>";
        };

        if (popup) {
            try cwd.writeFile(io, .{ .sub_path = "/tmp/zunder_studio_pop.html", .data = html });
            try launchAppWindow(io, alloc, "/tmp/zunder_studio_pop.html", "Zunder Preview", repo_dir);
        }

        const esc_html = try jsonEscape(alloc, html);
        const json_resp = try std.fmt.allocPrint(alloc, "{{\"ok\":true,\"html\":\"{s}\"}}", .{esc_html});
        const http_resp = try std.fmt.allocPrint(alloc, "HTTP/1.1 200 OK\r\nContent-Type: application/json\r\nAccess-Control-Allow-Origin: *\r\nContent-Length: {d}\r\n\r\n{s}", .{ json_resp.len, json_resp });
        sw.interface.writeAll(http_resp) catch {};
        sw.interface.flush() catch {};
    }
}

fn suggestCommand(bad: []const u8) ?[]const u8 {
    const cmds = [_][]const u8{
        "help", "version", "new", "run", "runScript", "build", "bundle", "exportApp",
        "check", "test", "libs", "docs", "examples", "studio",
        "doctor", "update", "devBuild", "clean",
    };
    for (cmds) |c| {
        if (bad.len >= 2 and std.mem.startsWith(u8, c, bad)) return c;
    }
    return null;
}

fn printTopicHelp(topic: []const u8, de: bool) void {
    const entries = [_][3][]const u8{
        .{ "new", "zunder new, -n <projectName> — Scaffold a new Zunder project folder with app.zndr.", "zunder new, -n <projectName> — Erstellt einen neuen Zunder-Projektordner mit app.zndr." },
        .{ "runScript", "zunder runScript, -rS <file.zndr> [args...] — Run a Zunder script headlessly in Terminal without a GUI window.", "zunder runScript, -rS <datei.zndr> [args...] — Fuehrt ein Zunder-Skript direkt im Terminal ohne Fenster aus." },
        .{ "run", "zunder run, -r [file] — Compile and launch a .zunder/.zndr file in a native window.", "zunder run, -r [datei] — Kompiliert und startet eine .zunder/.zndr-Datei im Fenster." },
        .{ "build", "zunder build, -b [file] — Compile source file to index.html.", "zunder build, -b [datei] — Kompiliert die Quelldatei in index.html." },
        .{ "bundle", "zunder bundle, -B <file> [out] — Export a standalone single-file HTML bundle.", "zunder bundle, -B <datei> [ziel] — Exportiert eine eigenstaendige HTML-Einzeldatei." },
        .{ "exportApp", "zunder exportApp, -eA <file> [Name] [icon.png] — Build a native desktop .app executable.", "zunder exportApp, -eA <datei> [Name] [icon.png] — Erstellt ein natives Desktop-Programm (.app)." },
        .{ "studio", "zunder studio, -s [--lang de_DE] — Launch Zunder Studio with live side-by-side preview.", "zunder studio, -s [--lang de_DE] — Startet Zunder Studio mit Live-Vorschau." },
        .{ "examples", "zunder examples, -e [name] — List all built-in examples or launch one by name.", "zunder examples, -e [name] — Listet Beispielprogramme auf oder startet eines direkt." },
        .{ "libs", "zunder libs, -l — List all built-in modules and Zunder libraries.", "zunder libs, -l — Listet alle integrierten Module und Zunder-Bibliotheken auf." },
        .{ "check", "zunder check, -c [file] — Validate syntax without generating HTML.", "zunder check, -c [datei] — Prueft die Syntax, ohne HTML zu erzeugen." },
        .{ "test", "zunder test, -t — Run automated compiler tests across all libraries and examples.", "zunder test, -t — Fuehrt automatisierte Tests fuer alle Bibliotheken & Beispiele aus." },
        .{ "doctor", "zunder doctor, -d — Check Zunder compiler, runtime, and installation health.", "zunder doctor, -d — Prueft Compiler-, Laufzeit- und Installationsstatus." },
        .{ "update", "zunder update, -u — Pull latest changes and rebuild Zunder CLI & VS Code extension.", "zunder update, -u — Ruft Aktualisierungen ab und baut Zunder CLI & Erweiterung neu." },
        .{ "devBuild", "zunder devBuild, -dB — Run update, test suite, and launch Zunder Studio.", "zunder devBuild, -dB — Fuehrt Update, Tests und Zunder Studio nacheinander aus." },
        .{ "version", "zunder version, -v — Print the installed Zunder version and compiler details.", "zunder version, -v — Zeigt die installierte Zunder-Version und Compiler-Details an." },
        .{ "clean", "zunder clean, -C — Remove compiled index.html and dist.html files.", "zunder clean, -C — Entfernt erzeugte index.html- und dist.html-Dateien." },
        .{ "use", "use \"lib\" — Import a built-in module (ui, canvas, threeD, input, audio, net, math) or library.", "use \"lib\" — Importiert ein Modul (ui, canvas, threeD, input, audio, net, math) oder eine Bibliothek." },
        .{ "let", "let x = 10 (or: let x to 10) — Create or update a variable.", "let x = 10 (oder: let x to 10) — Erstellt oder aendert eine Variable." },
        .{ "watch", "watch varName — Display a variable on screen that auto-updates whenever it changes.", "watch varName — Zeigt eine Variable an, die sich automatisch aktualisiert." },
        .{ "button", "button \"Label\" ... end — Create a clickable button block.", "button \"Text\" ... end — Erstellt einen anklickbaren Button-Block." },
        .{ "if", "if cond ... else ... end — Conditional branch (supports ==, !=, <, >, is, isNot, and, or).", "if bed ... else ... end — Bedingte Verzweigung (unterstuetzt ==, !=, <, >, is, isNot, and, or)." },
        .{ "fn", "fn name arg1 arg2 ... end — Define a reusable function.", "fn name arg1 arg2 ... end — Definiert eine wiederverwendbare Funktion." },
        .{ "every", "every 0.016 ... end — Run a game or animation loop every N seconds.", "every 0.016 ... end — Fuehrt eine Spiel- oder Animationsschleife alle N Sekunden aus." },
    };
    for (entries) |e| {
        if (std.mem.eql(u8, topic, e[0])) {
            std.debug.print("{s}{s}{s}\n", .{ CYAN, if (de) e[2] else e[1], RESET });
            return;
        }
    }
    if (de) {
        std.debug.print("{s}Kein spezieller Hilfeeintrag fuer '{s}'. Nutze `zunder libs` oder `zunder help`.{s}\n", .{ YELLOW, topic, RESET });
    } else {
        std.debug.print("{s}No dedicated help entry for '{s}'. Try `zunder libs` or `zunder help`.{s}\n", .{ YELLOW, topic, RESET });
    }
}

fn isGerman(init: std.process.Init, args: []const [:0]const u8) bool {
    var i: usize = 1;
    while (i < args.len) : (i += 1) {
        if (std.mem.eql(u8, args[i], "--lang") and i + 1 < args.len) {
            return std.mem.startsWith(u8, args[i + 1], "de");
        }
        if (std.mem.startsWith(u8, args[i], "--lang=de")) return true;
    }
    if (init.environ_map.get("LANG")) |l| {
        if (std.mem.startsWith(u8, l, "de")) return true;
    }
    return false;
}

pub fn main(init: std.process.Init) !void {
    const alloc = init.arena.allocator();
    const io = init.io;
    const cwd = std.Io.Dir.cwd();
    const args = try init.minimal.args.toSlice(alloc);
    var repo_dir = try getRepoDir(io, alloc);
    if (cwd.access(io, "examples", .{})) |_| { repo_dir = "."; } else |_| { if (cwd.access(io, "src/lib", .{})) |_| { repo_dir = "."; } else |_| {} }
    const de = isGerman(init, args);
    const cmd = if (args.len > 1) args[1] else "help";

    if (std.mem.eql(u8, cmd, "version") or std.mem.eql(u8, cmd, "-v")) {
        std.debug.print("{s}Zunder {s}{s} ({s}Zunder Compiler{s})\n", .{ BOLD, VERSION, RESET, CYAN, RESET });
    } else if ((std.mem.eql(u8, cmd, "help") or std.mem.eql(u8, cmd, "-h")) and args.len > 2 and !std.mem.startsWith(u8, args[2], "--")) {
        printTopicHelp(args[2], de);
    } else if ((std.mem.eql(u8, cmd, "help") or std.mem.eql(u8, cmd, "-h")) and de) {
        std.debug.print(
            \\{s}Zunder CLI {s}{s} ({s}Zunder Compiler{s})
            \\Verwendung: {s}zunder <befehl> [argumente] [--lang de_DE|en_US]{s}
            \\
            \\{s}Erstellen, Starten & Exportieren:{s}
            \\  {s}new, -n <name>{s}               Neuen Zunder-Projektordner erstellen
            \\  {s}run, -r [datei]{s}              Kompilieren und im Fenster starten
            \\  {s}runScript, -rS <datei> [args]{s} Zunder-Skript im Terminal ausfuehren
            \\  {s}build, -b [datei]{s}            In index.html kompilieren
            \\  {s}bundle, -B <datei> [ziel]{s}    Einzelne HTML-Datei exportieren
            \\  {s}exportApp, -eA <datei> [Name]{s} Natives Desktop-Programm bauen
            \\  {s}clean, -C{s}                    Erzeugte HTML-Dateien entfernen
            \\
        , .{
            BOLD, VERSION, RESET, CYAN, RESET, CYAN, RESET,
            BOLD, RESET, CYAN, RESET, CYAN, RESET, CYAN, RESET, CYAN, RESET, CYAN, RESET, CYAN, RESET, CYAN, RESET,
        });
        std.debug.print(
            \\{s}Werkzeuge & Tests:{s}
            \\  {s}studio, -s{s}                   Zunder Studio starten
            \\  {s}libs, -l{s}                     Alle Bibliotheken anzeigen
            \\  {s}examples, -e [name]{s}          Beispielprogramme anzeigen/starten
            \\  {s}check, -c [datei]{s}            Syntax ohne HTML-Ausgabe pruefen
            \\  {s}test, -t{s}                     Alle Tests ausfuehren
            \\  {s}doctor, -d{s}                   Systemdiagnose ausfuehren
            \\  {s}update, -u{s}                   Aktualisieren und neu bauen
            \\  {s}devBuild, -dB{s}                Update, Test und Studio starten
            \\  {s}version, -v{s}                  Installierte Version anzeigen
            \\  {s}help, -h{s}                     Diese Hilfe anzeigen
            \\
        , .{
            BOLD, RESET, CYAN, RESET, CYAN, RESET, CYAN, RESET, CYAN, RESET, CYAN, RESET, CYAN, RESET, CYAN, RESET, CYAN, RESET, CYAN, RESET, CYAN, RESET,
        });
    } else if (std.mem.eql(u8, cmd, "help") or std.mem.eql(u8, cmd, "-h")) {
        std.debug.print(
            \\{s}Zunder CLI {s}{s} ({s}Zunder Compiler{s})
            \\Usage: {s}zunder <command> [arguments]{s}
            \\
            \\{s}Build, Run, & Package:{s}
            \\  {s}new, -n <name>{s}               Create a new Zunder project folder
            \\  {s}run, -r [file]{s}               Compile and launch in native window
            \\  {s}runScript, -rS <file> [args]{s} Run Zunder script headlessly in CLI
            \\  {s}build, -b [file]{s}             Compile to index.html
            \\  {s}bundle, -B <file> [out]{s}      Export standalone single-file HTML
            \\  {s}exportApp, -eA <file> [Name]{s} Build native desktop executable
            \\  {s}clean, -C{s}                    Remove compiled HTML files
            \\
        , .{
            BOLD, VERSION, RESET, CYAN, RESET, CYAN, RESET,
            BOLD, RESET, CYAN, RESET, CYAN, RESET, CYAN, RESET, CYAN, RESET, CYAN, RESET, CYAN, RESET, CYAN, RESET,
        });
        std.debug.print(
            \\{s}Inspection, Testing, & Tools:{s}
            \\  {s}studio, -s{s}                   Launch native Zunder Studio app
            \\  {s}libs, -l{s}                     List all built-in and pure-Zunder libraries
            \\  {s}examples, -e [name]{s}          List or launch built-in example apps
            \\  {s}check, -c [file]{s}             Validate syntax without writing HTML
            \\  {s}test, -t{s}                     Run automated checks on all libs & examples
            \\  {s}doctor, -d{s}                   Check Zig, runtime, and VS Code health
            \\  {s}update, -u{s}                   Pull latest updates and rebuild Zig compiler
            \\  {s}devBuild, -dB{s}                Update, test, and launch Zunder Studio
            \\  {s}version, -v{s}                  Print installed Zunder version
            \\  {s}help, -h{s}                     Show this help message
            \\
        , .{
            BOLD, RESET, CYAN, RESET, CYAN, RESET, CYAN, RESET, CYAN, RESET, CYAN, RESET, CYAN, RESET, CYAN, RESET, CYAN, RESET, CYAN, RESET, CYAN, RESET,
        });
    } else if (std.mem.eql(u8, cmd, "new") or std.mem.eql(u8, cmd, "-n")) {
        if (args.len < 3) {
            if (de) {
                std.debug.print("{s}Verwendung:{s} zunder new <projektName>\n", .{ YELLOW, RESET });
            } else {
                std.debug.print("{s}Usage:{s} zunder new <projectName>\n", .{ YELLOW, RESET });
            }
            std.process.exit(1);
        }
        const proj = args[2];
        try cwd.createDirPath(io, proj);
        const app_file = try std.fmt.allocPrint(alloc, "{s}/app.zndr", .{proj});
        const starter = try std.fmt.allocPrint(alloc,
            \\use "ui"
            \\use "audio"
            \\
            \\title "{s}"
            \\let count to 0
            \\
            \\card
            \\    heading "{s}"
            \\    text "Edit app.zndr and run with: zunder -r app.zndr"
            \\    watch count
            \\    row
            \\        button "+1"
            \\            add count by 1
            \\            beep 523 0.05
            \\        end
            \\        button "Reset"
            \\            let count to 0
            \\            beep 392 0.05
            \\        end
            \\    end
            \\end
            \\
        , .{ proj, proj });
        try cwd.writeFile(io, .{ .sub_path = app_file, .data = starter });
        const gi_file = try std.fmt.allocPrint(alloc, "{s}/.gitignore", .{proj});
        try cwd.writeFile(io, .{ .sub_path = gi_file, .data = "index.html\ndist.html\n*.app/\n" });
        if (de) {
            std.debug.print("{s}✓{s} Projekt '{s}{s}{s}' erstellt.\n  Starten mit: {s}cd {s} && zunder -r app.zndr{s}\n", .{ GREEN, RESET, CYAN, proj, RESET, CYAN, proj, RESET });
        } else {
            std.debug.print("{s}✓{s} Created project '{s}{s}{s}'.\n  Run it with: {s}cd {s} && zunder -r app.zndr{s}\n", .{ GREEN, RESET, CYAN, proj, RESET, CYAN, proj, RESET });
        }
    } else if (std.mem.eql(u8, cmd, "build") or std.mem.eql(u8, cmd, "-b")) {
        const src = try resolveZunderSrc(io, alloc, if (args.len > 2) args[2] else null);
        const html = try compileFileToHtml(io, alloc, src, repo_dir, de);
        try cwd.writeFile(io, .{ .sub_path = "index.html", .data = html });
        std.debug.print("{s}✓{s} Compiled '{s}' -> 'index.html'\n", .{ GREEN, RESET, src });
    } else if (std.mem.eql(u8, cmd, "check") or std.mem.eql(u8, cmd, "-c")) {
        const src = try resolveZunderSrc(io, alloc, if (args.len > 2) args[2] else null);
        _ = compileFileToHtml(io, alloc, src, repo_dir, de) catch std.process.exit(1);
        std.debug.print("{s}✓{s} '{s}' passed all syntax checks.\n", .{ GREEN, RESET, src });
    } else if (std.mem.eql(u8, cmd, "runScript") or std.mem.eql(u8, cmd, "-rS")) {
        if (args.len < 3) {
            std.debug.print("{s}Usage:{s} zunder runScript <file.zndr> [args...]\n", .{ YELLOW, RESET });
            std.process.exit(1);
        }
        const self_exe = try std.process.executablePathAlloc(io, alloc);
        _ = try std.process.spawn(io, .{ .argv = &.{ self_exe, "--studio-bridge" }, .stdin = .ignore, .stdout = .ignore, .stderr = .ignore });
        _ = try std.process.run(alloc, io, .{ .argv = &.{ "sleep", "0.15" } });

        const html = try compileFileToHtml(io, alloc, args[2], repo_dir, de);
        const s_idx = std.mem.indexOf(u8, html, "(async function(){") orelse return error.CompileFailed;
        const e_idx = std.mem.lastIndexOf(u8, html, "})();") orelse return error.CompileFailed;
        const body_js = html[s_idx + 18 .. e_idx];

        var arg_list: std.ArrayList(u8) = .empty;
        try arg_list.appendSlice(alloc, "[");
        var ai: usize = 3;
        while (ai < args.len) : (ai += 1) {
            if (ai > 3) try arg_list.appendSlice(alloc, ",");
            const esc = try jsonEscape(alloc, args[ai]);
            try arg_list.print(alloc, "\"{s}\"", .{esc});
        }
        try arg_list.appendSlice(alloc, "]");

        var clean_js = try std.mem.replaceOwned(u8, alloc, body_js, "async ", "");
        clean_js = try std.mem.replaceOwned(u8, alloc, clean_js, "await ", "");

        const runner_js = try std.fmt.allocPrint(alloc,
            \\ObjC.import('Foundation');
            \\ObjC.import('stdlib');
            \\const app = Application.currentApplication();
            \\app.includeStandardAdditions = true;
            \\const fm = $.NSFileManager.defaultManager;
            \\const cwdPath = ObjC.unwrap(fm.currentDirectoryPath);
            \\function absPath(p) {{
            \\  return p.startsWith('/') ? p : (cwdPath + '/' + p);
            \\}}
            \\const window = this;
            \\window.close = function() {{ $.exit(0); }};
            \\window._zArgs = {s};
            \\function updateBindings() {{}}
            \\function readText(p) {{
            \\  const d = $.NSString.stringWithContentsOfFileEncodingError($(absPath(p)), $.NSUTF8StringEncoding, null);
            \\  return d.isNil() ? '' : ObjC.unwrap(d);
            \\}}
            \\function writeText(p, txt) {{
            \\  $(txt).writeToFileAtomicallyEncodingError($(absPath(p)), true, $.NSUTF8StringEncoding, null);
            \\}}
            \\function fileExists(p) {{
            \\  return Boolean(fm.fileExistsAtPath($(absPath(p))));
            \\}}
            \\function fetch(url, opts) {{
            \\  const b = JSON.parse((opts && opts.body) || '{{}}');
            \\  if (url.endsWith('/fs/read')) return {{ json: () => ({{ data: readText(b.path) }}) }};
            \\  if (url.endsWith('/fs/write')) {{ writeText(b.path, b.data || ''); return {{ json: () => ({{ ok: true }}) }}; }}
            \\  if (url.endsWith('/fs/exists')) return {{ json: () => ({{ exists: fileExists(b.path) }}) }};
            \\  if (url.endsWith('/sys/exec')) return {{ json: () => ({{ out: app.doShellScript(b.cmd) }}) }};
            \\  if (url.endsWith('/sys/print')) {{ return {{ json: () => ({{ ok: true }}) }}; }}
            \\  if (url.endsWith('/sys/exit')) $.exit(Number(b.code) || 0);
            \\  return {{ json: () => ({{}}) }};
            \\}}
            \\(function(){{
            \\{s}
            \\}})();
        , .{ arg_list.items, clean_js });

        try cwd.writeFile(io, .{ .sub_path = "/tmp/zunder_headless.js", .data = runner_js });
        const builtin = @import("builtin");
        const runner_argv: []const []const u8 = switch (builtin.os.tag) {
            .macos => &.{ "osascript", "-l", "JavaScript", "/tmp/zunder_headless.js" },
            .windows => &.{ "node", "/tmp/zunder_headless.js" },
            else => &.{ "node", "/tmp/zunder_headless.js" },
        };
        const res = try std.process.run(alloc, io, .{ .argv = runner_argv });
        std.debug.print("{s}{s}", .{ res.stdout, res.stderr });
        switch (res.term) {
            .exited => |code| if (code != 0) std.process.exit(code),
            else => std.process.exit(1),
        }
    } else if (std.mem.eql(u8, cmd, "run") or std.mem.eql(u8, cmd, "-r")) {
        const src = try resolveZunderSrc(io, alloc, if (args.len > 2) args[2] else null);
        const html = try compileFileToHtml(io, alloc, src, repo_dir, de);
        try cwd.writeFile(io, .{ .sub_path = "index.html", .data = html });
        const cur_dir = try std.process.currentPathAlloc(io, alloc);
        const abs_html = try std.fmt.allocPrint(alloc, "{s}/index.html", .{cur_dir});
        const rt = try resolveRuntimeBin(io, alloc, repo_dir);
        const ico = try std.fmt.allocPrint(alloc, "{s}/src/assets/default-icon.png", .{repo_dir});
        _ = try std.process.spawn(io, .{ .argv = &.{ rt, abs_html, "Zunder App", ico } });
    } else if (std.mem.eql(u8, cmd, "bundle") or std.mem.eql(u8, cmd, "-B")) {
        const src = try resolveZunderSrc(io, alloc, if (args.len > 2) args[2] else null);
        const out_file = if (args.len > 3) args[3] else "dist.html";
        const html = try compileFileToHtml(io, alloc, src, repo_dir, de);
        try cwd.writeFile(io, .{ .sub_path = out_file, .data = html });
        std.debug.print("{s}✓{s} Bundled '{s}' -> '{s}{s}{s}'\n", .{ GREEN, RESET, src, CYAN, out_file, RESET });
    } else if (std.mem.eql(u8, cmd, "exportApp") or std.mem.eql(u8, cmd, "-eA")) {
        const src = try resolveZunderSrc(io, alloc, if (args.len > 2) args[2] else null);
        const name = if (args.len > 3) args[3] else "ZunderApp";
        const ico = if (args.len > 4) args[4] else null;
        try exportNativeApp(io, alloc, src, name, ico, repo_dir, de);
    } else if (std.mem.eql(u8, cmd, "examples") or std.mem.eql(u8, cmd, "-e")) {
        const ex_dir = try std.fmt.allocPrint(alloc, "{s}/examples", .{repo_dir});
        if (args.len < 3) {
            std.debug.print("{s}Available Zunder Examples:{s}\n", .{ BOLD, RESET });
            var dir = try cwd.openDir(io, ex_dir, .{ .iterate = true });
            defer dir.close(io);
            var it = dir.iterate();
            while (try it.next(io)) |entry| {
                if (!std.mem.endsWith(u8, entry.name, ".zunder") and !std.mem.endsWith(u8, entry.name, ".zndr")) continue;
                const stem = std.fs.path.stem(entry.name);
                std.debug.print("  {s}{s:<16}{s} (run: zunder -e {s})\n", .{ CYAN, stem, RESET, stem });
            }
        } else {
            var matched_name: ?[]const u8 = null;
            const raw_q = args[2];
            const q_stem = if (std.mem.endsWith(u8, raw_q, ".zunder") or std.mem.endsWith(u8, raw_q, ".zndr"))
                std.fs.path.stem(raw_q)
            else
                raw_q;
            if (cwd.openDir(io, ex_dir, .{ .iterate = true })) |d_val| {
                var dir = d_val;
                defer dir.close(io);
                var it = dir.iterate();
                while (try it.next(io)) |entry| {
                    if (!std.mem.endsWith(u8, entry.name, ".zunder") and !std.mem.endsWith(u8, entry.name, ".zndr")) continue;
                    const stem = std.fs.path.stem(entry.name);
                    if (std.ascii.eqlIgnoreCase(entry.name, raw_q) or std.ascii.eqlIgnoreCase(stem, q_stem)) {
                        matched_name = try alloc.dupe(u8, entry.name);
                        break;
                    }
                }
            } else |_| {}
            const ex_path = if (matched_name) |mn|
                try std.fmt.allocPrint(alloc, "{s}/{s}", .{ ex_dir, mn })
            else
                try std.fmt.allocPrint(alloc, "{s}/{s}", .{ ex_dir, args[2] });
            const html = compileFileToHtml(io, alloc, ex_path, repo_dir, de) catch |err| {
                if (err == error.FileNotFound) {
                    std.debug.print("Error: Example '{s}' not found. Run 'zunder examples' to list available examples.\n", .{args[2]});
                    return;
                }
                return err;
            };
            try cwd.writeFile(io, .{ .sub_path = "index.html", .data = html });
            const cur_dir = try std.process.currentPathAlloc(io, alloc);
            const abs_html = try std.fmt.allocPrint(alloc, "{s}/index.html", .{cur_dir});
            try launchAppWindow(io, alloc, abs_html, args[2], repo_dir);
        }
    } else if (std.mem.eql(u8, cmd, "--studio-bridge")) {
        try runStudioBridge(io, alloc, repo_dir);
    } else if (std.mem.eql(u8, cmd, "studio") or std.mem.eql(u8, cmd, "-s")) {
        _ = std.process.run(alloc, io, .{ .argv = &.{ "pkill", "-f", "--", "--studio-bridge" } }) catch {};
        _ = try std.process.run(alloc, io, .{ .argv = &.{ "sleep", "0.08" } });
        const self_exe = try std.process.executablePathAlloc(io, alloc);
        _ = try std.process.spawn(io, .{ .argv = &.{ self_exe, "--studio-bridge" }, .stdin = .ignore, .stdout = .ignore, .stderr = .ignore });
        _ = try std.process.run(alloc, io, .{ .argv = &.{ "sleep", "0.25" } });
        _ = try std.process.run(alloc, io, .{ .argv = &.{ "sleep", "0.2" } });
        const st_path = try std.fmt.allocPrint(alloc, "{s}/studio.zunder", .{repo_dir});
        const html = try compileFileToHtml(io, alloc, st_path, repo_dir, de);
        try cwd.writeFile(io, .{ .sub_path = "index.html", .data = html });
        const cur_dir = try std.process.currentPathAlloc(io, alloc);
        const abs_html = try std.fmt.allocPrint(alloc, "{s}/index.html", .{cur_dir});
        try launchAppWindow(io, alloc, abs_html, "Zunder Studio", repo_dir);
    } else if (std.mem.eql(u8, cmd, "update") or std.mem.eql(u8, cmd, "-u")) {
        std.debug.print("{s}Updating Zunder...{s}\n", .{ CYAN, RESET });
        const inst = try std.fmt.allocPrint(alloc, "{s}/install.sh", .{repo_dir});
        _ = try std.process.run(alloc, io, .{ .argv = &.{ "bash", inst }, .cwd = .{ .path = repo_dir } });
    } else if (std.mem.eql(u8, cmd, "devBuild") or std.mem.eql(u8, cmd, "-dB")) {
        const self_exe = try std.process.executablePathAlloc(io, alloc);
        const r1 = try std.process.run(alloc, io, .{ .argv = &.{ self_exe, "update" } });
        std.debug.print("{s}{s}", .{ r1.stdout, r1.stderr });
        const r2 = try std.process.run(alloc, io, .{ .argv = &.{ self_exe, "test" } });
        std.debug.print("{s}{s}", .{ r2.stdout, r2.stderr });
        if (r2.term == .exited and r2.term.exited == 0) {
            _ = try std.process.spawn(io, .{ .argv = &.{ self_exe, "studio" }, .stdin = .ignore, .stdout = .ignore, .stderr = .ignore });
        }
    } else if (std.mem.eql(u8, cmd, "docs") or std.mem.eql(u8, cmd, "-D")) {
        const filter = if (args.len >= 3) args[2] else "";
        var found: usize = 0;
        for (cmd_docs.ALL_DOCS) |d| {
            if (filter.len == 0 or std.ascii.eqlIgnoreCase(d.name, filter) or std.ascii.eqlIgnoreCase(d.lib, filter)) {
                found += 1;
                if (filter.len > 0 and std.ascii.eqlIgnoreCase(d.name, filter)) {
                    std.debug.print("{s}{s}{s} ({s})\n  Syntax:  {s}\n  About:   {s}\n  Example:\n{s}\n", .{ BOLD, d.name, RESET, d.lib, d.syntax, d.desc, d.example });
                } else {
                    std.debug.print("  {s}{s:<16}{s} [{s:<9}]  {s}\n", .{ BOLD, d.name, RESET, d.lib, d.syntax });
                }
            }
        }
        if (found == 0) std.debug.print("No command or library matching '{s}'. Run `zunder docs` to list all.\n", .{filter});
    } else if (std.mem.eql(u8, cmd, "libs") or std.mem.eql(u8, cmd, "-l")) {
        std.debug.print("{s}Built-in Zig Modules:{s} ui, canvas, threeD, input, audio, net, str, fs, sys, math, anim\n", .{ BOLD, RESET });
        std.debug.print("{s}Pure-Zunder Libraries:{s} colors, physics\n", .{ BOLD, RESET });
    } else if (std.mem.eql(u8, cmd, "test") or std.mem.eql(u8, cmd, "-t")) {
        std.debug.print("{s}Running Zunder Zig Compiler Tests...{s}\n", .{ BOLD, RESET });
        var passed: usize = 0;
        var failed: usize = 0;
        const dirs = [_][]const u8{ "src/lib", "examples" };
        for (dirs) |d| {
            const full_d = try std.fmt.allocPrint(alloc, "{s}/{s}", .{ repo_dir, d });
            var dir = cwd.openDir(io, full_d, .{ .iterate = true }) catch continue;
            defer dir.close(io);
            var it = dir.iterate();
            while (try it.next(io)) |entry| {
                if (std.mem.endsWith(u8, entry.name, ".zunder") or std.mem.endsWith(u8, entry.name, ".zndr")) {
                    const fp = try std.fmt.allocPrint(alloc, "{s}/{s}", .{ full_d, entry.name });
                    if (compileFileToHtml(io, alloc, fp, repo_dir, de)) |_| {
                        std.debug.print("  {s}✓{s} {s}\n", .{ GREEN, RESET, entry.name });
                        passed += 1;
                    } else |_| {
                        std.debug.print("  {s}✗{s} {s}\n", .{ RED, RESET, entry.name });
                        failed += 1;
                    }
                }
            }
        }
        {
            const interp_src = "use \"sys\"\nlet name = \"Zunder\"\nprintLine \"hi {name} {user.name} {items[0]}\"\nprintLine \"bad {items[0}\"\nprintLine \"price ${10} {name}\"\nprintLine \"malformed {.foo} {items[a]} {items[]} {user.} {user..name}\"\nuse \"ui\"\nheading \"hi {name}\"\nif not 1 is 2 and 1 < 2 or 4 is 5\n    printLine \"a and b\"\nend\nprintLine \"esc \\{name}\"\nprintLine \"{\\\"a\\\": 1}\"\n";
            const interp_toks = try compiler.tokenize(alloc, interp_src);
            var interp_comp = try compiler.Compiler.init(alloc, io, interp_toks, repo_dir, repo_dir);
            var interp_out: std.ArrayList(u8) = .empty;
            defer interp_out.deinit(alloc);
            try interp_comp.parseBlock(null, null, null, null, &interp_out);
            const interp_html = interp_out.items;
            const ok = std.mem.indexOf(u8, interp_html, "`hi ${name} ${user.name} ${items[0]}`") != null and
                std.mem.indexOf(u8, interp_html, "`esc {name}`") != null and
                std.mem.indexOf(u8, interp_html, "bad {items[0}") != null and std.mem.indexOf(u8, interp_html, "${items[0}") == null and
                std.mem.indexOf(u8, interp_html, "\\${10}") != null and
                std.mem.indexOf(u8, interp_html, "{.foo} {items[a]} {items[]} {user.} {user..name}") != null and
                std.mem.indexOf(u8, interp_html, "&&") != null and
                std.mem.indexOf(u8, interp_html, "||") != null and
                std.mem.indexOf(u8, interp_html, "\"a and b\"") != null and
                std.mem.indexOf(u8, interp_html, "(!((1 == 2)))") != null and
                std.mem.indexOf(u8, interp_html, "window._zDyn") != null and
                std.mem.indexOf(u8, interp_html, "${a}") == null;
            if (ok) {
                passed += 1;
                std.debug.print("  \xe2\x9c\x93 interp:basic\n", .{});
            } else {
                failed += 1;
                std.debug.print("  \xe2\x9c\x97 interp:basic\n", .{});
            }
        }
        {
            const syn_src = "let flag = true\nlet r = 10 % 3\nlet r %= 2\nif flag and !false\n  mod r % 2\nend\nif !flag\n  let r = 0\nend\n";
            const syn_toks = try compiler.tokenize(alloc, syn_src);
            var syn_comp = try compiler.Compiler.init(alloc, io, syn_toks, repo_dir, repo_dir);
            var syn_out: std.ArrayList(u8) = .empty;
            defer syn_out.deinit(alloc);
            try syn_comp.parseBlock(null, null, null, null, &syn_out);
            const sh = syn_out.items;
            const ok2 = std.mem.indexOf(u8, sh, "(10 % 3)") != null and
                std.mem.indexOf(u8, sh, "r = Number(r) % Number(2)") != null and
                std.mem.indexOf(u8, sh, "if ((flag && (!(false))))") != null and
                std.mem.indexOf(u8, sh, "if ((!(flag)))") != null;
            if (ok2) {
                passed += 1;
                std.debug.print("  \xe2\x9c\x93 syntax:not_and_mod\n", .{});
            } else {
                failed += 1;
                std.debug.print("  \xe2\x9c\x97 syntax:not_and_mod\n", .{});
            }
        }
        const bad_cases = [_]struct { name: []const u8, code: []const u8, line: usize }{
            .{ .name = "stray_end", .code = "let x = 1\nend\n", .line = 2 },
            .{ .name = "stray_elif", .code = "let x = 1\nelif x == 2\nend\n", .line = 2 },
            .{ .name = "unclosed_if", .code = "let x = 1\nif x == 1\n  let x = 2\n", .line = 2 },
            .{ .name = "unclosed_fn", .code = "fn demo\n  let x = 1\n", .line = 1 },
        };
        for (bad_cases) |bc| {
            const toks = try compiler.tokenize(alloc, bc.code);
            var c = try compiler.Compiler.init(alloc, io, toks, repo_dir, repo_dir);
            var out: std.ArrayList(u8) = .empty;
            defer out.deinit(alloc);
            if (c.parseBlock(null, null, null, null, &out)) |_| {
                failed += 1;
                std.debug.print("  ✗ negative:{s} (unexpectedly passed)\n", .{bc.name});
            } else |_| {
                const got_line = if (c.err) |e| e.line else 0;
                if (got_line == bc.line) {
                    passed += 1;
                    std.debug.print("  ✓ negative:{s} (line {d})\n", .{ bc.name, got_line });
                } else {
                    failed += 1;
                    std.debug.print("  ✗ negative:{s} (expected line {d}, got {d})\n", .{ bc.name, bc.line, got_line });
                }
            }
        }
        if (compiler.tokenize(alloc, "let s = \"unterminated\n")) |_| {
            failed += 1;
            std.debug.print("  ✗ negative:unterminated_string (unexpectedly passed)\n", .{});
        } else |_| {
            passed += 1;
            std.debug.print("  ✓ negative:unterminated_string\n", .{});
        }
        {
            const neg_path = "/tmp/zunder_neg_assert.zndr";
            try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = neg_path, .data = "assertEq 1 2\n" });
            defer std.Io.Dir.cwd().deleteFile(io, neg_path) catch {};
            const self_exe = try std.process.executablePathAlloc(io, alloc);
            const r = try std.process.run(alloc, io, .{ .argv = &.{ self_exe, "-rS", neg_path } });
            const failed_as_expected = !(r.term == .exited and r.term.exited == 0);
            if (failed_as_expected) {
                passed += 1;
                std.debug.print("  ✓ negative:assertEq_fails\n", .{});
            } else {
                failed += 1;
                std.debug.print("  ✗ negative:assertEq_fails (unexpectedly exited 0)\n", .{});
            }
        }
        {
            const neg_path = "/tmp/zunder_neg_assert_true.zndr";
            try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = neg_path, .data = "assertTrue 1 == 2\n" });
            defer std.Io.Dir.cwd().deleteFile(io, neg_path) catch {};
            const self_exe = try std.process.executablePathAlloc(io, alloc);
            const r = try std.process.run(alloc, io, .{ .argv = &.{ self_exe, "-rS", neg_path } });
            const failed_as_expected = !(r.term == .exited and r.term.exited == 0);
            if (failed_as_expected) {
                passed += 1;
                std.debug.print("  ✓ negative:assertTrue_fails\n", .{});
            } else {
                failed += 1;
                std.debug.print("  ✗ negative:assertTrue_fails (unexpectedly exited 0)\n", .{});
            }
        }
        {
            const toks = try compiler.tokenize(alloc, "use \"core\"\nuse \"str\"\nlet ok = false\nisEmail ok \"a@b.co\"\n");
            var c = try compiler.Compiler.init(alloc, io, toks, repo_dir, repo_dir);
            var out: std.ArrayList(u8) = .empty;
            defer out.deinit(alloc);
            if (c.parseBlock(null, null, null, null, &out)) |_| {
                passed += 1;
                std.debug.print("  ✓ syntax:use_core\n", .{});
                if (std.mem.indexOf(u8, out.items, "updateBindings();\\n") == null) {
                    passed += 1;
                    std.debug.print("  ✓ codegen:no_literal_backslash_n\n", .{});
                } else {
                    failed += 1;
                    std.debug.print("  ✗ codegen:no_literal_backslash_n\n", .{});
                }
            } else |_| {
                failed += 2;
                std.debug.print("  ✗ syntax:use_core\n", .{});
            }
        }
        {
            const sample = "try\n    throw \"boom\"\ncatch err\n    assert true \"ok\"\nend\nmatch 2\n    case 1\n        unreachable \"no\"\n    default\n        todo \"sample\"\nend\nrange idx 0 4 2\n    defer\n        bench \"t\"\n        end\n    end\nend\nset seen\naddSet seen \"k\"\nhasSet got seen \"k\"\ndelSet seen \"k\"\nbitAnd b 6 3\nbitOr b b 8\nbitXor b b 1\nbitNot b b\nshl b 1 3\nshr b b 1\nlet raw = \"\"\"line 1\nline 2\"\"\"\n";
            const toks = try compiler.tokenize(alloc, sample);
            var c = try compiler.Compiler.init(alloc, io, toks, repo_dir, repo_dir);
            var out: std.ArrayList(u8) = .empty;
            defer out.deinit(alloc);
            if (c.parseBlock(null, null, null, null, &out)) |_| {
                passed += 1;
                std.debug.print("  ✓ syntax:one_percent_primitives\n", .{});
            } else |_| {
                failed += 1;
                std.debug.print("  ✗ syntax:one_percent_primitives\n", .{});
            }
        }
        std.debug.print("\n{s}Results:{s} {s}{d} passed{s}, {s}{d} failed{s}\n", .{ BOLD, RESET, GREEN, passed, RESET, RED, failed, RESET });
    } else if (std.mem.eql(u8, cmd, "doctor") or std.mem.eql(u8, cmd, "-d")) {
        std.debug.print("{s}Zunder Zig System Diagnostics:{s}\n  {s}✓{s} Native Zig Compiler ({s})\n  {s}✓{s} Repo Root: {s}\n", .{ BOLD, RESET, GREEN, RESET, VERSION, GREEN, RESET, repo_dir });
        {
            const ver_raw = std.Io.Dir.cwd().readFileAlloc(io, "src/VERSION", alloc, .limited(128)) catch "";
            const ver = std.mem.trim(u8, ver_raw, " \t\r\n");
            const readme = std.Io.Dir.cwd().readFileAlloc(io, "README.md", alloc, .limited(256 * 1024)) catch "";
            const tm = std.Io.Dir.cwd().readFileAlloc(io, "vscode-extension/syntaxes/zunder.tmLanguage.json", alloc, .limited(256 * 1024)) catch "";
            const ver_ok = ver.len > 0 and std.mem.indexOf(u8, readme, ver) != null;
            const tm_ok = std.mem.indexOf(u8, tm, "audioTime") != null and std.mem.indexOf(u8, tm, "useCanvas") != null and std.mem.indexOf(u8, tm, "assertEq") != null and std.mem.indexOf(u8, tm, "assertTrue") != null;
            std.debug.print("  {s} README version sync ({s})\n", .{ if (ver_ok) "✓" else "✗", ver });
            std.debug.print("  {s} VS Code grammar command sync\n", .{ if (tm_ok) "✓" else "✗" });
        }
    } else if (std.mem.eql(u8, cmd, "clean") or std.mem.eql(u8, cmd, "-C")) {
        cwd.deleteFile(io, "index.html") catch {};
        cwd.deleteFile(io, "dist.html") catch {};
        std.debug.print("{s}✓{s} Cleaned build files.\n", .{ GREEN, RESET });
    } else {
        std.debug.print("{s}Unknown command:{s} '{s}'\n", .{ RED, RESET, cmd });
        if (suggestCommand(cmd)) |sug| {
            std.debug.print("  {s}Did you mean '{s}'?{s}\n", .{ YELLOW, sug, RESET });
        }
        std.debug.print("Run {s}zunder help{s} to see all commands.\n", .{ CYAN, RESET });
        std.process.exit(1);
    }
}
