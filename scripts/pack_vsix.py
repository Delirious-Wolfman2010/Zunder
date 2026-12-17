import json
import re
import zipfile
from pathlib import Path

root = Path(__file__).resolve().parent.parent
ext_dir = root / "vscode-extension"
pkg_path = ext_dir / "package.json"
pkg = json.loads(pkg_path.read_text(encoding="utf-8"))

old_ver = pkg["version"]
parts = old_ver.split(".")
parts[-1] = str(int(parts[-1]) + 1)
new_ver = ".".join(parts)
pkg["version"] = new_ver
pkg_path.write_text(json.dumps(pkg, indent=2) + "\n", encoding="utf-8")

main_zig = (root / "src" / "main.zig").read_text(encoding="utf-8")
m = re.search(r'VERSION\s*=\s*"([^"]+)"', main_zig)
lang_ver = m.group(1) if m else "v1.0.0-alpha.84"

readme_path = ext_dir / "README.md"
if readme_path.exists():
    rd = readme_path.read_text(encoding="utf-8")
    rd = re.sub(
        r"Zunder Language for VS Code \([^)]+\)",
        f"Zunder Language for VS Code ({lang_ver} / Extension {new_ver})",
        rd,
    )
    rd = rd.replace("192 Zunder commands", "407 Zunder commands")
    readme_path.write_text(rd, encoding="utf-8")

vsix_path = ext_dir / "zunder-lang.vsix"
with zipfile.ZipFile(vsix_path, "w", zipfile.ZIP_DEFLATED) as zf:
    for p in sorted(ext_dir.rglob("*")):
        if not p.is_file() or p == vsix_path or p.name == ".DS_Store":
            continue
        zf.write(p, f"extension/{p.relative_to(ext_dir).as_posix()}")

print(f"Packaged vscode-extension/zunder-lang.vsix as v{new_ver} (from {old_ver}, lang {lang_ver})")
