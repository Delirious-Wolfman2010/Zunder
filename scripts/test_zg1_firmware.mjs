import assert from "node:assert/strict";
import fs from "node:fs";

let fwCode = "";
if (fs.existsSync("src/zg1_runtime.js")) {
  fwCode = fs.readFileSync("src/zg1_runtime.js", "utf8");
} else {
  const zigSrc = fs.readFileSync("src/main.zig", "utf8");
  const start = zigSrc.indexOf("window.__ti84Ans=0;");
  const end = zigSrc.indexOf("setInterval(function(){{", start);
  assert.ok(start !== -1 && end > start, "Could not locate ZG-1 firmware block");
  fwCode = zigSrc
    .slice(start, end)
    .replaceAll('"\n    "', "")
    .replace(/^"/, "")
    .replace(/"$/, "")
    .replaceAll('\\"', '"')
    .replaceAll("\\\\", "\\")
    .replaceAll("{{", "{")
    .replaceAll("}}", "}");
}

const window = { angleMode: "RAD", decMode: "DEC-10", exprText: "", evalErr: 0 };
globalThis.window = window;
new Function("window", fwCode)(window);

assert.equal(window.__ti84Eval("0.1+0.2", 0), 0.3);
assert.equal(window.__ti84Eval("sin(π)", 0), 0);

window.angleMode = "DEG";
assert.equal(window.__ti84Eval("sin(90)", 0), 1);
assert.equal(window.__ti84Eval("sin(180)", 0), 0);

window.angleMode = "RAD";
assert.equal(window.__ti84Eval("42→U", 0), 42);
assert.equal(window.__ti84Eval("U+8", 0), 50);

window.exprText = "U";
assert.equal(window.__ti84Rcl(), true);
assert.equal(window.exprText, "42");

window.decMode = "FIX4";
assert.equal(window.__ti84Eval("1/8", 0), 0.125);
assert.equal(window.__ti84Eval("1/3", 0), 0.3333);

window.decMode = "SCI";
assert.equal(window.__ti84Eval("1234567", 0), 1.234567e6);

console.log("ZG-1 firmware assertions passed.");
process.exit(0);
