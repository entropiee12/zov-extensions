# zov.nvim

`zov.nvim` is the Neovim integration for the Zov programming language, version
**1.0.0**. It provides:

- `zov` filetype detection, comments, snippets configuration, and buffer behavior
- Tree-sitter highlight, indent, fold, and injection queries
- a legacy Vim regex syntax file as a fallback when no Tree-sitter parser is installed
- an LSP client for `zov-lsp` with commands for start, stop, restart, info, and health

## Requirements

- Neovim 0.10 or newer
- the Zov compiler on `PATH` (`zov`)
- the Zov language server on `PATH` (`zov-lsp`); the server uses `zov` for diagnostics
- Tree-sitter, if you want the Tree-sitter parser rather than the fallback syntax

## Install

Install the `zov` compiler and `zov-lsp` first. Then install the released
`zov-neovim-1.0.0.tar.gz` archive from the
[zov-extensions releases](https://github.com/entropiee12/zov-extensions/releases).

For a lazy.nvim setup:

```lua
{
  "entropiee12/zov.nvim",
  version = "1.0.0",
  ft = "zov",
  opts = {
    cmd = { "zov-lsp" },
  },
}
```

Or extract the release archive to a runtime directory named `zov.nvim`:

```sh
install -d ~/.local/share/nvim/site/pack/plugins/start
tar -xzf zov-neovim-1.0.0.tar.gz
cp -R zov.nvim ~/.local/share/nvim/site/pack/plugins/start/zov.nvim
```

## Tree-sitter parser

The release archive ships grammar source and queries, but Neovim requires a
compiled parser shared library. Build one from this repository:

```sh
git clone https://github.com/entropiee12/zov-extensions.git
cd zov-extensions
make -C neovim parser/zov.so
```

Then either:

- install the parser into a Neovim parser directory, for example
  `~/.local/share/nvim/parser/zov.so`, or
- run `:TSInstall zov` from a Tree-sitter parser setup that points at this
  grammar.

Run `:checkhealth zov` to confirm the executable, compiler, queries, and
Tree-sitter parser state.

## Commands

| Command | Action |
| --- | --- |
| `ZovLspStart` | Start the language server for the current buffer |
| `ZovLspStop` | Stop Zov language servers for the current buffer |
| `ZovLspRestart` | Restart the language server for the current buffer |
| `ZovLspInfo` | Show the current language server state |
| `ZovHealth` | Run `:checkhealth zov` |

## License

BSD-2-Clause, included in the repository root `LICENSE`.