# Falco rules as Tetragon policies

24 [Tetragon](https://tetragon.io/) TracingPolicies. 23 are ports of [Falco](https://falco.org/) rules, one is an addition. Each has a script that sets it off, a harmless lookalike that must not, and a note on how close it comes to the Falco rule.

Use it to see what a Falco rule turns into in Tetragon and what gets lost, or as a starting point for your own policies. It does not replace Falco's ruleset. The goal is a policy, or a reason why there is none, for every stable, incubating and sandbox rule: 25 of the 95 rules are ported so far, and [backlog.yaml](backlog.yaml) lists the other 70.

Of the 23 ports, 9 use the same condition, 13 are partial and 1 fires on more. [docs/coverage.md](docs/coverage.md) has the reason for each. Only the first 14 policies have run on a cluster; the other 10 and the current `setuid-to-root` have not.

## Use

You need Tetragon 1.8 with `--parents-map-enabled` (`terminal-shell-in-container` and `web-server-spawned-shell` select on the parent process):

```sh
helm install tetragon cilium/tetragon -n kube-system --set-string tetragon.extraArgs.parents-map-enabled=true
kubectl apply -f policies/
```

All policies only report (`action: Post`). Read these before you apply them to a cluster you care about:

- `write-below-etc`, `write-below-binary-dir` and `authorized-keys-write` hook `security_file_permission`, which runs on every read and write on the node. In [a benchmark by DevOps Daily](https://dev.to/devopsdaily/falco-vs-tetragon-what-your-containers-do-at-runtime-measured-1l8p), a policy on such a hook took 81% off small reads and writes. Leave the three out on I/O-heavy nodes.
- `outbound-connection-not-allowlisted` is a template. Put your own networks and ports in it.
- When you change a policy, delete it and create it again. `kubectl apply` over an existing one sometimes left the new version silent.

## Test

The triggers run in one unprivileged pod. Three of them fire Falco rules of priority Critical, so keep the namespace `sectest-tetragon` out of paging.

```sh
hack/kind-up.sh          # kind cluster with Falco, Tetragon, the policies and the trigger pod
tools/run-triggers       # needs PyYAML; --no-falco to check Tetragon only
```

On an existing cluster, apply `policies/` and `triggers/pod.yaml` and point `--tetragon` and `--falco` at your agents. The test scenarios are in [docs/testing.md](docs/testing.md). The results so far, with the overhead of both agents, are in [docs/results.md](docs/results.md).

## Keeping up with Falco

`upstream.lock.json` holds a hash of every ported rule, including the macros and lists it uses. `tools/check --upstream` also fails when Falco has a rule that is neither ported nor in the backlog. A weekly job compares the hashes with the current Falco rules and runs the triggers against the latest Falco and Tetragon releases.

## License

Apache-2.0. Rule names, descriptions, tags and value lists come from the Falco rules, see [NOTICE](NOTICE). This project is not affiliated with Falco or Cilium.
