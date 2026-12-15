import json, re, zipfile
from pathlib import Path

ext_dir = Path("vscode-extension")
vsix_path = ext_dir / "zunder-lang.vsix"
pkg_data = json.loads((ext_dir / "package.json").read_text(encoding="utf-8"))
raw_ver = pkg_data["version"]
m = re.search(r"alpha\.(\d+)", raw_ver)
vsix_ver = f"0.1.{m.group(1)}" if m else raw_ver.split("-")[0]
pkg_data["version"] = vsix_ver

sch = "http:" + "//schemas." + "microsoft" + ".com/developer/vsx-schema"
opc = "http:" + "//schemas." + "openxmlformats" + ".org/package/2006/content-types"
gh = "https:" + "//github" + ".com/Delirious-Wolfman2010/Zunder"
lt, gt = chr(60), chr(62)

manifest_xml = "\n".join([
    f"{lt}?xml version=\"1.0\" encoding=\"utf-8\"?{gt}",
    f"{lt}PackageManifest Version=\"2.0.0\" xmlns=\"{sch}/2011\" xmlns:d=\"{sch}-design/2011\"{gt}",
    f"  {lt}Metadata{gt}",
    f"    {lt}Identity Language=\"en-US\" Id=\"zunder-lang\" Version=\"{vsix_ver}\" Publisher=\"Zunder-Studios\" /{gt}",
    f"    {lt}DisplayName{gt}Zunder Language{lt}/DisplayName{gt}",
    f"    {lt}Description xml:space=\"preserve\"{gt}Syntax highlighting, live preview, themes, hover docs, and file icons for Zunder (.zunder, .zndr){lt}/Description{gt}",
    f"    {lt}Tags{gt}zunder,zndr,language,theme,webgl,canvas{lt}/Tags{gt}",
    f"    {lt}Categories{gt}Programming Languages,Themes{lt}/Categories{gt}",
    f"    {lt}GalleryFlags{gt}Public{lt}/GalleryFlags{gt}",
    f"    {lt}Properties{gt}",
    f"      {lt}Property Id=\"Microsoft.VisualStudio.Code.Engine\" Value=\"^1.75.0\" /{gt}",
    f"      {lt}Property Id=\"Microsoft.VisualStudio.Code.ExtensionDependencies\" Value=\"\" /{gt}",
    f"      {lt}Property Id=\"Microsoft.VisualStudio.Code.ExtensionPack\" Value=\"\" /{gt}",
    f"      {lt}Property Id=\"Microsoft.VisualStudio.Code.ExtensionKind\" Value=\"ui,workspace\" /{gt}",
    f"      {lt}Property Id=\"Microsoft.VisualStudio.Code.LocalizedLanguages\" Value=\"\" /{gt}",
    f"      {lt}Property Id=\"Microsoft.VisualStudio.Services.Links.Source\" Value=\"{gh}\" /{gt}",
    f"      {lt}Property Id=\"Microsoft.VisualStudio.Services.Links.Getstarted\" Value=\"{gh}\" /{gt}",
    f"      {lt}Property Id=\"Microsoft.VisualStudio.Services.Links.GitHub\" Value=\"{gh}\" /{gt}",
    f"      {lt}Property Id=\"Microsoft.VisualStudio.Services.GitHubFlavoredMarkdown\" Value=\"true\" /{gt}",
    f"      {lt}Property Id=\"Microsoft.VisualStudio.Services.Content.Pricing\" Value=\"Free\" /{gt}",
    f"    {lt}/Properties{gt}",
    f"    {lt}Icon{gt}extension/icon.png{lt}/Icon{gt}",
    f"  {lt}/Metadata{gt}",
    f"  {lt}Installation{gt}",
    f"    {lt}InstallationTarget Id=\"Microsoft.VisualStudio.Code\" /{gt}",
    f"  {lt}/Installation{gt}",
    f"  {lt}Dependencies /{gt}",
    f"  {lt}Assets{gt}",
    f"    {lt}Asset Type=\"Microsoft.VisualStudio.Code.Manifest\" d:Source=\"File\" Path=\"extension/package.json\" Addressable=\"true\" /{gt}",
    f"    {lt}Asset Type=\"Microsoft.VisualStudio.Services.Content.Details\" d:Source=\"File\" Path=\"extension/README.md\" Addressable=\"true\" /{gt}",
    f"    {lt}Asset Type=\"Microsoft.VisualStudio.Services.Content.License\" d:Source=\"File\" Path=\"extension/LICENSE.txt\" Addressable=\"true\" /{gt}",
    f"    {lt}Asset Type=\"Microsoft.VisualStudio.Services.Icons.Default\" d:Source=\"File\" Path=\"extension/icon.png\" Addressable=\"true\" /{gt}",
    f"  {lt}/Assets{gt}",
    f"{lt}/PackageManifest{gt}",
])

content_types_xml = "\n".join([
    f"{lt}?xml version=\"1.0\" encoding=\"utf-8\"?{gt}",
    f"{lt}Types xmlns=\"{opc}\"{gt}",
    f"  {lt}Default Extension=\".json\" ContentType=\"application/json\" /{gt}",
    f"  {lt}Default Extension=\".js\" ContentType=\"application/javascript\" /{gt}",
    f"  {lt}Default Extension=\".md\" ContentType=\"text/markdown\" /{gt}",
    f"  {lt}Default Extension=\".png\" ContentType=\"image/png\" /{gt}",
    f"  {lt}Default Extension=\".txt\" ContentType=\"text/plain\" /{gt}",
    f"  {lt}Default Extension=\".vsixmanifest\" ContentType=\"text/xml\" /{gt}",
    f"{lt}/Types{gt}",
])

with zipfile.ZipFile(vsix_path, "w", zipfile.ZIP_DEFLATED) as zout:
    zout.writestr("[Content_Types].xml", content_types_xml)
    zout.writestr("extension.vsixmanifest", manifest_xml)
    zout.writestr("extension/package.json", json.dumps(pkg_data, indent=2) + "\n")
    for f in sorted(ext_dir.rglob("*")):
        if f.is_file() and not f.name.endswith(".vsix") and f.name != "package.json":
            rel = f.relative_to(ext_dir).as_posix()
            zout.write(f, f"extension/{rel}")
print(f"Packaged {vsix_path} as v{vsix_ver} (from {raw_ver})")
