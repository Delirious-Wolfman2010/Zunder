from pathlib import Path

ep = Path("vscode-extension/extension.js")
es = ep.read_text(encoding="utf-8")

diag_engine = '''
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
  let cur = "", inQ = false;
  for (let i = 0; i < str.length; i++) {
    const ch = str[i];
    if (ch === '"' && str[i - 1] !== "\\\\") { inQ = !inQ; cur += ch; }
    else if (/\\s/.test(ch) && !inQ) { if (cur) { tokens.push(cur); cur = ""; } }
    else cur += ch;
  }
  if (cur) tokens.push(cur);
  return { tokens, unclosedQuote: inQ };
}
const BLOCK_OPENERS = new Set(["if", "repeat", "while", "each", "fn", "card", "row", "box", "hud", "page", "every", "wait", "onKeyDown", "onKeyUp", "onClick", "onMove", "onCanvasClick", "onCanvasMove", "onRoute", "try"]);
const FLEX_ARG_CMDS = new Set(["fn", "call", "callOut", "if", "elif", "while", "let", "return", "printLine", "watch", "heading", "subheading", "text", "button", "onRoute", "apiReply", "callRoute", "execCmd", "splitStr", "joinStr"]);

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
        : `Unknown command '${cmd}'. Check spelling or run 'zunder docs' to see all 192 commands.`;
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
'''

if "validateZunderDocument" not in es:
    es = es.replace("function activate(context) {", diag_engine + "\nfunction activate(context) {", 1)
    hook = '''  const diagCollection = vscode.languages.createDiagnosticCollection("zunder");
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
            act.edit.insert(doc.uri, new vscode.Position(0, 0), `use "${lib}"\\n`);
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
            act.edit.insert(doc.uri, new vscode.Position(doc.lineCount, 0), "\\nend\\n");
            act.isPreferred = true;
            actions.push(act);
          }
        }
        return actions;
      }
    }),
'''
    es = es.replace("  context.subscriptions.push(\n", hook, 1)
    ep.write_text(es, encoding="utf-8")
print("Added smart diagnostics + Quick Fixes to vscode-extension/extension.js!")
