$ErrorActionPreference = "Stop"
New-Item -ItemType Directory -Force -Path "bin" | Out-Null

if (-not (Test-Path "bin\zunder.exe") -or ($args -contains "--rebuild")) {
    if (Get-Command zig -ErrorAction SilentlyContinue) {
        zig build-exe src/main.zig -fllvm -ODebug --name zunder
        Move-Item -Force zunder.exe bin\zunder.exe
        Remove-Item -Force -ErrorAction SilentlyContinue zunder.pdb
    } else {
        Write-Error "Precompiled bin\zunder.exe not found and Zig is not installed."
        exit 1
    }
}

$UserBin = "$env:USERPROFILE\.local\bin"
New-Item -ItemType Directory -Force -Path $UserBin | Out-Null
Copy-Item -Force bin\zunder.exe "$UserBin\zunder.exe"

$CurrentPath = [Environment]::GetEnvironmentVariable("Path", "User")
if ($CurrentPath -notlike "*$UserBin*") {
    [Environment]::SetEnvironmentVariable("Path", "$CurrentPath;$UserBin", "User")
}

$CodeCmd = Get-Command code -ErrorAction SilentlyContinue
if ($CodeCmd -and (Test-Path "vscode-extension\zunder-lang.vsix")) {
    & $CodeCmd.Source --install-extension vscode-extension\zunder-lang.vsix --force | Out-Null
}

Write-Host "Installed Zunder CLI & VS Code Extension (v1.0.0-alpha.42) on Windows!"
