import json, re
from pathlib import Path

zig_docs = Path("src/command_docs.zig").read_text()
docs_obj = {}
for m in re.finditer(r'\.\{\s*\.name = "([^"]+)",\s*\.lib = "([^"]+)",\s*\.syntax = "(.*?)",\s*\.desc = "(.*?)",\s*\.example = "(.*?)"\s*\},', zig_docs):
    name, lib, syn, desc, ex = m.groups()
    docs_obj[name] = {
        "desc": desc.replace('\\"', '"').replace('\\n', '\n'),
        "example": ex.replace('\\"', '"').replace('\\n', '\n'),
        "lib": lib,
        "syntax": syn.replace('\\"', '"').replace('\\n', '\n'),
    }

ext = Path("vscode-extension")
(ext / "command_docs.json").write_text(json.dumps(docs_obj, indent=2, sort_keys=True) + "\n")

tm_path = ext / "syntaxes" / "zunder.tmLanguage.json"
tm = json.loads(tm_path.read_text())
kw_pat = "|".join(sorted(docs_obj.keys(), key=len, reverse=True))
for pat in tm.get("patterns", []):
    if "support.function" in pat.get("name", "") or "keyword" in pat.get("name", ""):
        if "(" in pat.get("match", "") and "|" in pat.get("match", ""):
            pat["match"] = re.sub(r'(\b\()[A-Za-z0-9_|]+(\)\b)', rf'\g<1>{kw_pat}\g<2>', pat["match"], count=1)
tm_path.write_text(json.dumps(tm, indent=2) + "\n")
print(f"Updated vscode-extension/command_docs.json & zunder.tmLanguage.json with {len(docs_obj)} commands!")
