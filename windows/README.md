# Windows ARM64 port

Status: port preparation; not a release build yet.

This directory is the Windows-specific release surface for Krypton Transmute.
The macOS implementation remains unchanged. The Windows edition must be a
native ARM64 PE application and must not rely on x64 emulation.

## Existing implementation that is reusable

- The four-panel workflow and conversion UX in `src/transmute.ks`.
- Format tables, queue rules, collision-safe output naming, and conversion
  validation in `src/engine.ks`.
- The standard-library toolbox in `src/toolkit.py` for CSV/TSV, JSON,
  common YAML/TOML/XML, markup, EPUB text, subtitles, ZIP/TAR/TGZ, basic
  mesh geometry, encodings, and WOFF.
- The six-size Windows ICO writer's format specification and tests.

## Required Windows backend work

The current engine is not portable as-is. It invokes POSIX shell utilities and
Apple-only tools (`sips`, `textutil`, `cupsfilter`, `afconvert`,
`afinfo`, `avconvert`, `iconutil`, `mktemp`, `find`, `grep`, `awk`,
`stat`, `xxd`). A Windows build must not try to emulate these commands.

Implement a separate Windows backend behind the same conversion-engine
contract:

1. **Filesystem and process layer:** use Krypton's native Windows filesystem
   and process APIs. Treat paths as Unicode; normalize separators only at the
   API boundary. Never build shell command strings from user paths. Use
   argument arrays or direct Windows API calls.
2. **Images:** use Windows Imaging Component (WIC) for decode/encode and
   resizing. Query installed codecs at runtime. Advertise a target only when
   the selected encoder is available. Do not claim AVIF/HEIC output unless a
   matching encoder is present. Keep PNG/JPEG/TIFF/GIF/BMP as the baseline.
3. **Documents and structured data:** retain the pure-Python toolbox where
   possible; use explicit format capability checks. PDF conversion and DOCX/
   ODT fidelity require a separately packaged, licensed and tested provider.
4. **Audio/video:** use Media Foundation for supported Windows codecs. Probe
   source/target support; do not expose formats that cannot be encoded. MP3,
   AAC, FLAC and container support must be tested on clean Windows ARM64.
5. **Icons:** preserve the six-image ICO output; replace temporary-file and
   byte-concatenation shell commands with safe file APIs.
6. **GUI:** port the existing KapsuleUI/OKUI surface to the Windows Choc
   backend. Remove Cocoa/AppKit class calls and macOS-only imports from the
   Windows entry point. Preserve keyboard access, high-DPI scaling, system
   light/dark mode, accessible labels, and resizable layout.
7. **Packaging:** produce ARM64 PE binaries, an ARM64 installer, uninstall
   support, Start Menu shortcuts, file associations, version metadata,
   checksums, and a signed release. No x64 helper process may be required.

## Compiler and UI toolchain gate

The upstream Krypton Windows ARM64 parity matrix currently records the native
runtime and KapsuleUI core as passing, and the ARM64 code generator as working.
It also records important gaps: the normal Windows frontend/driver is not yet
wired to ARM64, the Windows Socam/Win32 windowing sibling is missing, the
Objective-K facade is only partial, and the Windows process/exec path has
known failures. Krypton Transmute imports `k:cocoa` and
`k:socam/window` and uses shell/process operations throughout its engine,
so those are direct blockers, not hypothetical future polish.

Reference: https://github.com/kryptonlang/krypton/blob/main/docs/design/windows-parity-matrix.md

Do not silently fall back to x64 output or claim that a GUI build is ready
until the native driver, Win32 windowing path, and required runtime APIs are
available and verified.

## Release gates

- [ ] Native ARM64 executable verified from PE machine field (`0xAA64`).
- [ ] GUI launches on a clean Windows 11 ARM64 machine without emulation.
- [ ] No Apple tools, POSIX shell, WSL, or x64-only runtime dependencies.
- [ ] All supported formats are capability-probed and documented honestly.
- [ ] Batch conversion, cancellation, collision handling, Unicode paths,
      read-only inputs, locked files, and low-disk-space behavior tested.
- [ ] Existing source files are never modified or overwritten.
- [ ] No network access or telemetry; local-only privacy behavior preserved.
- [ ] Installer, upgrade, uninstall, file associations, and repair tested.
- [ ] Signed artifacts and SHA-256 checksums published.
- [ ] Windows ARM64 CI passes on a native ARM64 runner.

A release is not ready until every required gate is checked. The macOS test
suite does not establish Windows codec, GUI, ABI, or packaging correctness.
