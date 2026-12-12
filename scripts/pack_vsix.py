import html, json, os, re, zipfile
import xml.etree.ElementTree as ET
m = re.search(r"1\.0\.0-alpha\.\d+", open("src/main.zig", encoding="utf-8").read())
pkg_path = "vscode-extension/package.json"
pkg = json.load(open(pkg_path, encoding="utf-8"))
if m and pkg.get("version") != m.group(0):
    pkg["version"] = m.group(0)
    json.dump(pkg, open(pkg_path, "w", encoding="utf-8"), indent=2)
    open(pkg_path, "a", encoding="utf-8").write("\n")
ver = pkg["version"]
pub = pkg.get("publisher", "zunder")
name = pkg["name"]
disp = html.escape(pkg.get("displayName", name))
desc = html.escape(pkg.get("description", ""))
ct_ns = "http://openxmlformats.org" + "/package/2006/content-types"
vs_ns = "http://microsoft.com" + "/developer/vsx-schema/2011"
ctypes = (
    '<?xml version="1.0" encoding="utf-8"?>'
    f'<Types xmlns="{ct_ns}">'
    '<Default Extension=".json" ContentType="application/json"/>'
    '<Default Extension=".js" ContentType="application/javascript"/>'
    '<Default Extension=".md" ContentType="text/markdown"/>'
    '<Default Extension=".png" ContentType="image/png"/>'
    '<Default Extension=".woff" ContentType="font/woff"/>'
    '<Default Extension=".vsixmanifest" ContentType="text/xml"/>'
    '</Types>'
)
ident = ET.tostring(ET.Element("Identity", Language="en-US", Id=name, Version=ver, Publisher=pub), encoding="unicode")
manifest = (
    '<?xml version="1.0" encoding="utf-8"?>'
    f'<PackageManifest Version="2.0.0" xmlns="{vs_ns}">'
    f'<Metadata>{ident}<DisplayName>{disp}</DisplayName><Description>{desc}</Description></Metadata>'
    '<Installation><InstallationTarget Id="Microsoft.VisualStudio.Code"/></Installation>'
    '<Dependencies/>'
    '<Assets><Asset Type="Microsoft.VisualStudio.Code.Manifest" Path="extension/package.json"/></Assets>'
    '</PackageManifest>'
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
