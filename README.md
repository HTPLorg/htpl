# HTPL

## Hyper Text Programming Language

**Write real programs in HTML format.**

HTPL is a full-stack programming language for people who already think in HTML. Structure, logic, interface, server routes and data can live in one readable `.htpl` file. Tags provide structure and control, attributes hold expressions, and `{{ }}` interpolation connects values to the page.

Build command-line tools, websites, APIs, desktop apps, data workflows and scientific programs without first assembling a large toolchain. HTPL ships as one standalone binary with SQLite built in.

[Website and documentation](https://htpl.hvcrealm.com/) · [Try the Playground](https://htpl.hvcrealm.com/#playground) · [Download HTPL](https://github.com/HTPLorg/htpl/releases/latest) · [Gadget Registry](https://registry.htpl.hvcrealm.com/) · [Halo UI](https://haloui.pages.dev/)

## A first taste

```html
<htpl>
  <var name="name" type="string">World</var>

  <h1>Hello, {{name}}</h1>
  <p>The page and the API below live in the same file.</p>

  <server port="3000">
    <route path="/api/hello" method="GET">
      <return value="{message: 'Hello, ' + name}" />
    </route>
  </server>
</htpl>
```

Save it as `hello.htpl`, then run:

```sh
htpl run hello.htpl
```

## Install HTPL

### Windows

Open PowerShell and run:

```powershell
irm https://htpl.hvcrealm.com/install.ps1 | iex
htpl --version
```

No administrator rights are required.

### Linux and macOS

```sh
curl -fsSL https://htpl.hvcrealm.com/install | sh
htpl --version
```

The main HTPL binary is standalone. SQLite is bundled inside it, so Python, Node.js, Rust and a separate SQLite installation are not required to run HTPL programs.

Manual downloads and checksums are available on the [releases page](https://github.com/HTPLorg/htpl/releases).

## Why HTPL?

- **HTML you can program.** Familiar markup becomes a real language with variables, functions, types, control flow, imports and ownership-aware memory.
- **Full-stack in one file.** Build the interface and its API together, then grow into separate files and packages as the project grows.
- **Ready when you are.** The standalone binary includes SQLite and a large standard library for files, JSON, HTTP, data, dates, cryptography and more.
- **Beautiful interfaces with Halo.** Halo brings a complete HTPL-native UI system with components, utilities, motion and animated backgrounds.
- **Packages called gadgets.** Discover and install reusable HTPL packages from the Gadget Registry.
- **Tools included.** Use the formatter, language server, debugger, profiler, coverage tools, test runner and VS Code extension.
- **Serious computing.** Work with typed data, scientific arrays, contracts and proof checks, physics quantities, quantum circuit simulation, and bioinformatics and medical research workflows.
- **Ideas beyond ordinary control flow.** HTPL Chronicle lets a program explore possible futures, record evidence and consequences, and ask for consent before committing an action.

## Explore HTPL

- [Documentation](https://htpl.hvcrealm.com/)
- [Playground](https://htpl.hvcrealm.com/#playground)
- [Halo UI](https://haloui.pages.dev/)
- [Gadget Registry](https://registry.htpl.hvcrealm.com/)
- [Publish a gadget](https://app.registry.htpl.hvcrealm.com/)
- [Releases](https://github.com/HTPLorg/htpl/releases)

## Current release

HTPL v1.2.0 is available for:

- Windows x86_64
- Linux x86_64
- macOS on Apple Silicon

The release also includes offline documentation and the HTPL extension for VS Code.

## Good to know

- HTPL source code is not public yet. This repository is the public home for downloads, installers, release notes and project links.
- The Gadget Registry is young and its catalogue is still growing.
- Android and iOS support is in preview and is not yet a finished app-building route.
- Quantum tools simulate circuits locally. They do not submit jobs to quantum hardware.
- Bio and medical tools are for research and education. They are not for diagnosis, prescribing or treatment.
- Native GUI apps use the platform webview: WebView2 on Windows, WebKitGTK on Linux and WKWebView on macOS.

## Maintainer and licence

HTPL is maintained by **Harshvardhan Chopra ([@hvcrealm](https://github.com/HVCrealm))**.

Copyright (c) 2026 Harshvardhan Chopra (@hvcrealm)

HTPL is licensed under **MITNC-1.0 (MIT + NO CLAUDE License)**. It is source-available, not OSI Open Source. Copies already released under MIT remain under MIT. See [LICENSE](LICENSE) and [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).
