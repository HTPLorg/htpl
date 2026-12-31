# HTPL

## Hyper Text Programming Language

**Write real programs in HTML format.**

HTPL is a full-stack programming language for people who already think in HTML. Structure, logic, interface, server routes and data can live in one readable `.htpl` file. Tags provide structure and control, attributes hold expressions, and `{{ }}` interpolation connects values to the page.

Build command-line tools, websites, APIs, desktop apps, data workflows and scientific programs. HTPL ships as one standalone binary with SQLite built in.

[Website and documentation](https://htpl.hvcrealm.com/) · [Try the Playground](https://htpl.hvcrealm.com/#playground) · [Download HTPL](https://github.com/HTPLorg/htpl/releases/latest) · [Gadget Registry](https://registry.htpl.hvcrealm.com/) · [Halo UI](https://haloui.pages.dev/)

<a href="https://www.producthunt.com/products/htpl?embed=true&utm_source=badge-featured&utm_medium=badge&utm_campaign=badge-htpl" target="_blank" rel="noopener noreferrer"><img alt="HTPL - Write full-stack apps in one HTML-format file | Product Hunt" width="250" height="54" src="https://api.producthunt.com/widgets/embed-image/v1/featured.svg?post_id=1393362&theme=neutral&t=1798705943547" /></a>

## See it run

<table>
<tr><th>Program (scores.htpl)</th><th>Output</th></tr>
<tr><td><pre>&lt;htpl&gt;
  &lt;var name=&quot;db&quot; value=&quot;sqlite_open(&#x27;:memory:&#x27;)&quot; /&gt;
  &lt;var name=&quot;t&quot; value=&quot;sqlite_exec(db, &#x27;CREATE TABLE scores (name TEXT, points INTEGER)&#x27;)&quot; /&gt;
  &lt;var name=&quot;i&quot; value=&quot;sqlite_exec(db, &#x27;INSERT INTO scores VALUES (?, ?), (?, ?)&#x27;, [&#x27;asha&#x27;, 42, &#x27;ben&#x27;, 35])&quot; /&gt;
  &lt;var name=&quot;rows&quot; value=&quot;sqlite_query(db, &#x27;SELECT name, points FROM scores WHERE points &gt;= 40&#x27;)&quot; /&gt;
  &lt;for each=&quot;row in rows&quot;&gt;
    &lt;print value=&quot;row.name + &#x27; passed with &#x27; + str(row.points) + &#x27; points&#x27;&quot; /&gt;
  &lt;/for&gt;
&lt;/htpl&gt;</pre></td><td><pre>asha passed with 42 points</pre></td></tr>
</table>

Run it with `htpl run scores.htpl`. The logic, the SQLite table, the
insert and the query are all in the one file. SQLite is built into
the HTPL binary, so there is nothing extra to install.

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

Supported platforms are Windows x86_64, Linux x86_64 and macOS on
Apple Silicon (arm64) only. Intel Macs are not supported: there is
no macOS x86_64 build, and the installer will say so instead of
installing the wrong binary.

The main HTPL binary is standalone. SQLite is bundled inside it, so Python, Node.js, Rust and a separate SQLite installation are not required to run HTPL programs.

Manual downloads and checksums are available on the [releases page](https://github.com/HTPLorg/htpl/releases).

## Why HTPL?

- **HTML you can program.** Familiar markup becomes a real language with variables, functions, types, control flow, imports and ownership-aware memory.
- **Full-stack in one file.** Build the interface and its API together, then grow into separate files and packages as the project grows.
- **Ready when you are.** The standalone binary includes SQLite and a large standard library for files, JSON, HTTP, data, dates, cryptography and more.
- **Interfaces with Halo.** Halo is the HTPL UI system: components, utilities, motion and animated backgrounds.
- **Packages called gadgets.** Discover and install reusable HTPL packages from the Gadget Registry.
- **Tools included.** Use the formatter, language server, debugger, profiler, coverage tools, test runner and VS Code extension.
- **Scientific tools.** Typed data, scientific arrays, contracts and proof checks, physics quantities, quantum circuit simulation, and bioinformatics and medical research tools. The limits below apply.

## Chronicle: preview a decision before you commit to it

Chronicle is HTPL's way to try out a decision before the program
acts on it. You declare two or more possible futures. Each future
runs against a snapshot, which is a copy of the current state, and
its writes and effects are intercepted, meaning they are recorded
instead of being applied to the real state. You can then compare
the futures, for example with `chronicle_report(plan)`, which lists
each future and the consequences it declared. Committing one future
applies its changes to the real state. Rolling back restores the
snapshot, so the state goes back to what it was before the commit.

```html
<htpl><var name="price" value="499" />
<chronicle name="plan"><future name="buy"><assign name="price" value="449" /></future><future name="wait"><assign name="price" value="399" /></future></chronicle>
<print value="'before commit: ' + str(price)" />
<commit chronicle="plan" future="buy" /><print value="'after commit: ' + str(price)" />
<rollback chronicle="plan" /><print value="'after rollback: ' + str(price)" /></htpl>
```

Output:

```text
before commit: 499
after commit: 449
after rollback: 499
```

The `buy` future would set `price` to 449 and the `wait` future
would set it to 399, but `price` stays 499 until `buy` is
committed. Chronicle previews local state and declared
consequences. It cannot undo an outside effect, such as a message
already sent or a card already charged, so effects like those must
be declared and confirmed before they are committed.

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
- macOS on Apple Silicon (arm64) only. Intel Macs are not supported.

The release also includes offline documentation and the HTPL extension for VS Code.

## Good to know

- HTPL source code is not currently published. This repository is the public home for downloads, installers, release notes and project links. Because the source is not public, HTPL is not described as source-available.
- The Gadget Registry is young and its catalogue is still growing.
- There is no Android or iOS build in the current release.
- Quantum tools simulate circuits locally. They do not submit jobs to quantum hardware.
- Bio and medical tools are for research and education. They are not for diagnosis, prescribing or treatment.
- Native GUI apps use the platform webview: WebView2 on Windows, WebKitGTK on Linux and WKWebView on macOS.

## Maintainer and licence

HTPL is maintained by **Harshvardhan Chopra ([@hvcrealm](https://github.com/hvcrealm))**.

Copyright (c) 2026 Harshvardhan Chopra (@hvcrealm)

HTPL release binaries and documentation are licensed under **MITNC-1.0 (MIT + NO CLAUDE License)**. MITNC-1.0 is not an OSI approved open source licence. The HTPL source code is not currently published, so HTPL is not source-available. Copies already released under MIT remain under MIT. See [LICENSE](LICENSE) and [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).
