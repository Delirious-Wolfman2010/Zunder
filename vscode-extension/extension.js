const vscode = require("vscode");
const { spawn } = require("child_process");
const os = require("os");
const path = require("path");

function runZunder(args, stdinText) {
  return new Promise((resolve) => {
    const localBin = path.join(os.homedir(), ".local", "bin", "zunder");
    const env = { ...process.env, PATH: `${path.join(os.homedir(), ".local", "bin")}:${process.env.PATH}` };
    const proc = spawn(localBin, args, { env });
    let stdout = "";
    proc.stdout.on("data", (d) => { stdout += d.toString(); });
    proc.on("error", () => resolve(""));
    proc.on("close", () => resolve(stdout));
    if (stdinText !== undefined) {
      proc.stdin.write(stdinText);
      proc.stdin.end();
    }
  });
}

async function activate(context) {
  const collection = vscode.languages.createDiagnosticCollection("zunder");
  context.subscriptions.push(collection);
  let previewPanel = null;
  let commandDocs = {};

  try {
    const rawDocs = await runZunder(["--doc-json"]);
    if (rawDocs) commandDocs = JSON.parse(rawDocs.trim());
  } catch (e) {}

  async function checkDocument(doc) {
    if (doc.languageId !== "zunder") return;
    const out = await runZunder(["--check", doc.fileName], doc.getText());
    try {
      const res = JSON.parse(out.trim());
      if (res.ok) {
        collection.delete(doc.uri);
      } else {
        const lineIdx = Math.max(0, res.line - 1);
        const colIdx = Math.max(0, res.col - 1);
        const lineText = doc.lineAt(Math.min(lineIdx, doc.lineCount - 1)).text;
        const range = new vscode.Range(lineIdx, colIdx, lineIdx, Math.max(colIdx + 1, lineText.length));
        const diag = new vscode.Diagnostic(range, res.message, vscode.DiagnosticSeverity.Error);
        diag.source = "Zunder Compiler";
        collection.set(doc.uri, [diag]);
      }
    } catch (e) {
      collection.delete(doc.uri);
    }
  }

  async function updatePreview(doc) {
    if (!previewPanel || doc.languageId !== "zunder") return;
    const html = await runZunder(["--preview", doc.fileName], doc.getText());
    previewPanel.webview.html = html;
  }

  context.subscriptions.push(
    vscode.languages.registerHoverProvider("zunder", {
      provideHover(doc, position) {
        const range = doc.getWordRangeAtPosition(position);
        if (!range) return;
        const word = doc.getText(range);
        if (commandDocs[word]) {
          const md = new vscode.MarkdownString(`**Zunder Command:** \`${word}\`\n\n${commandDocs[word]}`);
          return new vscode.Hover(md, range);
        }
      }
    }),
    vscode.languages.registerDocumentFormattingEditProvider("zunder", {
      async provideDocumentFormattingEdits(doc) {
        const formatted = await runZunder(["--format"], doc.getText());
        if (!formatted) return [];
        const fullRange = new vscode.Range(0, 0, doc.lineCount, 0);
        return [vscode.TextEdit.replace(fullRange, formatted)];
      }
    }),
    vscode.commands.registerCommand("zunder.openPreview", async () => {
      const editor = vscode.window.activeTextEditor;
      if (!editor || editor.document.languageId !== "zunder") return;
      if (!previewPanel) {
        previewPanel = vscode.window.createWebviewPanel(
          "zunderPreview", "Zunder Live Preview", vscode.ViewColumn.Beside, { enableScripts: true }
        );
        previewPanel.onDidDispose(() => { previewPanel = null; });
      }
      await updatePreview(editor.document);
    }),
    vscode.workspace.onDidOpenTextDocument(checkDocument),
    vscode.workspace.onDidChangeTextDocument((e) => {
      checkDocument(e.document);
      updatePreview(e.document);
    }),
    vscode.workspace.onDidSaveTextDocument(checkDocument)
  );

  if (vscode.window.activeTextEditor) {
    checkDocument(vscode.window.activeTextEditor.document);
  }
}

function deactivate() {}
module.exports = { activate, deactivate };
