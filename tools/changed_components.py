#!/usr/bin/env python3
"""Fail-closed PR classifier for editor extension CI jobs."""
import os
import subprocess
import sys

EDITORS = ("vscode", "zed", "intellij", "neovim")
GLOBAL = ("scripts/", "tools/", "tests/", "grammar.js", "package.json", "package-lock.json", ".github/workflows/ci.yml")
DOCS = {"README.md", "CONTRIBUTING.md", "AGENTS.md", "LICENSE", ".github/pull_request_template.md"}


def classify(paths, component):
    if component not in EDITORS:
        raise ValueError("unknown component")
    for path in paths:
        if not path or path.startswith("/") or ".." in path.split("/"):
            return True
        if path in DOCS or (path.startswith("docs/") and path.endswith(".md")):
            continue
        if path.startswith(GLOBAL) or path.startswith(".github/workflows/"):
            return True
        if any(path.startswith(f"{editor}/") for editor in EDITORS):
            if path.startswith(f"{component}/"):
                return True
            continue
        # Unclassified paths may affect any editor, so fail closed.
        return True
    return not paths


def parse_name_status(data):
    raw = data.split(b"\0")
    if not raw or raw[-1] != b"":
        raise ValueError("incomplete NUL-delimited diff")
    raw.pop()
    paths, i = [], 0
    while i < len(raw):
        status = raw[i].decode("ascii", "strict")
        i += 1
        if status[:1] not in ("A", "M", "D", "T", "U", "R", "C"):
            raise ValueError("unknown git status")
        path_count = 2 if status[:1] in ("R", "C") else 1
        if i + path_count > len(raw):
            raise ValueError("truncated path record in diff")
        for _ in range(path_count):
            path = raw[i].decode("utf-8", "strict")
            i += 1
            if not path:
                raise ValueError("truncated or empty path in diff")
            paths.append(path)
    if not paths:
        raise ValueError("empty or unparseable diff")
    return paths


def changed_paths(base, head):
    subprocess.run(["git", "fetch", "--no-tags", "origin", base, head], check=True)
    raw = subprocess.run(["git", "diff", "--name-status", "-z", "--find-renames", "--find-copies", base, head, "--"], check=True, stdout=subprocess.PIPE).stdout
    return parse_name_status(raw)


if __name__ == "__main__":
    try:
        if os.environ.get("GITHUB_EVENT_NAME") != "pull_request":
            print("true")
            raise SystemExit(0)
        base, head = os.environ["BASE_SHA"], os.environ["HEAD_SHA"]
        if not base or not head:
            raise ValueError("missing base/head SHA")
        component = sys.argv[1]
        print("true" if classify(changed_paths(base, head), component) else "false")
    except Exception as exc:
        print(f"change classification failed; running CI: {exc}", file=sys.stderr)
        print("true")
