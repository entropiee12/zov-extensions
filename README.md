# Zov editor extensions

Editor support for [Zov](https://github.com/entropiee12/zov), maintained together.

Install the compiler and [zov-lsp](https://github.com/entropiee12/zov-lsp) first. The LSP installer puts `zov-lsp` in `~/.local/bin`; ensure both `zov` and `zov-lsp` are on `PATH`.

## Install and build

Use [tagged releases](https://github.com/entropiee12/zov-extensions/releases) for VS Code and IntelliJ. VS Code and Zed are installed manually.

| Editor | Install | Build or test locally |
| --- | --- | --- |
| VS Code | `code --install-extension zov-vscode.vsix` | `cd vscode && npm ci && npx vsce package` |
| IntelliJ IDEA / CLion | **Settings → Plugins → Install Plugin from Disk**, then select `zov-intellij.zip`. | `cd intellij && ./gradlew buildPlugin` |
| Zed | Run **zed: install dev extension** for the cloned `zed/` directory. The release archive contains the pinned Tree-sitter grammar source. | Load `zed/` as a development extension. |

VS Code supports `zov.lsp.path`. Zed and IntelliJ look for `zov-lsp` on `PATH`.

## AI usage

The maintainer directs and reviews the project. AI assists with implementation, tests, and documentation.

See [CONTRIBUTING.md](CONTRIBUTING.md) for contribution and pull request standards.
