const vscode = require("vscode");
const { spawn } = require("child_process");
const fs = require("fs");
const os = require("os");
const path = require("path");
const DOCS = {
  box: "Layout container block.",
  input: "Text field bound to a variable.",
  editor: "Multi-line code area.",
  frame: "Embedded preview frame.",
  canvas: "Create a 2D drawing surface.",
  scene: "Initialize a 3D view.",
  fetchJson: "Load JSON over HTTP.",
  openFileDialog: "Pick a file path.",
  saveFileDialog: "Choose a save path.",
  printLine: "Write text to stdout.",
  random: "Generate a random value.",
  use: "Import a built-in module or stdlib.",
  let: "Set a variable: `let x = 10` or `let x to 10`.",
  watch: "Auto-update UI when a variable changes.",
  button: "Clickable button block ending with `end`.",
  card: "Container block ending with `end`.",
  row: "Horizontal row block ending with `end`.",
  if: "Conditional block ending with `end`.",
  fn: "Function definition ending with `end`.",
  call: "Call a function: `call name arg1 arg2`.",
  every: "Timer loop every N seconds.",
  beep: "Play a sine tone: `beep freq duration`.",
  buzz: "Play a rattled 80s alarm buzz: `buzz freq duration`.",
  tone: "Play a custom waveform (`sine`, `square`, `sawtooth`, `triangle`): `tone freq duration wave`.",
  stopAudio: "Immediately stop all active `beep`, `buzz`, and `tone` sounds.",
  windowTitle: "Update the app window and tab title dynamically: `windowTitle text`.",
  progress: "Render a styled progress bar: `progress val max`.",
  divider: "Render a horizontal separator line: `divider`.",
  badge: "Render a colored pill badge: `badge text color`.",
  theme: "Switch runtime theme (`dark` or `light`): `theme mode`.",
  textCanvas: "Draw text on a 2D canvas: `textCanvas id text x y size color`.",
  strokeRect: "Draw an outlined rectangle on a 2D canvas: `strokeRect id x y w h color width`.",
  setColor3D: "Change the material color of a 3D object: `setColor3D id color`.",
  getPos3D: "Read a 3D object's position into variables: `getPos3D outX outY outZ id`.",
  clamp: "Clamp a number between min and max: `clamp out val min max`.",
  lerp: "Linearly interpolate between two numbers: `lerp out a b t`.",
  tween: "Smoothly approach a target value: `tween var target speed`.",
  pulse: "Oscillate a variable between min and max: `pulse var min max speed`.",
  spring: "Spring physics interpolation: `spring var vel target stiffness damping`.",
  shake: "Apply random shake offset: `shake var amount`."
};
function resolveZunder() {
  const exe = process.platform === "win32" ? "zunder.exe" : "zunder";
  const p = path.join(os.homedir(), ".local", "bin", exe);
  return fs.existsSync(p) ? p : exe;
}
function runZunder(args) {
  return new Promise((resolve) => {
    const bin = path.join(os.homedir(), ".local", "bin");
    const sep = process.platform === "win32" ? ";" : ":";
    const env = { ...process.env, PATH: `${bin}${sep}${process.env.PATH || ""}` };
    const p = spawn(resolveZunder(), args, { env });
    let out = "";
    p.stdout.on("data", (d) => { out += d.toString(); });
    p.stderr.on("data", (d) => { out += d.toString(); });
    p.on("error", () => resolve({ code: 1, out: "" }));
    p.on("close", (code) => resolve({ code: code ?? 1, out }));
  });
}
async function activate(context) {
  const diags = vscode.languages.createDiagnosticCollection("zunder");
  context.subscriptions.push(diags);
  let panel = null;
  async function checkDoc(doc) {
    if (doc.languageId !== "zunder" || doc.isUntitled || doc.isDirty) return;
    const { code, out } = await runZunder(["check", doc.fileName]);
    if (code === 0) { diags.delete(doc.uri); return; }
    const clean = out.replace(/\x1b\[[0-9;]*m/g, "").trim();
    const m = clean.match(/line\s+(\d+)/i) || clean.match(/:(\d+)(?::(\d+))?/);
    const ln = m ? Math.max(0, parseInt(m[1], 10) - 1) : 0;
    const col = m && m[2] ? Math.max(0, parseInt(m[2], 10) - 1) : 0;
    const txt = doc.lineAt(Math.min(ln, doc.lineCount - 1)).text;
    const rng = new vscode.Range(ln, col, ln, Math.max(col + 1, txt.length));
    const msg = clean.split(/\r?\n/).find(Boolean) || "Zunder syntax error";
    const d = new vscode.Diagnostic(rng, msg, vscode.DiagnosticSeverity.Error);
    d.source = "Zunder Compiler";
    diags.set(doc.uri, [d]);
  }
  async function showPreview(doc) {
    if (!panel || doc.languageId !== "zunder" || doc.isUntitled) return;
    const tmp = path.join(os.tmpdir(), `zunder-preview-${process.pid}.html`);
    const { code, out } = await runZunder(["bundle", doc.fileName, tmp]);
    if (code === 0 && fs.existsSync(tmp)) {
      panel.webview.html = fs.readFileSync(tmp, "utf8");
      try { fs.unlinkSync(tmp); } catch (_) {}
    } else {
      const esc = out.replace(/[<>&]/g, (c) => ({ "<": "&lt;", ">": "&gt;", "&": "&amp;" }[c]));
      panel.webview.html = `<pre style="padding:16px;color:#f97316;background:#141414">${esc || "Preview failed"}</pre>`;
    }
  }
  context.subscriptions.push(
    vscode.languages.registerCompletionItemProvider("zunder", {
      provideCompletionItems() {
        return Object.entries(DOCS).map(([k, v]) => {
          const item = new vscode.CompletionItem(k, vscode.CompletionItemKind.Keyword);
          item.detail = "Zunder";
          item.documentation = new vscode.MarkdownString(v);
          return item;
        });
      }
    }),
    vscode.languages.registerHoverProvider("zunder", {
      provideHover(doc, pos) {
        const r = doc.getWordRangeAtPosition(pos);
        if (!r) return;
        const w = doc.getText(r);
        if (!DOCS[w]) return;
        return new vscode.Hover(new vscode.MarkdownString(`**Zunder:** \`${w}\`\n\n${DOCS[w]}`), r);
      }
    }),
    vscode.commands.registerCommand("zunder.openPreview", async () => {
      const ed = vscode.window.activeTextEditor;
      if (!ed || ed.document.languageId !== "zunder") return;
      if (ed.document.isDirty) await ed.document.save();
      if (!panel) {
        panel = vscode.window.createWebviewPanel("zunderPreview", "Zunder Live Preview", vscode.ViewColumn.Beside, { enableScripts: true });
        panel.onDidDispose(() => { panel = null; });
      }
      await showPreview(ed.document);
    }),
    vscode.workspace.onDidOpenTextDocument(checkDoc),
    vscode.workspace.onDidSaveTextDocument((doc) => { checkDoc(doc); showPreview(doc); })
  );
  if (vscode.window.activeTextEditor) checkDoc(vscode.window.activeTextEditor.document);
}
module.exports = { activate, deactivate() {} };
