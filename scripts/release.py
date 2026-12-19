import subprocess, sys
from pathlib import Path
ver, en_note, de_note = sys.argv[1], sys.argv[2], sys.argv[3]
bare = ver.lstrip("v")
vfile = Path("src/VERSION")
prev = vfile.read_text(encoding="utf-8").strip().lstrip("v")
vfile.write_text(f"v{bare}\n", encoding="utf-8")
for rel in ("README.md", "README.de_DE.md"):
    p = Path(rel)
    p.write_text(p.read_text(encoding="utf-8").replace(prev, bare), encoding="utf-8")
for rel, note in (("CHANGELOG.md", en_note), ("CHANGELOG.de_DE.md", de_note)):
    p = Path(rel)
    t = p.read_text(encoding="utf-8")
    nl = t.find("\n")
    p.write_text(f"{t[:nl+1]}\n## `v{bare}`\n\n- {note}\n\n{t[nl+1:].lstrip()}", encoding="utf-8")
subprocess.run(["zig", "build"], check=True)
