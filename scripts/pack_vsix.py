import json
import os
import zipfile

pkg = json.load(open("vscode-extension/package.json", encoding="utf-8"))
ver = pkg["version"]
pub = pkg.get("publisher", "zunder")
name = pkg["name"]
disp = pkg.get("displayName", name)
desc = pkg.get("description", "")

ctypes = (
    '<?xml version="1.0" encoding="utf-8"?>'
    '<Types xmlns="http://openxmlformats.org">'
    '<Default Extension=".json" ContentType="application/json"/>'
    '<Default Extension=".js" ContentType="application/javascript"/>'
    '<Default Extension=".md" ContentType="text/markdown"/>'
    '<Default Extension=".png" ContentType="image/png"/>'
    '<Default Extension=".woff" ContentType="font/woff"/>'
    '<Default Extension=".vsixmanifest" ContentType="text/xml"/>'
    "</Types>"
)

manifest = (
    '<?xml version="1.0" encoding="utf-8"?>'
    '<PackageManifest Version="2.0.0" xmlns="http://microsoft.com">'
    "<Metadata>"
    f''
    f"<DisplayName>{disp}</DisplayName>"
    f"<Description>{desc}</Description>"
    "</Metadata>"
    "<Installation>"
    '<InstallationTarget Id="Microsoft.VisualStudio.Code"/>'
    "</Installation>"
    "<Dependencies/>"
    "<Assets>"
    '<Asset Type="Microsoft.VisualStudio.Code.Manifest" Path="extension/package.json"/>'
    "</Assets>"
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
