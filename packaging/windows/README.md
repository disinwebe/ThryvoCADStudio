# Windows packaging

This directory holds the WiX configuration (`main.wxs`), the icons, and `build-windows.ps1`, which builds the Windows packages of ThryvoCAD Studio.

## Building the packages

From the repository root:

```powershell
powershell -ExecutionPolicy Bypass -File packaging\windows\build-windows.ps1 -Msi
```

The script builds the application in release mode and writes to `dist\`:

- `ThryvoCAD Studio\` — the portable folder (`ThryvoCADStudio.exe`, `LICENSE`, `NOTICE.md`).
- `ThryvoCADStudio-windows-x64.zip` — that folder, zipped.
- `ThryvoCADStudio-x64.msi` — the installer (only with `-Msi`): Start menu and desktop shortcuts, DWG/DXF file associations, and the File Explorer thumbnail handler.

`-Msi` needs the [WiX Toolset 3.14](https://github.com/wixtoolset/wix3/releases) binaries (`candle.exe`, `light.exe`). The script looks for them in `..\.tools\wix` next to the repository, then in the WiX install folder under Program Files. Unpacking `wix314-binaries.zip` into `.tools\wix` avoids the WiX installer, which needs .NET 3.5.

## Version scheme

Versions are calendar based (`2026.51` = year and week). Windows Installer limits the major version to 255, so the MSI maps the year `2026` to `26`: version `2026.51` installs as `26.51.0`.

The installer's `UpgradeCode` in `main.wxs` must stay the same across releases so a new MSI replaces the installed one.

## Signing

The packages are not code-signed yet, so Windows SmartScreen warns about an unknown publisher. Sign `ThryvoCADStudio.exe` and the MSI with `signtool` once a code-signing certificate is available.
