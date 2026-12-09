import importlib.util
import os
import pathlib
import subprocess
import sys
import unittest

spec = importlib.util.spec_from_file_location("changed", pathlib.Path(__file__).parents[1] / "tools/changed_components.py")
changed = importlib.util.module_from_spec(spec)
spec.loader.exec_module(changed)


class ClassificationTests(unittest.TestCase):
    def test_non_pr_event_always_runs_ci(self):
        env = dict(os.environ, GITHUB_EVENT_NAME="push")
        env.pop("BASE_SHA", None)
        env.pop("HEAD_SHA", None)
        result = subprocess.run(
            [sys.executable, str(pathlib.Path(__file__).parents[1] / "tools/changed_components.py")],
            env=env, capture_output=True, text=True, check=True,
        )
        self.assertEqual(result.stdout.strip(), "true")

    def test_name_status_handles_deletions_renames_and_copies(self):
        raw = b"A\0added\0D\0deleted\0R100\0old\0renamed\0C100\0source\0copied\0"
        self.assertEqual(
            changed.parse_name_status(raw),
            ["added", "deleted", "old", "renamed", "source", "copied"],
        )

    def test_unparseable_diff_is_rejected(self):
        for raw in (
            b"",
            b"X\0unknown\0",
            b"R100\0only-old\0",
            b"M\0README.md",  # Missing the final NUL delimiter.
            b"M\0README.md\0R100\0only-old\0",  # Partial trailing rename.
            b"M\0README.md\0C100\0source\0",  # Partial trailing copy.
        ):
            with self.subTest(raw=raw), self.assertRaises(ValueError):
                changed.parse_name_status(raw)

    def test_editor_scoped_changes(self):
        self.assertTrue(changed.classify(["vscode/src/extension.js"], "vscode"))
        self.assertFalse(changed.classify(["vscode/src/extension.js"], "zed"))

    def test_global_docs_and_unknown_paths(self):
        self.assertTrue(changed.classify(["grammar.js"], "neovim"))
        self.assertFalse(changed.classify(["README.md"], "vscode"))
        self.assertFalse(changed.classify(["docs/guide.md"], "vscode"))
        self.assertTrue(changed.classify(["docs/examples/example.zov"], "vscode"))
        self.assertTrue(changed.classify(["README.md.extra"], "vscode"))
        self.assertTrue(changed.classify(["unknown.txt"], "vscode"))
        self.assertTrue(changed.classify([], "vscode"))


if __name__ == "__main__":
    unittest.main()
