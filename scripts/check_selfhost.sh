set -e
ZUNDER_BIN="${ZUNDER_BIN:-./bin/zunder}"
[ -x "$ZUNDER_BIN" ] || ZUNDER_BIN="./zig-out/bin/zunder"
"$ZUNDER_BIN" -rS src/compiler.zndr src/compiler.zndr /tmp/z_s2.html
python3 - <<'PY'
import re
def emit(html_in, z_in, html_out, js_out):
    body = re.search(r"<script>(.*)</script>", open(html_in).read(), re.S).group(1)
    body = body.replace("(async function(){", "(function(){").replace("await ", "")
    shim = (
        "ObjC.import('Foundation');\n"
        "const fm = $.NSFileManager.defaultManager;\n"
        "const window = this; window.close = () => {};\n"
        f"window._zArgs = ['{z_in}', '{html_out}'];\n"
        "const noop = () => ({ style: {}, appendChild() {}, addEventListener() {}, setAttribute() {} });\n"
        "const document = { title: '', body: noop(), createElement: noop, getElementById: () => null, querySelectorAll: () => [] };\n"
        "function updateBindings() {}\n"
        "function readText(p) { const d = $.NSString.stringWithContentsOfFileEncodingError($(p), $.NSUTF8StringEncoding, null); return d.isNil() ? '' : ObjC.unwrap(d); }\n"
        "function writeText(p, t) { $(t).writeToFileAtomicallyEncodingError($(p), true, $.NSUTF8StringEncoding, null); }\n"
        "function fetch(u, o) { const b = JSON.parse((o && o.body) || '{}'); "
        "if (u.endsWith('/fs/exists')) return { json: () => ({ exists: Boolean(fm.fileExistsAtPath($(b.path))) }) }; "
        "if (u.endsWith('/fs/read')) return { json: () => ({ data: readText(b.path) }) }; "
        "if (u.endsWith('/fs/write')) { writeText(b.path, b.data || ''); return { json: () => ({ ok: true }) }; } "
        "return { json: () => ({}) }; }\n"
    )
    open(js_out, "w").write(shim + body)

emit("/tmp/z_s2.html", "src/compiler.zndr", "/tmp/z_s3.html", "/tmp/z_s2.js")
PY
osascript -l JavaScript /tmp/z_s2.js
python3 - <<'PY'
import re
body = re.search(r"<script>(.*)</script>", open("/tmp/z_s3.html").read(), re.S).group(1)
body = body.replace("(async function(){", "(function(){").replace("await ", "")
shim = open("/tmp/z_s2.js").read().split("let _t = document.body;")[0].replace("/tmp/z_s3.html", "/tmp/z_s4.html")
open("/tmp/z_s3.js", "w").write(shim + body)
PY
osascript -l JavaScript /tmp/z_s3.js
cmp -s /tmp/z_s3.html /tmp/z_s4.html
rm -f /tmp/z_s2.html /tmp/z_s3.html /tmp/z_s4.html /tmp/z_s2.js /tmp/z_s3.js
echo "Self-host fixed point OK"

ZUNDER_BIN="${ZUNDER_BIN:-./bin/zunder}"
[ -x "$ZUNDER_BIN" ] || ZUNDER_BIN="./zig-out/bin/zunder"

check_neg() {
  local name="$1"
  local body="$2"
  printf "%s" "$body" > /tmp/sh_neg.zndr
  if "$ZUNDER_BIN" -rS src/compiler.zndr /tmp/sh_neg.zndr /tmp/sh_neg.html >/dev/null 2>&1; then
    echo "FAIL: self-host accepted $name" >&2
    rm -f /tmp/sh_neg.zndr /tmp/sh_neg.html
    exit 1
  fi
}

check_neg "stray_end" $'let x = 1\nend\n'
check_neg "stray_else" $'let x = 1\nelse\nend\n'
check_neg "stray_elif" $'let x = 1\nelif x == 2\nend\n'
check_neg "elif_in_while" $'let x = 1\nwhile x < 3\nelif x == 2\nend\n'
check_neg "else_in_while" $'let x = 1\nwhile x < 3\nelse\nend\n'
check_neg "unclosed_while" $'let x = 1\nwhile x < 3\n  add x 1\n'
rm -f /tmp/sh_neg.zndr /tmp/sh_neg.html
echo "Self-host negative cases OK"

# interpStr smoke (positive + negative)
cat <<'EOF' > /tmp/z_interp_smoke.zndr
use "sys"
use "ui"
heading "Title {name}"
subheading "Sub {name}"
text "hi {user.name} {items[0]}"
button "Go {name}"
    printLine "clicked"
end
printLine "cost $5 `ok` {name}"
printLine "expr {a+b}"
printLine "malformed {.foo} {items[a]} {items[]}"
printLine "bad {items[0}"
printLine "price ${10} {name}"
EOF
"$ZUNDER_BIN" -rS src/compiler.zndr /tmp/z_interp_smoke.zndr /tmp/z_interp_smoke.html
grep -Eq 'Title .*\$\{name\}' /tmp/z_interp_smoke.html
grep -Eq 'Sub .*\$\{name\}' /tmp/z_interp_smoke.html
grep -Fq 'hi ${user.name} ${items[0]}' /tmp/z_interp_smoke.html
grep -Fq 'malformed {.foo} {items[a]} {items[]}' /tmp/z_interp_smoke.html
grep -Fq 'Go ${name}' /tmp/z_interp_smoke.html
grep -Fq 'expr {a+b}' /tmp/z_interp_smoke.html
grep -Fq 'bad {items[0}' /tmp/z_interp_smoke.html
grep -Eq 'price .*\$\{10\}' /tmp/z_interp_smoke.html
rm -f /tmp/z_interp_smoke.zndr /tmp/z_interp_smoke.html
