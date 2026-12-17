const vscode = require("vscode");
const { spawn } = require("child_process");
const fs = require("fs");
const os = require("os");
const path = require("path");
const DOCS = JSON.parse(fs.readFileSync(path.join(__dirname, "command_docs.json"), "utf8"));
const LIBS = {};
for (const [cmd, d] of Object.entries(DOCS)) {
  if (d && d.lib && d.lib !== "core") {
    (LIBS[d.lib] = LIBS[d.lib] || []).push(cmd);
  }
}
const ENUM_ARGS = {
  use: () => Object.entries(LIBS).map(([lib, cmds]) => ({
    label: lib,
    detail: `use "${lib}" (${cmds.length} commands)`,
    doc: `Imports \`${lib}\`: ${cmds.map(c => "`" + c + "`").join(", ")}`
  })),
  theme: () => ["dark", "light"].map(v => ({ label: v, detail: `theme "${v}"`, doc: `Switch UI to ${v} theme.` })),
  tone: () => ["sine", "square", "sawtooth", "triangle"].map(v => ({ label: v, detail: `${v} oscillator`, doc: `Play a ${v} waveform.` })),
  setTexture3D: () => ["checker", "grid", "stripes"].map(v => ({ label: v, detail: `${v} texture`, doc: `Procedural ${v} 3D surface.` })),
  cursor: () => ["pointer", "default", "crosshair", "grab", "move", "text", "none"].map(v => ({ label: v, detail: `cursor "${v}"`, doc: `CSS cursor: ${v}` })),
  key: () => ["Space", "Enter", "Escape", "Tab", "Backspace", "ArrowUp", "ArrowDown", "ArrowLeft", "ArrowRight", "KeyW", "KeyA", "KeyS", "KeyD"].map(v => ({ label: v, detail: `Key "${v}"`, doc: `Keyboard event key: ${v}` })),
};
function collectSymbols(text) {
  const vars = new Set(), objs3d = new Set(), pages = new Set(), fns = new Set();
  for (const m of text.matchAll(/^\s*(?:let|list|dict)\s+([A-Za-z0-9_]+)/gm)) vars.add(m[1]);
  for (const m of text.matchAll(/^\s*(?:cube|sphere|floor|pointLight|dirLight)\s+"([^"]+)"/gm)) objs3d.add(m[1]);
  for (const m of text.matchAll(/^\s*page\s+"([^"]+)"/gm)) pages.add(m[1]);
  for (const m of text.matchAll(/^\s*fn\s+([A-Za-z0-9_]+)/gm)) fns.add(m[1]);
  return { vars: [...vars], objs3d: [...objs3d], pages: [...pages], fns: [...fns] };
}
function buildSnippet(cmd, syntax) {
  const blocks = {
    if: 'if ${1:condition}\n\t$0\nend',
    repeat: 'repeat ${1:5}\n\t$0\nend',
    while: 'while ${1:condition}\n\t$0\nend',
    each: 'each ${1:item} in ${2:listName}\n\t$0\nend',
    fn: 'fn ${1:functionName} ${2:arg1}\n\t$0\nend',
    card: 'card\n\t$0\nend',
    row: 'row\n\t$0\nend',
    box: 'box\n\t$0\nend',
    hud: 'hud\n\t$0\nend',
    button: 'button "${1:Click}"\n\t$0\nend',
    page: 'page "${1:pageId}"\n\t$0\nend',
    every: 'every ${1:0.016}\n\t$0\nend',
    wait: 'wait ${1:1.0}\n\t$0\nend',
    onKeyDown: 'onKeyDown "${1:Space}"\n\t$0\nend',
    onKeyUp: 'onKeyUp "${1:Space}"\n\t$0\nend',
    onClick: 'onClick\n\t$0\nend',
    try: 'try\n\t$0\ncatch\n\t\nend'
  };
  if (blocks[cmd]) return new vscode.SnippetString(blocks[cmd]);
  const parts = (syntax || cmd).split(/\s+/);
  if (parts.length <= 1) return new vscode.SnippetString(cmd);
  const strParams = new Set(["library", "text", "content", "label", "placeholder", "title", "message", "url", "filePath", "objId", "lightId", "pageId", "keyName", "waveType", "mode", "style", "cssColor", "color", "color1", "color2", "topColor", "bottomColor"]);
  const args = parts.slice(1).map((p, i) => {
    const clean = p.replace(/^"|"$/g, "").replace(/[\\$}]/g, "\\$&");
    if (p.startsWith('"') || strParams.has(clean) || clean.endsWith("Color") || clean.endsWith("Id")) {
      return `"\${${i + 1}:${clean}}"`;
    }
    return `\${${i + 1}:${clean}}`;
  });
  return new vscode.SnippetString(`${parts[0]} ${args.join(" ")}`);
}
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
function levenshtein(a, b) {
  const dp = Array.from({ length: a.length + 1 }, (_, i) => [i]);
  for (let j = 1; j <= b.length; j++) dp[0][j] = j;
  for (let i = 1; i <= a.length; i++) {
    for (let j = 1; j <= b.length; j++) {
      dp[i][j] = a[i - 1] === b[j - 1]
        ? dp[i - 1][j - 1]
        : 1 + Math.min(dp[i - 1][j], dp[i][j - 1], dp[i - 1][j - 1]);
    }
  }
  return dp[a.length][b.length];
}
function closestCommand(word) {
  let best = null, bestDist = 4;
  for (const cmd of Object.keys(DOCS)) {
    const d = levenshtein(word.toLowerCase(), cmd.toLowerCase());
    if (d < bestDist) { bestDist = d; best = cmd; }
  }
  return best;
}
function tokenizeArgs(str) {
  const tokens = [];
  let cur = "", inQ = false, parenDepth = 0;
  for (let i = 0; i < str.length; i++) {
    const ch = str[i];
    if (ch === '"' && str[i - 1] !== "\\") { inQ = !inQ; cur += ch; }
    else if (!inQ && ch === "(") { parenDepth = (typeof parenDepth === "number" ? parenDepth : 0) + 1; cur += ch; }
    else if (!inQ && ch === ")" && typeof parenDepth === "number" && parenDepth > 0) { parenDepth -= 1; cur += ch; }
    else if (/\s/.test(ch) && !inQ && !(typeof parenDepth === "number" && parenDepth > 0)) { if (cur) { tokens.push(cur); cur = ""; } }
    else cur += ch;
  }
  if (cur) tokens.push(cur);
  return { tokens, unclosedQuote: inQ };
}
const BLOCK_OPENERS = new Set(["if", "repeat", "while", "each", "fn", "card", "row", "box", "hud", "button", "page", "every", "wait", "onKeyDown", "onKeyUp", "onClick", "onMove", "onCanvasClick", "onCanvasMove", "onDoubleClick", "onMouseDown", "onMouseUp", "onRightClick", "onResize", "onWheel", "onRoute", "try"]);
const FLEX_ARG_CMDS = new Set(["fn", "call", "callOut", "if", "elif", "while", "let", "return", "printLine", "watch", "heading", "subheading", "text", "button", "onRoute", "apiReply", "callRoute", "execCmd", "splitStr", "joinStr", "assert", "floor", "throw", "unreachable", "todo", "catch", "case", "default", "range"]);

function validateZunderDocument(doc, collection) {
  if (doc.languageId !== "zunder") return;
  const diags = [];
  const usedLibs = new Set();
  const stack = [];
  const lineCount = doc.lineCount;

  for (let i = 0; i < lineCount; i++) {
    const raw = doc.lineAt(i).text;
    const trimmed = raw.trim();
    if (!trimmed || trimmed.startsWith("#") || trimmed.startsWith("//")) continue;
    const indent = raw.length - raw.trimStart().length;
    const { tokens, unclosedQuote } = tokenizeArgs(trimmed);
    const cmd = tokens[0];

    if (unclosedQuote) {
      const qCol = raw.indexOf('"');
      const d = new vscode.Diagnostic(
        new vscode.Range(i, qCol, i, raw.length),
        'Unclosed string quote ("). Add a closing " before the end of the line.',
        vscode.DiagnosticSeverity.Error
      );
      d.code = "unclosed-quote";
      diags.push(d);
      continue;
    }

    if (cmd === "use" && tokens[1]) {
      usedLibs.add(tokens[1].replace(/^"|"$/g, ""));
      continue;
    }

    if (cmd === "else" || cmd === "elif") {
      if (stack.length === 0 || stack[stack.length - 1].cmd !== "if") {
        diags.push(new vscode.Diagnostic(
          new vscode.Range(i, indent, i, indent + cmd.length),
          `Stray '${cmd}' without an open 'if' block. Start with 'if <condition>' first.`,
          vscode.DiagnosticSeverity.Error
        ));
      }
      continue;
    }
    if (cmd === "case" || cmd === "default") { continue; }
    if (cmd === "catch") {
      if (stack.length === 0 || stack[stack.length - 1].cmd !== "try") {
        diags.push(new vscode.Diagnostic(
          new vscode.Range(i, indent, i, indent + 5),
          "Stray 'catch' without an open 'try' block.",
          vscode.DiagnosticSeverity.Error
        ));
      }
      continue;
    }
    if (cmd === "end") {
      if (stack.length === 0) {
        const d = new vscode.Diagnostic(
          new vscode.Range(i, indent, i, indent + 3),
          "Stray 'end' with no matching opening block (if, fn, repeat, card, row, etc.). Remove this 'end'.",
          vscode.DiagnosticSeverity.Error
        );
        d.code = "stray-end";
        diags.push(d);
      } else {
        stack.pop();
      }
      continue;
    }

    const info = DOCS[cmd];
    if (!info) {
      const suggestion = closestCommand(cmd);
      const msg = suggestion
        ? `Unknown command '${cmd}'. Did you mean '${suggestion}'? (Syntax: ${DOCS[suggestion].syntax})`
        : `Unknown command '${cmd}'. Check spelling or run 'zunder docs' to see all 407 commands.`;
      const d = new vscode.Diagnostic(
        new vscode.Range(i, indent, i, indent + cmd.length),
        msg,
        vscode.DiagnosticSeverity.Error
      );
      if (suggestion) d.code = `typo:${suggestion}`;
      diags.push(d);
      continue;
    }

    if (BLOCK_OPENERS.has(cmd)) {
      stack.push({ cmd, line: i, indent });
    }

    if (info.lib && info.lib !== "core" && !usedLibs.has(info.lib)) {
      const d = new vscode.Diagnostic(
        new vscode.Range(i, indent, i, indent + cmd.length),
        `'${cmd}' belongs to the '${info.lib}' library. Add 'use "${info.lib}"' at the top of your file.`,
        vscode.DiagnosticSeverity.Error
      );
      d.code = `missing-use:${info.lib}`;
      diags.push(d);
    }

    if (!FLEX_ARG_CMDS.has(cmd) && !BLOCK_OPENERS.has(cmd) && info.syntax) {
      const synTokens = tokenizeArgs(info.syntax).tokens;
      const expected = synTokens.length - 1;
      const got = tokens.length - 1;
      if (got !== expected) {
        diags.push(new vscode.Diagnostic(
          new vscode.Range(i, indent, i, raw.length),
          `'${cmd}' expects ${expected} argument${expected === 1 ? "" : "s"} (${info.syntax}), but got ${got}.`,
          vscode.DiagnosticSeverity.Warning
        ));
      }
    }
  }

  for (const unclosed of stack) {
    const d = new vscode.Diagnostic(
      new vscode.Range(unclosed.line, unclosed.indent, unclosed.line, unclosed.indent + unclosed.cmd.length),
      `Unclosed '${unclosed.cmd}' block — add a matching 'end' statement.`,
      vscode.DiagnosticSeverity.Error
    );
    d.code = "unclosed-block";
    diags.push(d);
  }
  collection.set(doc.uri, diags);
}

function activate(context) {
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
  const diagCollection = vscode.languages.createDiagnosticCollection("zunder");
  context.subscriptions.push(diagCollection);
  if (vscode.window.activeTextEditor) validateZunderDocument(vscode.window.activeTextEditor.document, diagCollection);
  context.subscriptions.push(
    vscode.workspace.onDidOpenTextDocument(doc => validateZunderDocument(doc, diagCollection)),
    vscode.workspace.onDidChangeTextDocument(e => validateZunderDocument(e.document, diagCollection)),
    vscode.languages.registerCodeActionsProvider("zunder", {
      provideCodeActions(doc, range, ctx) {
        const actions = [];
        for (const diag of ctx.diagnostics) {
          const code = String(diag.code || "");
          if (code.startsWith("typo:")) {
            const fix = code.slice(5);
            const act = new vscode.CodeAction(`Change to '${fix}'`, vscode.CodeActionKind.QuickFix);
            act.edit = new vscode.WorkspaceEdit();
            act.edit.replace(doc.uri, diag.range, fix);
            act.isPreferred = true;
            actions.push(act);
          } else if (code.startsWith("missing-use:")) {
            const lib = code.slice(12);
            const act = new vscode.CodeAction(`Add 'use "${lib}"' at top of file`, vscode.CodeActionKind.QuickFix);
            act.edit = new vscode.WorkspaceEdit();
            act.edit.insert(doc.uri, new vscode.Position(0, 0), `use "${lib}"\n`);
            act.isPreferred = true;
            actions.push(act);
          } else if (code === "stray-end") {
            const act = new vscode.CodeAction("Remove stray 'end'", vscode.CodeActionKind.QuickFix);
            act.edit = new vscode.WorkspaceEdit();
            act.edit.delete(doc.uri, doc.lineAt(diag.range.start.line).rangeIncludingLineBreak);
            act.isPreferred = true;
            actions.push(act);
          } else if (code === "unclosed-block") {
            const act = new vscode.CodeAction("Append missing 'end'", vscode.CodeActionKind.QuickFix);
            act.edit = new vscode.WorkspaceEdit();
            act.edit.insert(doc.uri, new vscode.Position(doc.lineCount, 0), "\nend\n");
            act.isPreferred = true;
            actions.push(act);
          }
        }
        return actions;
      }
    }),
    vscode.languages.registerCompletionItemProvider("zunder", {
      provideCompletionItems(doc, pos) {
        const lineText = doc.lineAt(pos).text;
        const before = lineText.slice(0, pos.character);
        const trimBefore = before.trimStart();
        const cmdMatch = trimBefore.match(/^([A-Za-z0-9_]+)\b(.*)$/);
        const syms = collectSymbols(doc.getText());

        // 1. Inside quotes after a command: e.g. use "canv  or  tone 440 0.2 "tri  or  setPos "bo
        const quoteMatch = trimBefore.match(/^([A-Za-z0-9_]+)(?:\s+[^"]*)*\s+"([^"]*)$/);
        if (quoteMatch) {
          const cmd = quoteMatch[1];
          const typed = quoteMatch[2];
          const startCol = before.lastIndexOf('"') + 1;
          const replaceRange = new vscode.Range(pos.line, startCol, pos.line, pos.character);
          let choices = [];
          if (ENUM_ARGS[cmd]) choices = ENUM_ARGS[cmd]();
          else if (["onKeyDown", "onKeyUp", "isKeyDown"].includes(cmd)) choices = ENUM_ARGS.key();
          else if (["setPos", "moveObj", "rotateObj", "scaleObj", "setColor3D", "setGlow", "setShadow", "removeObj", "checkHit3D", "getPos3D"].includes(cmd)) {
            choices = syms.objs3d.map(id => ({ label: id, detail: "3D Object ID", doc: `3D object \`"${id}"\` in current file.` }));
          } else if (["goTo", "navLink"].includes(cmd)) {
            choices = syms.pages.map(id => ({ label: id, detail: "Page ID", doc: `Page \`"${id}"\` in current file.` }));
          }
          if (choices.length > 0) {
            return choices.map(c => {
              const item = new vscode.CompletionItem(c.label, vscode.CompletionItemKind.Value);
              item.detail = c.detail;
              item.documentation = new vscode.MarkdownString(c.doc);
              item.range = replaceRange;
              return item;
            });
          }
        }

        // 2. First/subsequent unquoted argument suggestions (variables, functions, enums)
        if (cmdMatch && cmdMatch[2].startsWith(" ")) {
          const cmd = cmdMatch[1];
          const wordRng = doc.getWordRangeAtPosition(pos) || new vscode.Range(pos, pos);
          if (cmd === "use") {
            return ENUM_ARGS.use().map(c => {
              const item = new vscode.CompletionItem(`"${c.label}"`, vscode.CompletionItemKind.Module);
              item.filterText = c.label;
              item.detail = c.detail;
              item.documentation = new vscode.MarkdownString(c.doc);
              item.range = wordRng;
              return item;
            });
          }
          if (cmd === "call" || cmd === "callOut") {
            return syms.fns.map(fn => {
              const item = new vscode.CompletionItem(fn, vscode.CompletionItemKind.Function);
              item.detail = "User function";
              item.range = wordRng;
              return item;
            });
          }
          if (["add", "sub", "mul", "div", "mod", "pow", "floor", "ceil", "round", "watch", "tween", "pulse", "spring", "shake", "push", "get", "remove", "len", "clearList", "sortList", "reverseList", "hasItem"].includes(cmd)) {
            return syms.vars.map(v => {
              const item = new vscode.CompletionItem(v, vscode.CompletionItemKind.Variable);
              item.detail = "Variable";
              item.range = wordRng;
              return item;
            });
          }
        }

        // 3. Top-level command autocomplete with Tab-stop argument snippets
        return Object.entries(DOCS).map(([k, v]) => {
          const item = new vscode.CompletionItem(k, vscode.CompletionItemKind.Keyword);
          const syn = typeof v === "object" ? v.syntax : k;
          item.detail = syn;
          item.documentation = new vscode.MarkdownString(formatDoc(k, v));
          item.insertText = buildSnippet(k, syn);
          return item;
        });
      }
    }, '"', " "),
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
