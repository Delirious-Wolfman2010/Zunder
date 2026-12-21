from pathlib import Path

ep = Path("vscode-extension/extension.js")
es = ep.read_text(encoding="utf-8")

helper_code = '''const DOCS = JSON.parse(fs.readFileSync(path.join(__dirname, "command_docs.json"), "utf8"));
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
    doc: `Imports \\`${lib}\\`: ${cmds.map(c => "`" + c + "`").join(", ")}`
  })),
  theme: () => ["dark", "light"].map(v => ({ label: v, detail: `theme "${v}"`, doc: `Switch UI to ${v} theme.` })),
  tone: () => ["sine", "square", "sawtooth", "triangle"].map(v => ({ label: v, detail: `${v} oscillator`, doc: `Play a ${v} waveform.` })),
  setTexture3D: () => ["checker", "grid", "stripes"].map(v => ({ label: v, detail: `${v} texture`, doc: `Procedural ${v} 3D surface.` })),
  cursor: () => ["pointer", "default", "crosshair", "grab", "move", "text", "none"].map(v => ({ label: v, detail: `cursor "${v}"`, doc: `CSS cursor: ${v}` })),
  key: () => ["Space", "Enter", "Escape", "Tab", "Backspace", "ArrowUp", "ArrowDown", "ArrowLeft", "ArrowRight", "KeyW", "KeyA", "KeyS", "KeyD"].map(v => ({ label: v, detail: `Key "${v}"`, doc: `Keyboard event key: ${v}` })),
};
function collectSymbols(text) {
  const vars = new Set(), objs3d = new Set(), pages = new Set(), fns = new Set();
  for (const m of text.matchAll(/^\\s*(?:let|list|dict)\\s+([A-Za-z0-9_]+)/gm)) vars.add(m[1]);
  for (const m of text.matchAll(/^\\s*(?:cube|sphere|floor|pointLight|dirLight)\\s+"([^"]+)"/gm)) objs3d.add(m[1]);
  for (const m of text.matchAll(/^\\s*page\\s+"([^"]+)"/gm)) pages.add(m[1]);
  for (const m of text.matchAll(/^\\s*fn\\s+([A-Za-z0-9_]+)/gm)) fns.add(m[1]);
  return { vars: [...vars], objs3d: [...objs3d], pages: [...pages], fns: [...fns] };
}
function buildSnippet(cmd, syntax) {
  const blocks = {
    if: 'if ${1:condition}\\n\\t$0\\nend',
    repeat: 'repeat ${1:5}\\n\\t$0\\nend',
    while: 'while ${1:condition}\\n\\t$0\\nend',
    each: 'each ${1:item} in ${2:listName}\\n\\t$0\\nend',
    fn: 'fn ${1:functionName} ${2:arg1}\\n\\t$0\\nend',
    card: 'card\\n\\t$0\\nend',
    row: 'row\\n\\t$0\\nend',
    box: 'box\\n\\t$0\\nend',
    hud: 'hud\\n\\t$0\\nend',
    button: 'button "${1:Click}"\\n\\t$0\\nend',
    page: 'page "${1:pageId}"\\n\\t$0\\nend',
    every: 'every ${1:0.016}\\n\\t$0\\nend',
    wait: 'wait ${1:1.0}\\n\\t$0\\nend',
    onKeyDown: 'onKeyDown "${1:Space}"\\n\\t$0\\nend',
    onKeyUp: 'onKeyUp "${1:Space}"\\n\\t$0\\nend',
    onClick: 'onClick\\n\\t$0\\nend',
    try: 'try\\n\\t$0\\ncatch\\n\\t\\nend'
  };
  if (blocks[cmd]) return new vscode.SnippetString(blocks[cmd]);
  const parts = (syntax || cmd).split(/\\s+/);
  if (parts.length <= 1) return new vscode.SnippetString(cmd);
  const strParams = new Set(["library", "text", "content", "label", "placeholder", "title", "message", "url", "filePath", "objId", "lightId", "pageId", "keyName", "waveType", "mode", "style", "cssColor", "color", "color1", "color2", "topColor", "bottomColor"]);
  const args = parts.slice(1).map((p, i) => {
    const clean = p.replace(/^"|"$/g, "");
    if (p.startsWith('"') || strParams.has(clean) || clean.endsWith("Color") || clean.endsWith("Id")) {
      return `"\\${${i + 1}:${clean}}"`;
    }
    return `\\${${i + 1}:${clean}}`;
  });
  return new vscode.SnippetString(`${parts[0]} ${args.join(" ")}`);
}
'''

start = es.index('const DOCS = JSON.parse')
end = es.index('function formatDoc')
es = es[:start] + helper_code + es[end:]

old_comp = '''    vscode.languages.registerCompletionItemProvider("zunder", {
      provideCompletionItems() {
        return Object.entries(DOCS).map(([k, v]) => {
          const item = new vscode.CompletionItem(k, vscode.CompletionItemKind.Keyword);
          item.detail = typeof v === "object" ? v.syntax : "Zunder";
          item.documentation = new vscode.MarkdownString(formatDoc(k, v));
          return item;
        });
      }
    }),'''

new_comp = '''    vscode.languages.registerCompletionItemProvider("zunder", {
      provideCompletionItems(doc, pos) {
        const lineText = doc.lineAt(pos).text;
        const before = lineText.slice(0, pos.character);
        const trimBefore = before.trimStart();
        const cmdMatch = trimBefore.match(/^([A-Za-z0-9_]+)\\b(.*)$/);
        const syms = collectSymbols(doc.getText());

        // 1. Inside quotes after a command: e.g. use "canv  or  tone 440 0.2 "tri  or  setPos "bo
        const quoteMatch = trimBefore.match(/^([A-Za-z0-9_]+)(?:\\s+[^"]*)*\\s+"([^"]*)$/);
        if (quoteMatch) {
          const cmd = quoteMatch[1];
          const typed = quoteMatch[2];
          const startCol = before.lastIndexOf('"') + 1;
          const replaceRange = new vscode.Range(pos.line, startCol, pos.line, pos.character);
          let choices = [];
          if (ENUM_ARGS[cmd]) choices = ENUM_ARGS[cmd]();
          else if (["onKeyDown", "onKeyUp", "isKeyDown"].includes(cmd)) choices = ENUM_ARGS.key();
          else if (["setPos", "moveObj", "rotateObj", "scaleObj", "setColor3D", "setGlow", "setShadow", "removeObj", "checkHit3D", "getPos3D"].includes(cmd)) {
            choices = syms.objs3d.map(id => ({ label: id, detail: "3D Object ID", doc: `3D object \\`"${id}"\\` in current file.` }));
          } else if (["goTo", "navLink"].includes(cmd)) {
            choices = syms.pages.map(id => ({ label: id, detail: "Page ID", doc: `Page \\`"${id}"\\` in current file.` }));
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
    }, '"', " "),'''

assert old_comp in es, "old_comp not found"
es = es.replace(old_comp, new_comp, 1)
ep.write_text(es, encoding="utf-8")
print("Upgraded vscode-extension/extension.js with context-aware autofill + tab-stop snippets!")
