"""Tests for run-triggers: python3 -m unittest discover -s tools"""
import importlib.machinery
import importlib.util
import pathlib
import unittest

loader = importlib.machinery.SourceFileLoader("run_triggers", str(pathlib.Path(__file__).with_name("run-triggers")))
spec = importlib.util.spec_from_loader("run_triggers", loader)
rt = importlib.util.module_from_spec(spec)
loader.exec_module(rt)

PORT = {"falco": {"A": "x", "B": "x"}, "fires": ["A"]}


class Judge(unittest.TestCase):
    def test_trigger(self):
        self.assertEqual(rt.judge("trigger", "p", PORT, {"p": 1}, {"A": 1}, False, False), [])
        self.assertEqual(rt.judge("trigger", "p", PORT, {"p": 1}, None, False, False), [])
        self.assertEqual(len(rt.judge("trigger", "p", PORT, {"q": 1}, {}, False, False)), 2)

    def test_trigger_with_several_events(self):
        port = dict(PORT, events=2)
        self.assertEqual(rt.judge("trigger", "p", port, {"p": 1}, None, False, False),
                         ["policy p reported 1 of 2 events"])
        self.assertEqual(rt.judge("trigger", "p", port, {"p": 2}, None, False, False), [])

    def test_all_rules_expects_every_ported_rule(self):
        self.assertEqual(rt.judge("trigger", "p", PORT, {"p": 1}, {"A": 1}, True, False),
                         ["Falco rule B did not fire"])
        self.assertEqual(rt.judge("trigger", "p", dict(PORT, fires_all=[]), {"p": 1}, {}, True, False), [])

    def test_negative_needs_a_reported_trigger(self):
        self.assertEqual(rt.judge("negative", "p", PORT, {}, {}, False, True), [])
        self.assertIn("unproven", rt.judge("negative", "p", PORT, {}, {}, False, False)[0])
        self.assertEqual(rt.judge("negative", "p", PORT, {"p": 1}, {}, False, True), ["policy p reported it"])

    def test_miss(self):
        self.assertEqual(rt.judge("miss", "p", PORT, {}, {"B": 1}, True, True), [])
        self.assertEqual(rt.judge("miss", "p", PORT, {}, {}, True, True), ["Falco did not report it either"])
        self.assertEqual(rt.judge("miss", "p", PORT, {}, None, False, True), [])


class Events(unittest.TestCase):
    def test_only_the_trigger_pod_counts(self):
        def event(pod):
            return {"process_kprobe": {"policy_name": "p", "process": {"pod": {"namespace": "ns", "name": pod}}}}
        self.assertEqual(rt.tetragon_policies([event("trigger"), event("other"), {"process_exec": {}}], "ns", "trigger"),
                         {"p": 1})
        falco = {"rule": "A", "output_fields": {"k8s.ns.name": "ns", "k8s.pod.name": "trigger"}}
        self.assertEqual(rt.falco_rules([falco, {"rule": "A"}], "ns", "trigger"), {"A": 1})


class Scope(unittest.TestCase):
    def test_where(self):
        event = {"process_kprobe": {"policy_name": "p", "process": {"pod": {"namespace": "ns-privileged", "name": "start"}}}}
        host = {"process_kprobe": {"policy_name": "p", "process": {}}}
        for where, count in ((None, {}), ("privileged", {"p": 1}), ("any", {"p": 2})):
            port = {"where": where} if where else {}
            self.assertEqual(rt.tetragon_policies([event, host], *rt.scope(port, "ns", "trigger")), count)


if __name__ == "__main__":
    unittest.main()
