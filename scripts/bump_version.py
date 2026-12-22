import re
import sys
from pathlib import Path

if len(sys.argv) != 2 or not re.fullmatch(r"v\d+\.\d+\.\d+-(alpha|beta)\.\d+", sys.argv[1]):
    raise SystemExit("Usage: python3 scripts/bump_version.py v1.0.0-alpha.96")

tag = sys.argv[1]
num = tag.split(".")[-1]
minor = "2" if "-beta." in tag else "1"
targets = [
    (Path("src/VERSION"), r"v\d+\.\d+\.\d+-(alpha|beta)\.\d+", tag),
    (Path("README.md"), r"`v\d+\.\d+\.\d+-(alpha|beta)\.\d+`", f"`{tag}`"),
    (Path("README.de_DE.md"), r"`v\d+\.\d+\.\d+-(alpha|beta)\.\d+`", f"`{tag}`"),
    (Path("vscode-extension/package.json"), r'"version": "[^"]+"', f'"version": "0.{minor}.{num}"'),
]

for path, pat, repl in targets:
    if not path.exists():
        continue
    text = path.read_text(encoding="utf-8")
    updated, count = re.subn(pat, repl, text, count=1)
    if count != 1:
        raise SystemExit(f"Expected 1 match in {path}, got {count}")
    path.write_text(updated, encoding="utf-8")

inst = Path("install.sh")
if inst.exists():
    itxt = inst.read_text(encoding="utf-8")
    itxt2, c = re.subn(r'ZUNDER_VERSION="\$\{ZUNDER_VERSION:-v[^}]+\}"', f'ZUNDER_VERSION="${{ZUNDER_VERSION:-{tag}}}"', itxt, count=1)
    if c == 1:
        inst.write_text(itxt2, encoding="utf-8")

print(f"Bumped version files cleanly to {tag}")
