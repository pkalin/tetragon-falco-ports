# Falco rules as Tetragon policies

47 [Tetragon](https://tetragon.io/) TracingPolicies. 46 are ports of [Falco](https://falco.org/) rules, one is an addition. Each has a script that sets it off, a harmless lookalike that must not, and a note on how close it comes to the Falco rule.

Use it to see what a Falco rule turns into in Tetragon and what gets lost, or as a starting point for your own policies. It does not replace Falco's ruleset. The goal is a policy, or a reason why there is none, for every stable, incubating and sandbox rule: 50 of the 95 rules are ported so far.

Of the 46 ports, 18 use the same condition, 8 report more and 20 miss something. [docs/coverage.md](docs/coverage.md) has the reason for each, and the differences that hold for all of them. All 47 policies load on Tetragon 1.8.0 and report their trigger but not their lookalike, see [docs/results.md](docs/results.md).

## Use

You need Kubernetes and Tetragon 1.8. `npm-install-network-tool` also needs `--parents-map-enabled`:

```sh
helm install tetragon cilium/tetragon -n kube-system --set-string tetragon.extraArgs.parents-map-enabled=true
kubectl apply -R -f policies/          # or one category: -f policies/stable/
```

The folders follow Falco's rulesets: `stable`, `incubating` and `sandbox`, with `deprecated` for a rule Falco has retired and `extra` for a policy without a Falco rule. A policy for rules of two rulesets is in the more mature one. Every ported policy also has Falco's tag, such as `maturity_stable`, so events can be filtered by it.

All policies only report (`action: Post`). Read these before you apply them to a cluster you care about:

- 21 policies select pods with `podSelector`. Without Tetragon's [runtime hook](https://tetragon.io/docs/installation/runtime-hooks/) they do not see what a container does right after it starts, so a short-lived pod can go unnoticed. [Our test](docs/results.md#start-of-a-container-2026-12-22) has the details.
- `write-below-etc`, `write-below-binary-dir` and `authorized-keys-write` hook `security_file_permission`, which runs on every read and write on the node. In [a benchmark by DevOps Daily](https://dev.to/devopsdaily/falco-vs-tetragon-what-your-containers-do-at-runtime-measured-1l8p), a policy on such a hook took 81% off small reads and writes. Leave the three out on I/O-heavy nodes.
- `outbound-connection-not-allowlisted`, `k8s-api-from-container`, `connection-outside-subnet` and `unexpected-inbound-source` are templates. Put your own addresses, ports and namespaces in them.
- When you change a policy, delete it and create it again. `kubectl apply` over an existing one sometimes left the new version silent.

## Test

The triggers run in one unprivileged pod. Three of them fire Falco rules of priority Critical, so keep the namespace `sectest-tetragon` out of paging.

```sh
hack/kind-up.sh          # kind cluster with Falco, Tetragon, the policies and the trigger pod
tools/run-triggers       # needs PyYAML; --no-falco to check Tetragon only
```

On an existing cluster, apply `policies/` and `triggers/pod.yaml` and point `--tetragon` and `--falco` at your agents. The test scenarios are in [docs/testing.md](docs/testing.md). The results so far, with the overhead of both agents, are in [docs/results.md](docs/results.md).

## Keeping up with Falco

`upstream.lock.json` holds a hash of every stable, incubating and sandbox rule, including the macros and lists it uses. A weekly job reports rules that were added, removed or changed in the current Falco rules, and runs the triggers against the latest Falco and Tetragon releases.

## License

Apache-2.0. Rule names, descriptions, tags and value lists come from the Falco rules, see [NOTICE](NOTICE). This project is not affiliated with Falco or Cilium.
