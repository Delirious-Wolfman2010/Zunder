$BinDir = Join-Path (Get-Location) "bin"
$UserPath = [Environment]::GetEnvironmentVariable("Path", "User")
if ($UserPath -notlike "*$BinDir*") {
    [Environment]::SetEnvironmentVariable("Path", "$UserPath;$BinDir", "User")
}
$VsCodeExt = Join-Path $env:USERPROFILE ".vscode\extensions\zunder-lang"
if (Test-Path (Join-Path $env:USERPROFILE ".vscode\extensions")) {
    New-Item -ItemType Directory -Force -Path $VsCodeExt | Out-Null
    Copy-Item -Recurse -Force "vscode-extension\*" $VsCodeExt
    Write-Host "Installed Zunder VS Code Extension!"
}
Write-Host "Installed Zunder CLI for Windows! Restart PowerShell to use 'zunder'."
