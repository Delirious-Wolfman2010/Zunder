set -e
./bin/zunder -rS src/compiler.zndr src/compiler.zndr /tmp/z_s2.html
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
