#!/usr/bin/env python3
"""Compile selected production methods with macOS Foundation and small UI stand-ins."""
import subprocess
import tempfile
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
APP = HERE.parents[1] / "Cyanide"


def between(source, start, end):
    i = source.index(start)
    return source[i:source.index(end, i)]


def method(source, start):
    return between(source, start, "\n}\n") + "\n}\n"


class AppTests(unittest.TestCase):
    def run_fixture(self, name, **parts):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            for key, body in parts.items():
                (root / (key + ".inc")).write_text(body)
            exe = root / name
            subprocess.run(["xcrun", "--sdk", "macosx", "clang", "-O2", "-fobjc-arc",
                            "-framework", "Foundation", "-I", root, HERE / (name + ".m"),
                            "-o", exe], check=True)
            subprocess.run([exe, APP], cwd=root, check=True, timeout=30)

    def test_plist(self):
        s = (APP / "PlistEditorViewController.m").read_text()
        lang = (APP / "Localization/CyanideLanguage.m").read_text()
        self.assertIn("result = pl_integer(trimmed)", s)
        self.assertIn("!pl_integer([self.value stringValue])", s)
        self.assertIn("first.unfilteredRows = nil", s)
        self.assertIn("CyanideDisplayVerbatim(^{ cell.textLabel.text = [self labelForRow:row]", s)
        self.run_fixture("Plist",
            helpers=between(s, "typedef NS_ENUM(NSInteger, PLType)", "// Regular files up to") + "@end",
            language=between(lang, "static _Thread_local BOOL", "BOOL CyanideStringMatchesEnglish"),
            rows=between(s, "- (BOOL)isDict", "- (BOOL)writable") +
                 between(s, "- (NSArray *)buildRowIdentifiers", "// Every model mutation"),
            edit=between(s, "- (void)addItemOfType:", "- (UIMenu *)typeMenuForRow:"),
            busy=method(s, "- (void)setBusy:"),
            back=between(s, "self.navigationItem.hidesBackButton =", "    if (self.isRoot) {"))

    def test_files(self):
        s = (APP / "FileBrowserViewController.m").read_text()
        h = (APP / "FileBrowserViewController.h").read_text()
        self.assertIn("[me refreshSearch]", method(s, "- (void)reload\n"))
        self.assertIn("[self refreshSearch]", method(s, "- (void)updateSearchResultsForSearchController:"))
        self.assertIn("CyanideDisplayVerbatim(^{\n        cell.textLabel.text = e.isSymlink", s)
        self.assertIn("(atomic, assign) NSUInteger searchRequest", s)
        self.run_fixture("Files",
            entries=between(h, "typedef struct {", "FBFileIdentity filebrowser_identity_fd") +
                    between(s, "@interface FBEntry :", "// Builds an entry") +
                    method(s, "static FBEntry *fb_entry_at(") +
                    method(s, "static BOOL fb_entry_still_matches(") +
                    method(s, "static NSString *fb_unique_path(") +
                    # Lower the traversal budget so two entries exercise the cutoff.
                    between(s, "static FBEntry *g_fb_clip_entry", "#pragma mark - Favorites")
                    .replace("kFBSearchMaxVisited = 50000", "kFBSearchMaxVisited = 1"),
            clipboard=between(s, "- (void)setClipboard:", "// chmod for items"),
            search=between(s, "- (NSString *)emptySearchMessage", "- (void)searchBar:") +
                   method(s, "- (void)startSubfolderSearch"))

    def test_ui(self):
        q = (APP / "installer/PackageQueue.m").read_text()
        v = (APP / "installer/QueueReviewViewController.m").read_text()
        log = (APP / "LogTextView.m").read_text()
        self.assertNotIn("displayLinkWithTarget:", method(log, "- (void)setup {"))
        self.assertIn("[self rebuildSections]", method(v, "- (void)refreshUI"))
        self.assertEqual(v.count("[PackageCatalog allPackages]"), 1)
        self.run_fixture("UI",
            window=method(log, "- (void)didMoveToWindow"),
            timer=between(q, "NSUInteger generation = ++self.handoffGeneration;", "        NSSet<NSString *> *onlyKeys"),
            complete=method(q, "- (void)actionsDidComplete:"),
            sections=between(v, "- (void)rebuildSections", "- (NSInteger)tableView:"))


if __name__ == "__main__":
    unittest.main()
