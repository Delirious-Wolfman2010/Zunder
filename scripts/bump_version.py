import re
import sys
from pathlib import Path

if len(sys.argv) != 2 or not re.fullmatch(r"v\d+\.\d+\.\d+-alpha\.\d+", sys.argv[1]):
    raise SystemExit("Usage: python3 scripts/bump_version.py v1.0.0-alpha.45")

tag = sys.argv[1]
bare = tag[1:]
targets = [
    (Path("src/main.zig"), r'const VERSION = "v[^"]+";', f'const VERSION = "{tag}";'),
    (Path("src/compiler.zndr"), r'Zunder Self-Hosted Compiler \(v[^)]+\)', f'Zunder Self-Hosted Compiler ({tag})'),
    (Path("README.md"), r'`v\d+\.\d+\.\d+-alpha\.\d+`', f'`{tag}`'),
    (Path("README.de_DE.md"), r'`v\d+\.\d+\.\d+-alpha\.\d+`', f'`{tag}`'),
    (Path("vscode-extension/package.json"), r'"version": "[^"]+"', f'"version": "{bare}"'),
    (Path("install.sh"), r'ZUNDER_VERSION="\$\{ZUNDER_VERSION:-v[^}]+\}"', f'ZUNDER_VERSION="${{ZUNDER_VERSION:-{tag}}}"'),
]

for path, pat, repl in targets:
    text = path.read_text(encoding="utf-8")
    updated, count = re.subn(pat, repl, text, count=1)
    if count != 1:
        raise SystemExit(f"Expected 1 match in {path}, got {count}")
    path.write_text(updated, encoding="utf-8")

print(f"Bumped all {len(targets)} files to {tag}")
