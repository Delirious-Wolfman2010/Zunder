import re
from pathlib import Path

comp = Path("src/compiler.zig").read_text()

# Extract library mappings from requiredLib
lib_map = {}
for arr_name, lib in [
    ("ui_cmds", "ui"), ("canvas_cmds", "canvas"), ("three_cmds", "threeD"),
    ("input_cmds", "input"), ("audio_cmds", "audio"), ("net_cmds", "net"),
    ("math_cmds", "math"), ("anim_cmds", "anim"), ("str_cmds", "str"),
    ("fs_cmds", "fs"), ("sys_cmds", "sys"),
]:
    m = re.search(rf'const {arr_name} = \[_\]\[\]const u8\{{([^}}]+)\}};', comp)
    if m:
        for cmd in re.findall(r'"([^"]+)"', m.group(1)):
            lib_map[cmd] = lib

# Extract all commands handled in parseStmt
all_cmds = sorted(set(re.findall(r'std\.mem\.eql\(u8, cmd, "([^"]+)"\)', comp)))
for kw in ["let", "if", "elif", "else", "while", "repeat", "for", "fn", "return", "try", "catch", "end", "use"]:
    if kw not in all_cmds:
        all_cmds.append(kw)
all_cmds = sorted(set(all_cmds))

# Extract colors & physics from src/lib/
lib_entries = {}
for zfile in sorted(Path("src/lib").glob("*.zunder")):
    lname = zfile.stem
    for line in zfile.read_text().splitlines():
        m = re.match(r'^(?:fn|let)\s+([A-Za-z0-9_]+)(.*)', line.strip())
        if m:
            name, rest = m.group(1), m.group(2).strip()
            if name.startswith("_"): continue
            syn = f"{name} {rest}".strip() if line.startswith("fn ") else name
            lib_entries[name] = (lname, syn, f"Standard library `{lname}` item.", f'use "{lname}"\\n{syn}')

# Parse existing ALL_DOCS entries
docs_path = Path("src/command_docs.zig")
existing = {}
for m in re.finditer(r'\.\{\s*\.name = "([^"]+)",\s*\.lib = "([^"]+)",\s*\.syntax = "([^"]+)",\s*\.desc = "([^"]+)",\s*\.example = "([^"]+)"\s*\}', docs_path.read_text()):
    name, lib, syn, desc, ex = m.groups()
    lib = lib_map.get(name, lib)
    if desc.startswith("Standard library `") and name in lib_map:
        desc = f"Built-in `{lib}` command."
        ex = syn
    existing[name] = (lib, syn, desc, ex)

# Merge everything
final_docs = {}
for cmd in all_cmds:
    lib = lib_map.get(cmd, "core")
    if cmd in existing:
        _, syn, desc, ex = existing[cmd]
        final_docs[cmd] = (lib, syn, desc, ex)
    else:
        final_docs[cmd] = (lib, f"{cmd} ...", f"Built-in `{lib}` command.", cmd)

for name, tup in lib_entries.items():
    final_docs[name] = tup

# Write src/command_docs.zig
lines = [
    "pub const CommandDoc = struct { name: []const u8, lib: []const u8, syntax: []const u8, desc: []const u8, example: []const u8 };",
    "pub const ALL_DOCS = [_]CommandDoc{",
]
for name in sorted(final_docs):
    lib, syn, desc, ex = final_docs[name]
    lines.append(f'    .{{ .name = "{name}", .lib = "{lib}", .syntax = "{syn}", .desc = "{desc}", .example = "{ex}" }},')
lines.append("};")
docs_path.write_text("\n".join(lines) + "\n")

# Write COMMANDS.md grouped by library
by_lib = {}
for name, (lib, syn, desc, ex) in sorted(final_docs.items()):
    by_lib.setdefault(lib, []).append((name, syn, desc))

md = [f"# Zunder Command Reference ({len(final_docs)} Commands)\n"]
order = ["core", "ui", "canvas", "threeD", "input", "audio", "net", "math", "str", "fs", "sys", "anim", "colors", "physics"]
for lib in order + [k for k in sorted(by_lib) if k not in order]:
    if lib not in by_lib: continue
    md.append(f"## `{lib}` ({len(by_lib[lib])})\n")
    md.append("| Command | Syntax | Description |")
    md.append("|---|---|---|")
    for name, syn, desc in by_lib[lib]:
        md.append(f"| `{name}` | `{syn}` | {desc} |")
    md.append("")
Path("COMMANDS.md").write_text("\n".join(md))

# Update VS Code grammar if present
tm = Path("vscode-zunder/syntaxes/zunder.tmLanguage.json")
if tm.exists():
    tms = tm.read_text()
    kw_pat = "|".join(sorted(final_docs.keys(), key=len, reverse=True))
    tms = re.sub(r'(\\b\()[a-zA-Z0-9_|]+(\)\\b)', rf'\g<1>{kw_pat}\g<2>', tms, count=1)
    tm.write_text(tms)

print(f"Synced {len(final_docs)} commands across {len(by_lib)} libraries into src/command_docs.zig & COMMANDS.md!")
