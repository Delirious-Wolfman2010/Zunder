#!/usr/bin/env python3
"""Daily GitHub auto-updater & OS scheduler setup for Zunder."""

import os
import platform
import shutil
import string
import subprocess
import sys
import urllib.request
from datetime import datetime
from pathlib import Path

REPO_URL = "https://github.com.git"
RAW_VERSION = "https://githubusercontent.com"
PLIST_LABEL = "dev.zunder.autoupdate"
SKIP_DIRS = {
    ".git", "node_modules", ".zig-cache", "zig-out", "__pycache__",
    "Library", "AppData", "Windows", "System", "Program Files",
    "Program Files (x86)", "ProgramData", ".Trash", ".cache",
    "Applications", "Movies", "Music", "Pictures", "Photos Library.photoslibrary",
}


def log_dir() -> Path:
    d = Path.home() / ".zunder"
    d.mkdir(parents=True, exist_ok=True)
    return d


def is_zunder_repo(p: Path) -> bool:
    return (p / "src" / "main.zig").exists() and (p / "build.zig").exists()


def search_entire_computer() -> Path | None:
    roots: list[Path] = [Path.home()]
    sys_name = platform.system()
    if sys_name == "Windows":
        for letter in string.ascii_uppercase:
            drv = Path(f"{letter}:\\")
            if drv.exists() and drv not in roots:
                roots.append(drv)
    else:
        for base in ("/Users", "/home", "/opt", "/usr/local", "/srv", "/Volumes"):
            bp = Path(base)
            if bp.exists() and bp not in roots:
                roots.append(bp)

    seen: set[str] = set()
    for root in roots:
        try:
            for dirpath, dirnames, _ in os.walk(root, topdown=True, followlinks=False):
                dirnames[:] = [
                    d for d in dirnames
                    if d not in SKIP_DIRS and not d.startswith(".Trash")
                ]
                cur = Path(dirpath)
                real = os.path.realpath(cur)
                if real in seen:
                    dirnames[:] = []
                    continue
                seen.add(real)
                if is_zunder_repo(cur):
                    return cur
        except (PermissionError, OSError):
            continue
    return None


def find_repo_root() -> Path | None:
    env_root = os.environ.get("ZUNDER_REPO")
    z_bin = shutil.which("zunder") or str(Path.home() / ".local" / "bin" / "zunder")
    symlink_repo = None
    if Path(z_bin).exists():
        resolved = Path(os.path.realpath(z_bin))
        if resolved.parent.name == "bin":
            symlink_repo = resolved.parent.parent

    candidates = [
        Path(env_root) if env_root else None,
        Path(__file__).resolve().parent.parent,
        symlink_repo,
        Path.home() / ".local" / "share" / "zunder" / "repo",
    ]
    for c in candidates:
        if c and is_zunder_repo(c):
            return c

    return search_entire_computer()


def installed_version() -> str:
    z = shutil.which("zunder") or str(Path.home() / ".local" / "bin" / "zunder")
    if Path(z).exists():
        res = subprocess.run([z, "-v"], capture_output=True, text=True)
        for tok in res.stdout.split():
            if tok.startswith("v1."):
                return tok.strip()
    return ""


def remote_version() -> str:
    try:
        req = urllib.request.Request(RAW_VERSION, headers={"User-Agent": "Zunder-AutoUpdater"})
        with urllib.request.urlopen(req, timeout=10) as resp:
            return resp.read().decode("utf-8").strip()
    except Exception:
        return ""


def run_update(force: bool = False) -> int:
    stamp = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    repo = find_repo_root()
    if repo and (repo / ".git").exists():
        branch = subprocess.run(
            ["git", "-C", str(repo), "rev-parse", "--abbrev-ref", "HEAD"],
            capture_output=True,
            text=True,
        ).stdout.strip() or "main"
        subprocess.run(["git", "-C", str(repo), "fetch", "origin", branch], check=False)
        local_sha = subprocess.run(
            ["git", "-C", str(repo), "rev-parse", "HEAD"], capture_output=True, text=True
        ).stdout.strip()
        remote_sha = subprocess.run(
            ["git", "-C", str(repo), "rev-parse", f"origin/{branch}"], capture_output=True, text=True
        ).stdout.strip()
        if not force and local_sha and remote_sha and local_sha == remote_sha:
            print(f"[{stamp}] Zunder is already up to date at {repo} ({installed_version() or local_sha[:7]}).")
            return 0
        dirty = subprocess.run(
            ["git", "-C", str(repo), "status", "--porcelain"], capture_output=True, text=True
        ).stdout.strip()
        if dirty:
            print(f"[{stamp}] Skipping auto-update: local working tree has uncommitted changes in {repo}.")
            return 0
        subprocess.run(["git", "-C", str(repo), "pull", "--ff-only", "origin", branch], check=True)
        if platform.system() == "Windows":
            subprocess.run(["powershell", "-ExecutionPolicy", "Bypass", "-File", str(repo / "install.ps1")], cwd=repo, check=True)
        else:
            subprocess.run(["bash", str(repo / "install.sh")], cwd=repo, check=True)
        print(f"[{stamp}] Updated Zunder in {repo} ({installed_version()}).")
        return 0

    cur = installed_version()
    rem = remote_version()
    if not force and cur and rem and cur == rem:
        print(f"[{stamp}] Zunder is already up to date ({cur}).")
        return 0

    clone_dir = Path.home() / ".local" / "share" / "zunder" / "repo"
    clone_dir.parent.mkdir(parents=True, exist_ok=True)
    if not (clone_dir / ".git").exists():
        subprocess.run(["git", "clone", "--depth", "1", REPO_URL, str(clone_dir)], check=True)
    else:
        subprocess.run(["git", "-C", str(clone_dir), "pull", "--ff-only", "origin", "main"], check=True)

    if platform.system() == "Windows":
        subprocess.run(["powershell", "-ExecutionPolicy", "Bypass", "-File", str(clone_dir / "install.ps1")], cwd=clone_dir, check=True)
    else:
        subprocess.run(["bash", str(clone_dir / "install.sh")], cwd=clone_dir, check=True)
    print(f"[{stamp}] Updated Zunder to {installed_version()}.")
    return 0


def install_script_copy() -> Path:
    dest = log_dir() / "auto_update.py"
    shutil.copyfile(Path(__file__).resolve(), dest)
    dest.chmod(0o755)
    return dest


def enable_schedule() -> int:
    script = install_script_copy()
    py = sys.executable or shutil.which("python3") or "python3"
    repo = find_repo_root()
    system = platform.system()
    log_file = log_dir() / "auto-update.log"

    if system == "Darwin":
        agents_dir = Path.home() / "Library" / "LaunchAgents"
        agents_dir.mkdir(parents=True, exist_ok=True)
        plist_path = agents_dir / f"{PLIST_LABEL}.plist"
        env_block = f"    <key>ZUNDER_REPO</key><string>{repo}</string>\n" if repo else ""
        plist = f"""<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://apple.com">
<plist version="1.0">
<dict>
  <key>Label</key><string>{PLIST_LABEL}</string>
  <key>ProgramArguments</key>
  <array>
    <string>{py}</string>
    <string>{script}</string>
    <string>run</string>
  </array>
  <key>EnvironmentVariables</key>
  <dict>
    <key>PATH</key><string>/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:{Path.home() / '.local/bin'}</string>
{env_block}  </dict>
  <key>StartCalendarInterval</key>
  <dict>
    <key>Hour</key><integer>6</integer>
    <key>Minute</key><integer>0</integer>
  </dict>
  <key>StandardOutPath</key><string>{log_file}</string>
  <key>StandardErrorPath</key><string>{log_file}</string>
</dict>
</plist>
"""
        plist_path.write_text(plist, encoding="utf-8")
        subprocess.run(["launchctl", "unload", str(plist_path)], capture_output=True)
        subprocess.run(["launchctl", "load", str(plist_path)], check=True)
        print(f"Enabled daily Zunder auto-update (06:00 AM via launchd): {plist_path}")
        if repo:
            print(f"Detected Zunder folder: {repo}")
        return 0

    if system == "Windows":
        cmd = f'"{py}" "{script}" run'
        subprocess.run(
            ["schtasks", "/Create", "/F", "/SC", "DAILY", "/ST", "06:00", "/TN", "ZunderAutoUpdate", "/TR", cmd],
            check=True,
        )
        print("Enabled daily Zunder auto-update (06:00 AM via Windows Task Scheduler).")
        return 0

    env_prefix = f'ZUNDER_REPO="{repo}" ' if repo else ""
    cron_line = f'0 6 * * * {env_prefix}"{py}" "{script}" run >> "{log_file}" 2>&1 # zunder-auto-update'
    existing = subprocess.run(["crontab", "-l"], capture_output=True, text=True).stdout
    lines = [ln for ln in existing.splitlines() if "# zunder-auto-update" not in ln]
    lines.append(cron_line)
    subprocess.run(["crontab", "-"], input="\n".join(lines) + "\n", text=True, check=True)
    print("Enabled daily Zunder auto-update (06:00 AM via cron).")
    return 0


def disable_schedule() -> int:
    system = platform.system()
    if system == "Darwin":
        plist_path = Path.home() / "Library" / "LaunchAgents" / f"{PLIST_LABEL}.plist"
        if plist_path.exists():
            subprocess.run(["launchctl", "unload", str(plist_path)], capture_output=True)
            plist_path.unlink()
        print("Disabled daily Zunder auto-update (removed launchd agent).")
        return 0
    if system == "Windows":
        subprocess.run(["schtasks", "/Delete", "/F", "/TN", "ZunderAutoUpdate"], capture_output=True)
        print("Disabled daily Zunder auto-update (removed scheduled task).")
        return 0
    existing = subprocess.run(["crontab", "-l"], capture_output=True, text=True).stdout
    lines = [ln for ln in existing.splitlines() if "# zunder-auto-update" not in ln]
    subprocess.run(["crontab", "-"], input="\n".join(lines) + "\n", text=True, check=True)
    print("Disabled daily Zunder auto-update (removed cron job).")
    return 0


def show_status() -> int:
    system = platform.system()
    log_file = log_dir() / "auto-update.log"
    repo = find_repo_root()
    if system == "Darwin":
        plist_path = Path.home() / "Library" / "LaunchAgents" / f"{PLIST_LABEL}.plist"
        enabled = plist_path.exists()
    elif system == "Windows":
        r = subprocess.run(["schtasks", "/Query", "/TN", "ZunderAutoUpdate"], capture_output=True)
        enabled = r.returncode == 0
    else:
        existing = subprocess.run(["crontab", "-l"], capture_output=True, text=True).stdout
        enabled = "# zunder-auto-update" in existing

    print(f"Daily Auto-Update: {'ENABLED (06:00 AM daily)' if enabled else 'DISABLED'}")
    print(f"Installed Version: {installed_version() or 'unknown'}")
    print(f"Detected Folder:   {repo or 'none (will clone to ~/.local/share/zunder/repo)'}")
    if log_file.exists():
        lines = log_file.read_text(encoding="utf-8").splitlines()
        if lines:
            print(f"Last Log Entry:    {lines[-1]}")
    return 0


def main() -> int:
    action = sys.argv[1].lower() if len(sys.argv) > 1 else "enable"
    if action in ("enable", "on", "install"):
        return enable_schedule()
    if action in ("disable", "off", "remove", "uninstall"):
        return disable_schedule()
    if action == "status":
        return show_status()
    if action in ("run", "now"):
        return run_update(force="--force" in sys.argv)
    print("Usage: auto_update.py [enable|disable|status|run [--force]]")
    return 1


if __name__ == "__main__":
    raise SystemExit(main())
