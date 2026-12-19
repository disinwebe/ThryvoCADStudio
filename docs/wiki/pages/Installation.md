# Installation

ThryvoCAD Studio is a desktop program for Windows. It adds file associations, printing to system printers, PDF output, plugins, command scripts and command-line automation.

## Windows

| Package | Use it when |
|---|---|
| `ThryvoCADStudio-x64.msi` | You want Start menu and desktop shortcuts, DWG/DXF file associations and drawing thumbnails in File Explorer. Recommended. |
| `ThryvoCADStudio-windows-x64.zip` | You want to run the program without installing it, for example from a USB drive. Unzip it and run `ThryvoCADStudio.exe`. |

The packages are not code-signed yet, so Windows SmartScreen may warn about an unknown publisher the first time.

## Updating

Install the new package over the old one; your settings, aliases and shortcuts are kept. The program does not check for updates by itself.

## Where your settings live

Settings, the alias file (`thryvo.pgp`), shortcuts and your own patterns and linetypes are kept in `%APPDATA%\ThryvoCADStudio`.

## Language

The interface is available in 24 languages. By default it follows the system language. Change it under **Options › General**.

## Building from source

The program is written in Rust. With the Rust toolchain (MSVC) and the Visual Studio Build Tools installed:

```powershell
git clone <this repository's URL> ThryvoCADStudio
cd ThryvoCADStudio
cargo build --release --bin ThryvoCADStudio
```

To build the installer and the portable zip, see `packaging\windows\README.md`.
