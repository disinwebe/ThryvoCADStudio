# Notice

ThryvoCAD Studio is a modified version of **Open CAD Studio**
(https://github.com/HakanSeven12/OpenCADStudio), copyright © Hakan Seven and
its contributors.

Both the original work and this modified version are licensed under the
GNU General Public License, version 3 or (at your option) any later version.
See [LICENSE](LICENSE).

## Changes from upstream

- Renamed the product, executable, crate and application ID to ThryvoCAD Studio
  (`ThryvoCADStudio.exe`, `com.thryvo.ThryvoCADStudio`).
- New logo and Windows icons.
- New Windows installer identity (UpgradeCode, component and shell-extension
  GUIDs) so it installs side by side with Open CAD Studio.
- Upstream self-update check disabled until ThryvoCAD has its own release feed
  (`crates/ocs_io/src/io/update_check.rs`).
- New launchpad Start page; upstream community content (donations, supporters,
  videos, discussions) removed from the Start page and not fetched.
- Online help, issue, release-notes and donation links, the plugin marketplace
  list and the community font download are turned off, because they pointed at
  the upstream project.
- The bundled LISP plugin is presented as ThryvoCAD LISP; the alias file is
  `thryvo.pgp`.
- README and documentation rewritten for ThryvoCAD Studio; the translated
  READMEs, funding configuration and Homebrew cask were removed.

If you distribute ThryvoCAD Studio binaries, you must also make the complete
corresponding source code available under the GPL.
