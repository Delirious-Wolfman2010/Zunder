$ErrorActionPreference = "Stop"

$Repo = "Delirious-Wolfman2010/Zunder"
$Version = if ($env:ZUNDER_VERSION) { $env:ZUNDER_VERSION } else { "v1.0.0-alpha.44" }
$UserBin = Join-Path $env:USERPROFILE ".local\bin"
New-Item -ItemType Directory -Force -Path $UserBin | Out-Null
$zExe = Join-Path $UserBin "zunder.exe"

$installedPrebuilt = $false
if (-not ($args -contains "--rebuild")) {
    $zipUrl = (@("https:/", "github.com", $Repo, "releases", "download", $Version, "zunder-windows-x86_64.zip") -join "/")
    $tmpDir = Join-Path ([IO.Path]::GetTempPath()) ("zunder-" + [guid]::NewGuid().ToString("N"))
    New-Item -ItemType Directory -Force -Path $tmpDir | Out-Null
    try {
        $zipPath = Join-Path $tmpDir "zunder.zip"
        Invoke-WebRequest -Uri $zipUrl -OutFile $zipPath -UseBasicParsing
        Expand-Archive -Path $zipPath -DestinationPath $tmpDir -Force
        $found = Get-ChildItem -Path $tmpDir -Filter "zunder.exe" -Recurse | Select-Object -First 1
        if (-not $found) { throw "zunder.exe missing from archive" }
        Copy-Item -Force $found.FullName $zExe
        $installedPrebuilt = $true
        Write-Host "Installed prebuilt Zunder (windows-x86_64)!"
    } catch {
        Write-Warning "Prebuilt download failed ($($_.Exception.Message)); falling back to Zig build."
    } finally {
        Remove-Item -Recurse -Force -ErrorAction SilentlyContinue $tmpDir
    }
}

if (-not $installedPrebuilt) {
    if (Get-Command zig -ErrorAction SilentlyContinue) {
        zig build -Doptimize=ReleaseSafe
        Copy-Item -Force "zig-out\bin\zunder.exe" $zExe
    } else {
        Write-Error "Prebuilt download failed and Zig is not installed."
        exit 1
    }
}

$CurrentPath = [Environment]::GetEnvironmentVariable("Path", "User")
$segments = if ($CurrentPath) { $CurrentPath -split ";" } else { @() }
if ($segments -notcontains $UserBin) {
    $newPath = if ($CurrentPath) { "$CurrentPath;$UserBin" } else { $UserBin }
    [Environment]::SetEnvironmentVariable("Path", $newPath, "User")
}

$codeBins = @()
$CodeCmd = Get-Command code -ErrorAction SilentlyContinue
if ($CodeCmd) { $codeBins += $CodeCmd.Source }
foreach ($cand in @(
    (Join-Path $env:LOCALAPPDATA "Programs\Microsoft VS Code\bin\code.cmd"),
    (Join-Path $env:ProgramFiles "Microsoft VS Code\bin\code.cmd")
)) {
    if ((Test-Path $cand) -and ($codeBins -notcontains $cand)) { $codeBins += $cand }
}
$vsixPath = "vscode-extension\zunder-lang.vsix"
$tempVsix = $null
if (-not (Test-Path $vsixPath)) {
    $vsixUrl = (@("https:/", "github.com", $Repo, "releases", "download", $Version, "zunder-lang.vsix") -join "/")
    $tempVsix = Join-Path ([IO.Path]::GetTempPath()) ("zunder-" + [guid]::NewGuid().ToString("N") + ".vsix")
    try {
        Invoke-WebRequest -Uri $vsixUrl -OutFile $tempVsix -UseBasicParsing
        $vsixPath = $tempVsix
    } catch {
        $vsixPath = $null
    }
}
if ($vsixPath -and (Test-Path $vsixPath)) {
    foreach ($binPath in $codeBins) {
        & $binPath --install-extension $vsixPath --force | Out-Null
    }
}
if ($tempVsix) { Remove-Item -Force -ErrorAction SilentlyContinue $tempVsix }

$ver = (& $zExe version) 2>$null
if (-not $ver) { $ver = $Version }
Write-Host "Installed $ver on Windows!"

New-Item -Path "HKCU:\Software\Classes\Zunder.Source\shell\open\command" -Force | Out-Null
Set-ItemProperty -Path "HKCU:\Software\Classes\Zunder.Source" -Name "(Default)" -Value "Zunder Source"
Set-ItemProperty -Path "HKCU:\Software\Classes\Zunder.Source\shell\open\command" -Name "(Default)" -Value "`"$zExe`" run `"%1`""
foreach ($ext in @(".zndr", ".zunder")) {
    New-Item -Path "HKCU:\Software\Classes\$ext" -Force | Out-Null
    Set-ItemProperty -Path "HKCU:\Software\Classes\$ext" -Name "(Default)" -Value "Zunder.Source"
}
