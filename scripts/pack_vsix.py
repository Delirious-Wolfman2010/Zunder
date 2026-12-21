import json
import shutil
import sys
import zipfile
from pathlib import Path

root = Path(__file__).resolve().parent.parent
ext_dir = root / "vscode-extension"
pkg_path = ext_dir / "package.json"
pkg = json.loads(pkg_path.read_text(encoding="utf-8"))

old_ver = pkg["version"]
if "--no-bump" not in sys.argv:
    parts = old_ver.split(".")
    parts[-1] = str(int(parts[-1]) + 1)
    new_ver = ".".join(parts)
    pkg["version"] = new_ver
    pkg_path.write_text(json.dumps(pkg, indent=2) + "\n", encoding="utf-8")
else:
    new_ver = old_ver

root_readme = root / "README.md"
if root_readme.exists():
    shutil.copyfile(root_readme, ext_dir / "README.md")

vsix_path = ext_dir / "zunder-lang.vsix"
with zipfile.ZipFile(vsix_path, "w", zipfile.ZIP_DEFLATED) as zf:
    for p in sorted(ext_dir.rglob("*")):
        if not p.is_file() or p == vsix_path or p.name == ".DS_Store":
            continue
        zf.write(p, f"extension/{p.relative_to(ext_dir).as_posix()}")

print(f"Packaged vscode-extension/zunder-lang.vsix as v{new_ver} (synced README.md & command_docs.json)")
