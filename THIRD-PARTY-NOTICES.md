# Third-party notices

HTPL itself is licensed under MITNC-1.0 (see `LICENSE`). This file
summarises the third-party components HTPL uses or references and
the licences they carry. It is a summary only, not a replacement:
every upstream licence text and copyright notice remains in force
unchanged, and where this summary and an upstream notice differ,
the upstream notice governs. The move of HTPL to MITNC-1.0 does
not relicense any third-party component, and no third-party
component is covered by MITNC-1.0.

This file is not legal advice.

## Design references (no code shipped)

- shadcn/ui: MIT. The Halo UI system covers the shadcn component
  set in HTPL-native form; no shadcn code is shipped as such. The
  MIT terms of shadcn/ui apply to shadcn/ui itself.
- Tailwind CSS: MIT. HTPL generates a Tailwind-style utility set
  natively (the generated set follows the Tailwind v4.3.5 class
  list and palette values); no Tailwind code is shipped. The MIT
  terms of Tailwind CSS apply to Tailwind CSS itself.
- React Bits: MIT plus the Commons Clause, which forbids
  redistributing its components as a component library or similar
  product. Halo Motion effects are original HTPL effects with
  their own code and look, not ports of React Bits code, markup
  or look, and no React Bits code is shipped. If you use React
  Bits itself, its MIT plus Commons Clause terms apply to that
  use.

Third-party names are used to describe compatibility and coverage.
No endorsement by shadcn, Tailwind or React Bits is claimed.

## npm dependencies (root package.json)

Runtime dependencies:

- vscode-languageserver: MIT
- vscode-languageserver-textdocument: MIT

Development dependencies:

- @shaderfrog/glsl-parser: ISC
- @types/node: MIT
- esbuild: MIT
- typescript: Apache-2.0

## npm dependencies (vscode-htpl/package.json)

Development dependencies (bundled into the extension at build
time where applicable):

- @types/node: MIT
- @types/vscode: MIT
- esbuild: MIT
- typescript: Apache-2.0
- vscode-languageclient: MIT

## npm dependencies (registry-server, registry-sync)

Development dependencies of the private registry tooling:

- @cloudflare/workers-types: MIT OR Apache-2.0
- typescript: Apache-2.0
- wrangler: MIT OR Apache-2.0

## Rust crates (rust/Cargo.toml)

- serde_json: MIT OR Apache-2.0
- indexmap: Apache-2.0 OR MIT
- ureq: MIT OR Apache-2.0
- regex: MIT OR Apache-2.0
- sha2: MIT OR Apache-2.0
- ring: Apache-2.0 AND ISC (see the ring crate's own licence
  file for its full terms)
- base64: MIT OR Apache-2.0
- libc: MIT OR Apache-2.0
- rusqlite: MIT.
- libsqlite3-sys: MIT. It builds the bundled SQLite amalgamation
  into the native HTPL binary.
- SQLite: public domain. The SQLite engine is compiled into the
  main Rust CLI binary; no separate SQLite installation is needed.
- wasm-bindgen (wasm32 target only): MIT OR Apache-2.0

Transitive crates pulled in by the above keep their own licences;
the authoritative per-crate licence is the one declared in each
crate's own package metadata and licence files.

## Rust crates (native shell crates)

`native/htpl-shell`, `native/htpl-shell-windows` and
`native/htpl-shell-macos` additionally use:

- wry: Apache-2.0 OR MIT
- tao: Apache-2.0
- gtk (Linux shell only): MIT
- serde_json: MIT OR Apache-2.0

## Gadgets

The fourteen official gadgets in `registry/` are Dr. Harsh
Vardhan Chopra's own work and carry
`"license": "LicenseRef-MITNC-1.0"` in their `htpl.json`
manifests. Third-party gadgets published through the registry
keep whatever licence their authors state; no licence is assumed
for a gadget whose manifest is silent.
