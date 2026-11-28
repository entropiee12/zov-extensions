# Zov editor extensions

Editor support for [Zov](https://github.com/entropiee12/zov), maintained together:

| Editor | Directory | Integration |
| --- | --- | --- |
| VS Code | [vscode](vscode) | TextMate highlighting, snippets, optional language server |
| Zed | [zed](zed) | Tree-sitter grammar and language server |
| IntelliJ / CLion | [intellij](intellij) | Lexer, highlighter, file type, language server |

Install the [standalone language server](https://github.com/entropiee12/zov-lsp) and put `zov-lsp` on `PATH` for diagnostics, completion, and hover. Install the [Zov compiler](https://github.com/entropiee12/zov) separately. The VS Code extension also supports `zov.lsp.path`.

To package VS Code: `cd vscode && npm ci && npm run package`. For IntelliJ: `cd intellij && ./gradlew buildPlugin` (JDK 21). For Zed, use its development extension loader on the `zed` directory. The root `grammar.js` and `package.json` provide the grammar Git source Zed fetches; update `zed/extension.toml` revision when changing them.

These extensions moved from the compiler repository. They have not been published to editor marketplaces.

## AI usage

The human maintainer designs the language, compiler direction, and related tooling, and reviews changes with a chatbot or coding agent. Agents implement substantial code, tests, and documentation under human direction and review. Review does not establish correctness or production readiness.
