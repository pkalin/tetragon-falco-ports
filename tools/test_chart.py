"""Tests of the Helm chart in chart/. Need helm and PyYAML."""
import pathlib
import subprocess
import unittest

import yaml

ROOT = pathlib.Path(__file__).resolve().parent.parent
PORTS = yaml.safe_load((ROOT / "ports.yaml").read_text())
POLICIES = {p.stem: yaml.safe_load(p.read_text()) for p in (ROOT / "policies").rglob("*.yaml")}
FOLDER = {p.stem: p.parent.name for p in (ROOT / "policies").rglob("*.yaml")}
# The values with which the chart gives the files in policies/ unchanged.
AS_IN_REPO = ROOT / "chart/ci/all-values.yaml"


def helm(values):
    return subprocess.run(["helm", "template", "x", str(ROOT / "chart"), "-f", "-"], input=yaml.safe_dump(values),
                          capture_output=True, text=True, timeout=60)


def render(values):
    r = helm(values)
    if r.returncode:
        raise AssertionError(r.stderr)
    return {d["metadata"]["name"]: d for d in yaml.safe_load_all(r.stdout) if d}


class Chart(unittest.TestCase):
    def test_defaults(self):
        want = {n for n, folder in FOLDER.items() if folder == "stable" and not PORTS[n]["batch"].startswith("files-")}
        self.assertEqual(set(render({})), want - {"directory-traversal-read", "k8s-api-from-container"})

    def test_everything_is_as_in_the_repo(self):
        self.assertEqual(render(yaml.safe_load(AS_IN_REPO.read_text())), POLICIES)

    def test_single_names_win(self):
        got = render({"policies": {"terminal-shell-in-container": False, "read-sensitive-file": True, "crypto-miner": True}})
        self.assertNotIn("terminal-shell-in-container", got)
        self.assertLessEqual({"read-sensitive-file", "crypto-miner"}, set(got))

    def test_nothing(self):
        self.assertEqual(render({"categories": {"stable": False}}), {})

    def test_settings(self):
        got = render({
            "categories": {"stable": False},
            "policies": dict.fromkeys(["k8s-api-from-container", "connection-outside-subnet", "unexpected-inbound-source",
                                       "outbound-connection-not-allowlisted"], True),
            "settings": {
                "k8s-api-from-container": {"addresses": ["192.0.2.1/32", "2001:db8::1/128"]},
                "connection-outside-subnet": {"namespaces": ["a", "b"], "allowedRanges": ["192.0.2.0/24"]},
                "unexpected-inbound-source": {"allowedRanges": ["198.51.100.0/24"]},
                "outbound-connection-not-allowlisted": {"allowedRanges": ["203.0.113.0/24"], "allowedPorts": [8443]},
            }})

        def values(name, hook, arg):
            return got[name]["spec"]["kprobes"][hook]["selectors"][0]["matchArgs"][arg]["values"]
        self.assertEqual(values("k8s-api-from-container", 0, 1), ["192.0.2.1/32", "::ffff:192.0.2.1/128", "2001:db8::1/128"])
        for hook in (0, 1):
            self.assertEqual(values("connection-outside-subnet", hook, 1), ["192.0.2.0/24", "::ffff:192.0.2.0/120"])
        self.assertEqual(got["connection-outside-subnet"]["spec"]["podSelector"]["matchExpressions"][0]["values"], ["a", "b"])
        self.assertEqual(values("unexpected-inbound-source", 0, 1), ["198.51.100.0/24", "::ffff:198.51.100.0/120"])
        self.assertEqual(values("outbound-connection-not-allowlisted", 0, 0), ["203.0.113.0/24", "::ffff:203.0.113.0/120"])
        self.assertEqual(values("outbound-connection-not-allowlisted", 0, 1), ["8443"])

    def test_refuses(self):
        for name, values, message in (
            ("unknown policy", {"policies": {"no-such-policy": True}}, "no such policy"),
            ("no address", {"policies": {"k8s-api-from-container": True}}, "needs settings.k8s-api-from-container.addresses"),
            ("no namespace", {"policies": {"connection-outside-subnet": True}}, "needs settings.connection-outside-subnet.namespaces"),
            ("unknown key", {"category": {"stable": True}}, "category"),
            ("no mask", {"settings": {"k8s-api-from-container": {"addresses": ["10.96.0.1"]}}}, "addresses"),
            ("bad address", {"settings": {"k8s-api-from-container": {"addresses": ["10.96.0.300/32"]}}}, "addresses"),
            ("port 0", {"settings": {"outbound-connection-not-allowlisted": {"allowedPorts": [0]}}}, "allowedPorts"),
            ("empty list", {"settings": {"unexpected-inbound-source": {"allowedRanges": []}}}, "allowedRanges"),
        ):
            with self.subTest(name):
                r = helm(values)
                self.assertNotEqual(r.returncode, 0)
                self.assertIn(message, r.stderr)


if __name__ == "__main__":
    unittest.main()
