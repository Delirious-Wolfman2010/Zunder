const vscode = require("vscode");
const { spawn } = require("child_process");
const fs = require("fs");
const os = require("os");
const path = require("path");

const BUILTIN_DOCS = {
  use: "Import a built-in module (`ui`, `canvas`, `threeD`, `input`, `audio`, `net`, `str`, `fs`, `sys`, `math`) or stdlib.",
  let: "Create or update a variable: `let x = 10` or `let x to 10`.",
  watch: "Bind a variable so UI elements auto-update on change.",
  button: "Clickable button block ending with `end`.",
  card: "Grouped container block ending with `end`.",
  row: "Horizontal layout block ending with `end`.",
  if: "Conditional block ending with `end`.",
  fn: "Define a function ending with `end`.",
  call: "Call a function: `call name arg1 arg2`.",
  every: "Run a repeating timer block every N seconds.",
  beep: "Play a tone: `beep frequency duration`."
};

function resolveZunder() {
  const exe = process.platform === "win32" ? "zunder.exe" : "zunder";
  const localBin = path.join(os.homedir(), ".local", "bin", exe);
  return fs.existsSync(localBin) ? localBin : exe;
}

function runZunder(args) {
  return new Promise((resolve) => {
    const localDir = path.join(os.homedir(), ".local", "bin");
    const sep = process.platform === "win32" ? ";" : ":";
    const env = { ...process.env, PATH: `${localDir}${sep}${process.env.PATH || ""}` };
    const proc = spawn(resolveZunder(), args, { env });
    let out = "";
    proc.stdout.on("data", (d) => { out += d.toString(); });
    proc.stderr.on("data", (d) => { out += d.toString(); });
    proc.on("error", () => resolve({ code: 1, out: "" }));
    proc.on("close", (code) => resolve({ code: code ?? 1, out }));
  });
}

async function activate(context) {
  const collection = vscode.languages.createDiagnosticCollection("zunder");
  context.subscriptions.push(collection);
  let previewPanel = null;

  async function checkDocument(doc) {
    if (doc.languageId !== "zunder" || doc.isUntitled || doc.isDirty) return;
    const { code, out } = await runZunder(["check", doc.fileName]);
    if (code === 0) {
      collection.delete(doc.uri);
      return;
    }
    const clean = out.replace(/\x1b\[[0-9;]*m/g, "").trim();
    const m = clean.match(/line\s+(\d+)/i) || clean.match(/:(\d+)(?::(\d+))?/);
    const lineIdx = m ? Math.max(0, parseInt(m[1], 10) - 1) : 0;
    const colIdx = m && m[2] ? Math.max(0, parseInt(m[2], 10) - 1) : 0;
    const lineText = doc.lineAt(Math.min(lineIdx, doc.lineCount - 1)).text;
    const range = new vscode.Range(lineIdx, colIdx, lineIdx, Math.max(colIdx + 1, lineText.length));
    const msg = clean.split(/\r?\n/).find(Boolean) || "Zunder syntax error";
    const diag = new vscode.Diagnostic(range, msg, vscode.DiagnosticSeverity.Error);
    diag.source = "Zunder Compiler";
    collection.set(doc.uri, [diag]);
  }

  async function updatePreview(doc) {
    if (!previewPanel || doc.languageId !== "zunder" || doc.isUntitled) return;
    const tmpHtml = path.join(os.tmpdir(), `zunder-preview-${process.pid}.html`);
    const { code, out } = await runZunder(["bundle", doc.fileName, tmpHtml]);
    if (code === 0 && fs.existsSync(tmpHtml)) {
      previewPanel.webview.html = fs.readFileSync(tmpHtml, "utf8");
      try { fs.unlinkSync(tmpHtml); } catch (_) {}
    } else {
      const esc = out.replace(/[<>&]/g, (c) => ({ "<": "&lt;", ">": "&gt;", "&": "&amp;" }[c]));
      previewPanel.webview.html = `<pre style="padding:16px;color:#f97316;background:#141414">${esc || "Preview failed"}</pre>`;
    }
  }

  context.subscriptions.push(
    vscode.languages.registerHoverProvider("zunder", {
      provideHover(doc, position) {
        const range = doc.getWordRangeAtPosition(position);
        if (!range) return;
        const word = doc.getText(range);
        if (!BUILTIN_DOCS[word]) return;
        return new vscode.Hover(new vscode.MarkdownString(`**Zunder:** \`${word}\`\n\n${BUILTIN_DOCS[word]}`), range);
      }
    }),
    vscode.commands.registerCommand("zunder.openPreview", async () => {
      const editor = vscode.window.activeTextEditor;
      if (!editor || editor.document.languageId !== "zunder") return;
      if (editor.document.isDirty) await editor.document.save();
      if (!previewPanel) {
        previewPanel = vscode.window.createWebviewPanel(
          "zunderPreview", "Zunder Live Preview", vscode.ViewColumn.Beside, { enableScripts: true }
        );
        previewPanel.onDidDispose(() => { previewPanel = null; });
      }
      await updatePreview(editor.document);
    }),
    vscode.workspace.onDidOpenTextDocument(checkDocument),
    vscode.workspace.onDidSaveTextDocument((doc) => {
      checkDocument(doc);
      updatePreview(doc);
    })
  );

  if (vscode.window.activeTextEditor) {
    checkDocument(vscode.window.activeTextEditor.document);
  }
}

function deactivate() {}
module.exports = { activate, deactivate };
