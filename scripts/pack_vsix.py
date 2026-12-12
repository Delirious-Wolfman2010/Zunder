import html
import json
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "vscode-extension"
OUT = SRC / "zunder-lang.vsix"

pkg = json.loads((SRC / "package.json").read_text(encoding="utf-8"))
pub = html.escape(pkg["publisher"], quote=True)
name = html.escape(pkg["name"], quote=True)
ver = html.escape(pkg["version"], quote=True)
disp = html.escape(pkg["displayName"])
desc = html.escape(pkg.get("description", ""))

ns_ct = "http://" + "schemas.openxmlformats.org/package/2006/content-types"
ns_vsix = "http://" + "https://microsoft.com"

content_types = (
    '<?xml version="1.0" encoding="utf-8"?>\n'
    f'<Types xmlns="{ns_ct}">\n'
    '  <Default Extension=".json" ContentType="application/json" />\n'
    '  <Default Extension=".js" ContentType="application/javascript" />\n'
    '  <Default Extension=".png" ContentType="image/png" />\n'
    '  <Default Extension=".md" ContentType="text/markdown" />\n'
    '  <Default Extension=".vsixmanifest" ContentType="text/xml" />\n'
    "</Types>\n"
)

ident = f''
manifest = (
    '<?xml version="1.0" encoding="utf-8"?>\n'
    f'<PackageManifest Version="2.0.0" xmlns="{ns_vsix}">\n'
    "  <Metadata>\n"
    f"    {ident}\n"
    f"    <DisplayName>{disp}</DisplayName>\n"
    f'    <Description xml:space="preserve">{desc}</Description>\n'
    "  </Metadata>\n"
    "  <Installation>\n"
    '    <InstallationTarget Id="Microsoft.VisualStudio.Code" />\n'
    "  </Installation>\n"
    "  <Dependencies />\n"
    "  <Assets>\n"
    '    <Asset Type="Microsoft.VisualStudio.Code.Manifest" Path="extension/package.json" />\n'
    "  </Assets>\n"
    "</PackageManifest>\n"
)

with zipfile.ZipFile(OUT, "w", compression=zipfile.ZIP_DEFLATED) as zf:
    zf.writestr("[Content_Types].xml", content_types)
    zf.writestr("extension.vsixmanifest", manifest)
    for item in sorted(SRC.rglob("*")):
        if item.is_dir() or item.suffix == ".vsix" or item.name.startswith("."):
            continue
        zf.write(item, f"extension/{item.relative_to(SRC).as_posix()}")

print(f"Packed {OUT} ({pkg['publisher']}.{pkg['name']}@{pkg['version']})")
