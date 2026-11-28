# Zov editor extensions

Editor support for [Zov](https://github.com/entropiee12/zov), maintained together.

Install the compiler and [zov-lsp](https://github.com/entropiee12/zov-lsp) first. The LSP installer puts `zov-lsp` in `~/.local/bin`; ensure both `zov` and `zov-lsp` are on `PATH`.

## Install an editor integration

Download the matching package from [Releases](https://github.com/entropiee12/zov-extensions/releases):

- **VS Code:** `code --install-extension zov-vscode.vsix`
- **IntelliJ IDEA / CLion:** **Settings → Plugins → gear menu → Install Plugin from Disk**, then select `zov-intellij.zip`.
- **Zed:** clone this repository and run **zed: install dev extension** with its `zed` directory. The release archive contains the pinned Tree-sitter grammar source.

Packages are built from version tags. VS Code is not yet listed in the Marketplace, and Zed is not yet in its public extension registry; these instructions install the released packages directly.

The VS Code extension supports `zov.lsp.path`. Zed and IntelliJ resolve `zov-lsp` from `PATH`.

## Build locally

- VS Code: `cd vscode && npm ci && npx vsce package`
- IntelliJ / CLion: `cd intellij && ./gradlew buildPlugin`
- Zed: load the `zed` folder as a development extension in Zed.

## AI usage

The human maintainer designs the language, compiler direction, and related tooling, and reviews changes with a chatbot or coding agent. Agents implement substantial code, tests, and documentation under human direction and review. Review does not establish correctness or production readiness.
