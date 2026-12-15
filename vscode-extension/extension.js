const vscode = require("vscode");
const { spawn } = require("child_process");
const fs = require("fs");
const os = require("os");
const path = require("path");
const DOCS = JSON.parse(fs.readFileSync(path.join(__dirname, "command_docs.json"), "utf8"));
function formatDoc(k, d) {
  if (!d) return "";
  if (typeof d === "string") return d;
  const imp = d.lib && d.lib !== "core" ? `\`use "${d.lib}"\`` : "Core (always available)";
  return `**Syntax:** \`${d.syntax || k}\`\n\n**Library:** ${imp}\n\n${d.desc || ""}\n\n\`\`\`zunder\n${d.example || k}\n\`\`\``;
}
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
          item.detail = typeof v === "object" ? v.syntax : "Zunder";
          item.documentation = new vscode.MarkdownString(formatDoc(k, v));
          return item;
        });
      }
    }),
    vscode.languages.registerSignatureHelpProvider("zunder", {
      provideSignatureHelp(doc, pos) {
        const line = doc.lineAt(pos).text.slice(0, pos.character).trim();
        const cmd = (line.split(/\s+/)[0] || "");
        const d = DOCS[cmd];
        if (!d || !d.syntax) return;
        const help = new vscode.SignatureHelp();
        const sig = new vscode.SignatureInformation(d.syntax, new vscode.MarkdownString(formatDoc(cmd, d)));
        const parts = d.syntax.split(/\s+/).slice(1);
        sig.parameters = parts.map(p => new vscode.ParameterInformation(p));
        help.signatures = [sig];
        help.activeSignature = 0;
        help.activeParameter = Math.min(Math.max(0, line.split(/\s+/).length - 2), Math.max(0, parts.length - 1));
        return help;
      }
    }, " "),
    vscode.languages.registerHoverProvider("zunder", {
      provideHover(doc, pos) {
        const r = doc.getWordRangeAtPosition(pos);
        if (!r) return;
        const w = doc.getText(r);
        if (!DOCS[w]) return;
        return new vscode.Hover(new vscode.MarkdownString(`### \`${w}\`\n\n${formatDoc(w, DOCS[w])}`), r);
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
