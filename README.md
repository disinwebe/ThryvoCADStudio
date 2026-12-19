<p align="center">
  <img src="assets/logo.svg" width="112" alt="ThryvoCAD Studio logo">
</p>

<h1 align="center">ThryvoCAD Studio</h1>

<p align="center">
  2D drafting and 3D modeling for Windows, built with Rust.
</p>

<p align="center">
  <a href="LICENSE"><img alt="GPL-3.0 license" src="https://img.shields.io/badge/license-GPL--3.0-blue"></a>
</p>

## Overview

ThryvoCAD Studio is a desktop application for technical drawing, layout work, and solid modeling. It reads and writes DWG and DXF drawings natively, with familiar command-line driven drafting.

The project is under active development. Keep backups of important production drawings.

## Highlights

- **Native drawing workflow** — open, edit, recover, and save DWG and DXF files without a conversion service.
- **Precise 2D drafting** — lines, polylines, curves, splines, hatches, object snaps, tracking, layers, blocks, and external references.
- **Documentation tools** — text, dimensions, leaders, tolerances, tables, model space, paper space, viewports, and plot styles.
- **Kernel-backed 3D modeling** — solid primitives, extrusion, revolution, sweep, loft, Boolean operations, and ACIS entity tessellation.
- **GPU rendering** — accelerated 2D and 3D viewports through `wgpu`, with orthographic and perspective cameras.
- **Extensible workflows** — native plugins, LISP scripting, command scripts, headless conversion, and a line-based JSON automation API.

## File workflows

| Format or workflow | Support |
| --- | --- |
| DWG | Read and write; versioned save targets from R14 through 2018 |
| DXF | Read and write; versioned save targets from R14 through 2018 |
| IFC | Generate 2D floor plans (`IFC2PLAN`) or attach them as reloadable external references |
| IFCCAD | Open and save CAD drawings (`.ifccad`) |
| BAK / SV$ | Open drawing backups and autosave files |
| OBJ | Import polygon meshes |
| SVG / SVGZ | Import vector shapes as a block (`SVGIN`, or `IMPORT`) |
| LandXML | Import `CgPoint` survey points |
| STL | Export 3D mesh data |
| STEP AP203 / AP214 / AP242 | Import B-rep solids; export solids as exact B-reps |
| PDF | Plot layouts and selected geometry |
| CSV | Extract entity property data |
| CTB / STB | Load and edit plot style tables |

## Install

Two Windows packages are built from this repository:

- `ThryvoCADStudio-x64.msi` — installer with Start menu and desktop shortcuts, DWG/DXF file associations, and drawing thumbnails in File Explorer.
- `ThryvoCADStudio-windows-x64.zip` — portable copy; unzip and run `ThryvoCADStudio.exe`.

The packages are not code-signed yet, so Windows SmartScreen may warn about an unknown publisher on first run.

## Languages

ThryvoCAD Studio can follow the system language or use any of these 24 interface languages:

> Arabic · Brazilian Portuguese · Bulgarian · Czech · Dutch · English · Finnish · French · German · Greek · Hindi · Hungarian · Italian · Japanese · Korean · Lao · Polish · Russian · Simplified Chinese · Spanish · Traditional Chinese · Turkish · Uzbek · Vietnamese

Change the language from the application options.

## Build from source

Requirements on Windows:

- Git for Windows
- The Rust toolchain from [rustup](https://rustup.rs), MSVC target, with the "Desktop development with C++" workload of the Visual Studio Build Tools

Build and run:

```powershell
git clone <this repository's URL> ThryvoCADStudio
cd ThryvoCADStudio
cargo build --release --bin ThryvoCADStudio
.\target\release\ThryvoCADStudio.exe
```

The first release build takes a while (around half an hour); later builds are incremental.

### Windows packages

`packaging\windows\build-windows.ps1` builds the application and writes the portable folder and zip to `dist\`. Add `-Msi` to also build the installer; it needs the [WiX Toolset 3.14](https://github.com/wixtoolset/wix3/releases) binaries, either installed or unpacked to `..\.tools\wix` next to the repository:

```powershell
powershell -ExecutionPolicy Bypass -File packaging\windows\build-windows.ps1 -Msi
```

### ThryvoCAD LISP & IDE plugin

The LISP engine and its IDE are a plugin in `plugins/opencad-lisp-and-ide`, built on its own. Stage it next to the application, where the installer puts it:

```bash
bash plugins/opencad-lisp-and-ide/tools/stage-bundled.sh target/release/plugins/opencad.lisp_and_ide
```

The script needs a Bash shell (Git Bash on Windows). It builds the plugin library and the IDE in release mode and copies them with `plugin.toml` into the given folder; the application loads it at the next start.

## Automation

The desktop binary supports one-shot conversion, a persistent headless server, and a client-neutral MCP endpoint for AI applications:

```powershell
ThryvoCADStudio --export input.dwg output.dxf
ThryvoCADStudio --export input-r12.dxf output.dwg --target-version R14
ThryvoCADStudio --serve
ThryvoCADStudio --serve --port 4242
ThryvoCADStudio --mcp
```

The automation server exchanges one JSON object per line over standard input/output or a local TCP socket. The MCP endpoint exposes the live desktop editor to every compatible client; its `audit` and `save_verified` operations check an explicit DWG/DXF target version, reopen the output, compare its semantic manifest, and return a SHA-256 hash. To connect a client, configure it to launch `ThryvoCADStudio --mcp`. See the [automation guide](docs/automation/README.md).

## Plugins

Desktop plugins run in separate processes and communicate with the host through the versioned plugin API. Install them from a local folder through the Plugins window.

- [Plugin architecture](docs/plugin-architecture.md)
- [Plugin template](docs/plugin-template/README.md)

## Project documentation

- [Automation API](docs/automation/README.md)
- [Plugin architecture](docs/plugin-architecture.md)
- [Tessellation pipeline](docs/tessellation.md)
- [Security policy](SECURITY.md)

## Translations

Application translations live in `locales/*/thryvocadstudio.ftl`; source labels map through `crates/ocs_base/src/locale_catalog.rs`.

## Credits and license

ThryvoCAD Studio is based on [Open CAD Studio](https://github.com/HakanSeven12/OpenCADStudio) by Hakan Seven and its contributors. See [NOTICE.md](NOTICE.md) for what was changed.

ThryvoCAD Studio is distributed under the [GNU General Public License v3.0](LICENSE).
