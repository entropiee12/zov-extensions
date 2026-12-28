# Contributing to zov-extensions

Read the [README](README.md) for setup and repository-specific commands. Create a topic branch from `main` and send changes through a pull request. Keep commits focused and include regression coverage for behavior changes.

## Optional Codex support

Codex roles and skills are optional and do not change editor build, test, or pull request requirements. See the [ZOV Codex development guide](https://github.com/entropiee12/zov/blob/master/docs/codex/README.md). Keep personal model settings, credentials, and integrations in your user Codex configuration.

## Verification

Use the README’s editor-specific checks. Run `npm ci` and `npx vsce package` from `vscode/`, `./gradlew buildPlugin` from `intellij/`, or load `zed/` as a development extension for Zed changes.

With this repository cloned beside `zov`, run `cd ../zov && python3 ./pr_ready.py` from this repository’s root before opening or updating a pull request. Use this repository’s pinned compiler for its own checks. If the pin predates the shared script, run the script from the current compiler checkout and record both revisions.

## Pull request standard

- Use a title that states the change and explain why it is needed. Link the relevant Linear or GitHub issue when one exists.
- Describe changes to user-facing behavior, formats, or supported versions. List any companion PRs and their merge order.
- Record the commands you ran and their outcomes. Include relevant compiler revisions, platforms, and any failures or verification gaps.
- Disclose material AI assistance and specify what you personally reviewed or verified.
- Keep unrelated edits, generated binaries, local paths, and secrets out of the diff. Resolve review feedback and check CI before merging.

GitHub pre-fills this checklist when opening a pull request on the website.
## GitHub releases

Use this order for each GitHub release description: link to the full version changelog in `entropiee12/zov-docs` first; list the included commits next, each as a shortened linked hash and commit subject only; finish with a `Thanks` list of contributor GitHub usernames only. Do not describe individual contributions or repeat the changelog. Keep the full release breakdown in the documentation changelog.
