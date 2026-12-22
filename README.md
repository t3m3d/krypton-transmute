## Platform roadmap

The macOS build remains the stable implementation. Windows ARM64 work is
tracked separately in [windows/README.md](windows/README.md), with a host and
toolchain diagnostic at `scripts/check-windows-arm64.ps1`.

The Windows edition needs its own WIC/Media Foundation conversion backend and
Windows-native OKUI/Choc GUI entry point; the macOS engine cannot be reused
unchanged because it calls Apple-only tools and POSIX shell commands. A native
ARM64 compiler driver/runtime and complete Windows GUI bindings are release
prerequisites. The port must not fall back to x64 emulation. Linux still needs
a backend.
