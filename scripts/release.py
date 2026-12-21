import subprocess
import sys
from datetime import date
from pathlib import Path

if len(sys.argv) != 4:
    raise SystemExit("Usage: python3 scripts/release.py v1.0.0-alpha.99 'English note' 'German note'")

ver, en_note, de_note = sys.argv[1], sys.argv[2], sys.argv[3]
tag = ver if ver.startswith("v") else f"v{ver}"
today = date.today().isoformat()

subprocess.run([sys.executable, "scripts/bump_version.py", tag], check=True)
subprocess.run([sys.executable, "scripts/pack_vsix.py", "--no-bump"], check=True)

for rel, note in (("CHANGELOG.md", en_note), ("CHANGELOG.de_DE.md", de_note)):
    p = Path(rel)
    t = p.read_text(encoding="utf-8")
    entry = f"## [{tag}] - {today}\n- {note}\n\n"
    if f"## [{tag}]" not in t:
        p.write_text(entry + t, encoding="utf-8")

subprocess.run(["zig", "build"], check=True)
print(f"Prepared release {tag} cleanly.")
