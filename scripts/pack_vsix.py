import html
import json
import os
import zipfile

pkg = json.load(open("vscode-extension/package.json", encoding="utf-8"))
ver = html.escape(pkg["version"], quote=True)
pub = html.escape(pkg.get("publisher", "zunder"), quote=True)
name = html.escape(pkg["name"], quote=True)
disp = html.escape(pkg.get("displayName", pkg["name"]))
desc = html.escape(pkg.get("description", ""))

ns_ct = "http://openxmlformats.org"
ns_vs = "http://microsoft.com"

ctypes = (
    '<?xml version="1.0" encoding="utf-8"?>'
    f'<Types xmlns="{ns_ct}">'
    '<Default Extension=".json" ContentType="application/json"/>'
    '<Default Extension=".js" ContentType="application/javascript"/>'
    '<Default Extension=".md" ContentType="text/markdown"/>'
    '<Default Extension=".png" ContentType="image/png"/>'
    '<Default Extension=".woff" ContentType="font/woff"/>'
    '<Default Extension=".vsixmanifest" ContentType="text/xml"/>'
    "</Types>"
)

ident = f''
manifest = (
    '<?xml version="1.0" encoding="utf-8"?>'
    f'<PackageManifest Version="2.0.0" xmlns="{ns_vs}">'
    f"<Metadata>{ident}<DisplayName>{disp}</DisplayName><Description>{desc}</Description></Metadata>"
    '<Installation><InstallationTarget Id="Microsoft.VisualStudio.Code"/></Installation>'
    "<Dependencies/>"
    '<Assets><Asset Type="Microsoft.VisualStudio.Code.Manifest" Path="extension/package.json"/></Assets>'
    "</PackageManifest>"
)

out = "vscode-extension/zunder-lang.vsix"
skip = {"zunder-lang.vsix", ".DS_Store"}
with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED) as z:
    z.writestr("[Content_Types].xml", ctypes)
    z.writestr("extension.vsixmanifest", manifest)
    for root, _, files in os.walk("vscode-extension"):
        for fn in sorted(files):
            if fn in skip:
                continue
            full = os.path.join(root, fn)
            rel = os.path.relpath(full, "vscode-extension").replace(os.sep, "/")
            z.write(full, f"extension/{rel}")
print(f"packed {out} ({pub}.{name}@{ver})")
