import base64, json, os, sys, urllib.request, urllib.error
from pathlib import Path

pkg = json.loads(Path("vscode-extension/package.json").read_text(encoding="utf-8"))
publisher = pkg["publisher"]
name = pkg["name"]
version = pkg["version"]
vsix_path = Path("vscode-extension/zunder-lang.vsix")

pat_file = Path.home() / ".zunder_vsce_pat"
pat = os.environ.get("VSCE_PAT") or (pat_file.read_text(encoding="utf-8").strip() if pat_file.exists() else "")
if not pat:
    print("Missing VSCE_PAT! Save your Azure DevOps PAT (Marketplace -> Manage) to ~/.zunder_vsce_pat")
    sys.exit(1)

if not vsix_path.exists():
    print("Missing vscode-extension/zunder-lang.vsix! Run python3 scripts/package_vsix.py first.")
    sys.exit(1)

b64_vsix = base64.b64encode(vsix_path.read_bytes()).decode("ascii")
payload = json.dumps({"extensionManifest": b64_vsix}).encode("utf-8")
auth = base64.b64encode(f":{pat}".encode("ascii")).decode("ascii")
url = f"https://visualstudio.com{publisher}/extensions/{name}"

req = urllib.request.Request(
    url,
    data=payload,
    method="PUT",
    headers={
        "Authorization": f"Basic {auth}",
        "Content-Type": "application/json",
        "Accept": "application/json;api-version=7.1-preview.1",
    },
)
try:
    with urllib.request.urlopen(req) as resp:
        print(f"Published {publisher}.{name} v{version} to VS Code Marketplace! (HTTP {resp.status})")
except urllib.error.HTTPError as e:
    print(f"Marketplace publish failed (HTTP {e.code}): {e.read().decode('utf-8', errors='replace')}")
    sys.exit(1)
