# Zov editor extensions

Editor support for [Zov](https://github.com/entropiee12/zov), maintained together.

Install the compiler and [zov-lsp](https://github.com/entropiee12/zov-lsp) first. The LSP installer puts `zov-lsp` in `~/.local/bin`; ensure both `zov` and `zov-lsp` are on `PATH`.

## Install and build

Use [tagged releases](https://github.com/entropiee12/zov-extensions/releases) for VS Code, IntelliJ, and Neovim. Zed is installed manually from the release archive.

| Editor | Release tag | Install | Build or test locally |
| --- | --- | --- | --- |
| VS Code | `vscode-v1.0.0` | `code --install-extension zov-vscode-1.0.0.vsix` | `cd vscode && npm ci && npx vsce package` |
| IntelliJ IDEA / CLion | `intellij-v1.0.0` | **Settings → Plugins → Install Plugin from Disk**, then select `zov-intellij-1.0.0.zip`. | `cd intellij && ./gradlew buildPlugin` |
| Zed | `zed-v1.0.0` | Extract `zov-zed-1.0.0.tar.gz` and run **zed: install dev extension** for its `zed/` directory. | Load `zed/` as a development extension. |
| Neovim | `neovim-v1.0.0` | Extract `zov-neovim-1.0.0.tar.gz` to a runtime directory named `zov.nvim`; build the Tree-sitter parser with `make -C neovim parser/zov.so`. | `make -C neovim parser/zov.so`, then open a `.zov` buffer. |

A combined `nightly` release contains every extension above and is published only when
this repository, the Zov compiler, or the language server has moved since the previous
nightly run.

VS Code supports `zov.lsp.path`. Zed, IntelliJ, and Neovim look for `zov-lsp` on `PATH`.

## AI usage

The maintainer directs and reviews the project. AI assists with implementation, tests, and documentation.

See [CONTRIBUTING.md](CONTRIBUTING.md) for contribution and pull request standards.
