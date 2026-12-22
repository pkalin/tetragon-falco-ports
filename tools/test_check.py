"""Tests for check: python3 -m unittest discover -s tools"""
import importlib.machinery
import importlib.util
import pathlib
import unittest

loader = importlib.machinery.SourceFileLoader("check", str(pathlib.Path(__file__).with_name("check")))
spec = importlib.util.spec_from_loader("check", loader)
check = importlib.util.module_from_spec(spec)
loader.exec_module(check)

NAMES = {"index": 0, "operator": "Equal", "values": ["sh"]}
START = {"index": 0, "operator": "Prefix", "values": ["-i"]}
POST = [{"action": "Post"}]


class Encoded(unittest.TestCase):
    def size(self, *selectors, type="string"):
        return check.encoded({"data": [{"index": 0, "type": type}], "selectors": list(selectors)})

    def test_parts(self):
        self.assertEqual(self.size({}), 8 + 88)
        self.assertEqual(self.size({"matchActions": POST}), 8 + 88 + 24)
        self.assertEqual(self.size({"matchData": [NAMES], "matchCmdArgs": [START]}), 8 + 88 + 60 + 20)
        self.assertEqual(self.size({"matchData": [{"index": 0, "operator": "Equal", "values": ["0", "1"]}]}, type="uint64"), 8 + 88 + 32)

    def test_the_policy_that_lost_its_fifth_selector(self):
        """web-server-reverse-shell at 94bb7aa: four of its five selectors worked."""
        shell = {"matchData": [NAMES, dict(START)], "matchCmdArgs": [NAMES], "matchActions": POST}
        code = {"matchData": [NAMES, dict(START)], "matchCmdArgs": [START], "matchActions": POST}
        self.assertEqual(self.size(shell, shell, shell, code, code), 1204)


if __name__ == "__main__":
    unittest.main()
