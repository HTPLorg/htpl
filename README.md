# HTPL v1.2.0: Hyper Text Programming Language

HTPL is a real language in HTML format, with tags for structure and
control, expressions in attributes and `{{}}` interpolation. It ships
a TypeScript runtime, a Rust runtime and a WASM Playground runtime.

Maintainer: Harshvardhan Chopra (@hvcrealm)
Copyright (c) 2026 Harshvardhan Chopra (@hvcrealm)
Licence: MITNC-1.0 (MIT + NO CLAUDE License), source-available, not OSI
Open Source. Copies already released under MIT remain MIT.
Third-party notices are in `THIRD-PARTY-NOTICES.md`.

## Install

HTPL v1.2.0 is standalone. SQLite is bundled inside the main Rust CLI
binary on Linux, macOS and Windows. No Python, Node.js, Rust or
separate SQLite installation is needed to run HTPL programs,
including SQLite programs.

Windows PowerShell:

```powershell
irm https://htpl.hvcrealm.com/install.ps1 | iex
htpl --version
```

Linux and macOS:

```sh
curl -fsSL https://htpl.hvcrealm.com/install | sh
htpl --version
```

Supported release assets are Linux x86_64, macOS arm64 and Windows
x86_64. There is no Linux aarch64 or macOS x86_64 asset in this
release; the installer refuses those platforms honestly.

Windows uses the native PowerShell installer, with no administrator
rights required. It installs to `%USERPROFILE%\.local\bin`, adds
that folder to the user PATH when missing, verifies the SHA-256 and
the installed version, and asks you to open a new terminal. Git Bash
users may still run `install.sh` as an alternative. The Linux and
macOS installer needs curl or wget, a SHA-256 checksum tool and
unzip. The optional
TypeScript dist needs Node.js 20+, and its SQLite builtins need Node
with `node:sqlite` (22.13+ or 23.4+). Native GUI apps need the
platform webview runtime: WebView2 on Windows, WebKitGTK on Linux and
WKWebView on macOS.

Manual downloads are on the
[HTPL v1.2.0 release page](https://github.com/HTPLorg/htpl/releases/tag/v1.2.0).

## What is in 1.2.0

The fifteen-phase expansion, as sound tested subsets with honest
limits: type system with pattern matching; closures and intent
arguments; Fortran arrays; Pascal data structures; Rattle contracts
and `htpl prove`; deterministic cooperative parallelism; HTPL
Chronicle consequence-aware futures with evidence and consent gates;
Future Layer effects, budgets, ask-human, sync state and
accessibility contracts; quantum circuits with ownership-enforced
no-cloning, statevector and noise simulation and OpenQASM; bio and
medical computing for research and education only; physics with
dimensional quantities and uncertainty; metaphysics with epistemic
status distinct from measured physics; Halo UI with 98 components;
LSP, formatter, debugger trace mode, profiler and coverage in both
CLIs.

375 callable builtins are verified identical in both runtimes. The
public-surface inventory documents 377 builtin names, 74 tags, 19 CLI
commands, 82 gadget functions and 98 Halo components.

## Links

- Website and documentation: https://htpl.hvcrealm.com/
- Registry: https://registry.htpl.hvcrealm.com/
- Registry dashboard: https://app.registry.htpl.hvcrealm.com/
- Halo UI documentation: https://haloui.pages.dev/
- Releases: https://github.com/HTPLorg/htpl/releases

## Known limits

- Registry: only hello 0.1.0 is live. greet 0.1.0 registration is the
  first step before `htpl pm install hello` can work end to end.
- Android and iOS are skeletons, not built apps.
- Quantum hardware, npm, crates.io and VS Code Marketplace publishing
  are not live in this release.
- Bio and medical computing is research and education only, not
  diagnosis, prescribing or treatment.
- Quantum simulation output is never hardware output. No quantum
  hardware provider is live in this release.
