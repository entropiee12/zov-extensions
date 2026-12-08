<p align="center">
  <a href="https://zov-lang.pages.dev/about/brand/">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="https://zov-lang.pages.dev/assets/zovi/white-transparent/zovi-white-transparent-64.png">
      <img src="https://zov-lang.pages.dev/assets/zovi/black-transparent/zovi-black-transparent-64.png" alt="Zovi, the Zov mascot" width="48" />
    </picture><br />View the Zovi brand guide
  </a>
</p>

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

## Licensing by component

The repository and editor extension software use the licenses identified by
their existing `LICENSE` files and package metadata. The Zovi icons for The Zov Programming Language shipped
with the VS Code and IntelliJ extensions are separate branding assets covered by the [ZOV Brand Usage License 1.0
(ZBUL-1.0)](https://github.com/entropiee12/zov/blob/master/LICENSES/ZOV-Brand-Usage-1.0.txt).
It is a separate custom license, not SPDX-listed or OSI-approved, and uses the custom identifier
`LicenseRef-ZOV-Brand-Usage-1.0`. The source includes notices alongside the icons with attribution and the
canonical license link; image sidecars use the custom LicenseRef identifier.
