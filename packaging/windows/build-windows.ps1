# Build ThryvoCAD Studio for Windows (x64).
#
#   powershell -ExecutionPolicy Bypass -File packaging\windows\build-windows.ps1 [-Msi] [-Version 26.51.0]
#
# Output:
#   dist\ThryvoCAD Studio\ThryvoCADStudio.exe   (portable folder)
#   dist\ThryvoCADStudio-windows-x64.zip        (portable zip)
#   dist\ThryvoCADStudio-x64.msi                (with -Msi; needs WiX Toolset v3)
param(
    [switch]$Msi,
    [string]$Version = ""
)
$ErrorActionPreference = "Stop"
$root = Resolve-Path (Join-Path $PSScriptRoot "..\..")
Set-Location $root

Write-Host "==> Building ThryvoCAD Studio (release)"
cargo build --release
if ($LASTEXITCODE -ne 0) { throw "cargo build failed" }
cargo build --release -p dwg-thumbnailer-win
if ($LASTEXITCODE -ne 0) { throw "thumbnailer build failed" }

$exe = Join-Path $root "target\release\ThryvoCADStudio.exe"
$dll = Join-Path $root "target\release\dwg_thumbnailer_win.dll"

$dist = Join-Path $root "dist"
$stage = Join-Path $dist "ThryvoCAD Studio"
if (Test-Path $stage) { Remove-Item -Recurse -Force $stage }
New-Item -ItemType Directory -Force $stage | Out-Null
Copy-Item $exe, $dll $stage
Copy-Item (Join-Path $root "LICENSE"), (Join-Path $root "NOTICE.md") $stage

$zip = Join-Path $dist "ThryvoCADStudio-windows-x64.zip"
if (Test-Path $zip) { Remove-Item -Force $zip }
Compress-Archive -Path (Join-Path $stage "*") -DestinationPath $zip
Write-Host "==> Portable build: $stage"
Write-Host "==> Zip: $zip"

if ($Msi) {
    if (-not $Version) {
        # Cargo version 2026.51.0 -> MSI 26.51.0 (MSI major must be <= 255).
        $line = Select-String -Path (Join-Path $root "Cargo.toml") -Pattern '^version = "(\d+)\.(\d+)\.(\d+)"' | Select-Object -First 1
        $m = $line.Matches[0].Groups
        $Version = "{0}.{1}.{2}" -f ([int]$m[1].Value % 100), $m[2].Value, $m[3].Value
    }
    $wix = $env:WIX
    if (-not $wix) {
        # Portable WiX 3.14 binaries next to the project (..\.tools\wix), else an installed copy.
        $local = Join-Path $root "..\.tools\wix"
        if (Test-Path (Join-Path $local "candle.exe")) { $wix = (Resolve-Path $local).Path }
        else { $wix = (Get-ChildItem "${env:ProgramFiles(x86)}" -Filter "WiX Toolset v3*" -Directory | Select-Object -Last 1).FullName }
    }
    if (-not $wix) { throw "WiX Toolset v3 not found. Extract wix314-binaries.zip to ..\.tools\wix or install WiXToolset.WiXToolset" }
    $bin = if (Test-Path (Join-Path $wix "bin\candle.exe")) { Join-Path $wix "bin" } else { $wix }
    $candle = Join-Path $bin "candle.exe"
    $light = Join-Path $bin "light.exe"
    $win = Join-Path $root "packaging\windows"
    $obj = Join-Path $root "target\wix\"
    New-Item -ItemType Directory -Force $obj | Out-Null
    & $candle -arch x64 "-dVersion=$Version" "-dSource=$exe" "-dThumbDll=$dll" `
        "-dIcon=$(Join-Path $win 'AppIcon.ico')" "-dLicense=$(Join-Path $win 'License.rtf')" `
        (Join-Path $win "main.wxs") (Join-Path $win "ui.wxs") -out $obj
    if ($LASTEXITCODE -ne 0) { throw "candle failed" }
    $msiPath = Join-Path $dist "ThryvoCADStudio-x64.msi"
    & $light (Join-Path $obj "main.wixobj") (Join-Path $obj "ui.wixobj") -ext WixUIExtension `
        -cultures:en-us -loc (Join-Path $win "strings.en-US.wxl") -out $msiPath
    if ($LASTEXITCODE -ne 0) { throw "light failed" }
    Write-Host "==> Installer: $msiPath"
}
