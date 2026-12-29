# Falco rules as Tetragon policies

[![CI](https://github.com/pkalin/tetragon-falco-ports/actions/workflows/ci.yml/badge.svg)](https://github.com/pkalin/tetragon-falco-ports/actions/workflows/ci.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/pkalin/tetragon-falco-ports/badge)](https://scorecard.dev/viewer/?uri=github.com/pkalin/tetragon-falco-ports)
[![Artifact Hub](https://img.shields.io/endpoint?url=https://artifacthub.io/badge/repository/tetragon-falco-ports)](https://artifacthub.io/packages/search?repo=tetragon-falco-ports)

88 [Tetragon](https://tetragon.io/) TracingPolicies. 87 are ports of [Falco](https://falco.org/) rules, one is an addition. Each has a script that sets it off, a harmless lookalike that must not, and a note on how close it comes to the Falco rule.

Use it to see what a Falco rule turns into in Tetragon and what gets lost, or as a starting point for your own policies. It does not replace Falco's ruleset. The goal is a policy, or a reason why there is none, for every stable, incubating and sandbox rule: 91 of the 95 rules are ported, and 4 have a reason.

Of the 87 ports, 28 use the same condition, 23 report more and 36 miss something. [docs/coverage.md](docs/coverage.md) has the reason for each, and the differences that hold for all of them. All 88 policies have passed their tests on Tetragon 1.8.0, see [docs/results.md](docs/results.md).

## Use

You need Kubernetes and Tetragon 1.8. `npm-install-network-tool` also needs `--parents-map-enabled`:

```sh
helm install tetragon cilium/tetragon -n kube-system --set-string tetragon.extraArgs.parents-map-enabled=true \
  --set-string 'tetragon.exportDenyList=\{"health_check":true\}'
helm install falco-ports oci://ghcr.io/pkalin/charts/tetragon-falco-ports --version 0.1.1
```

The chart installs 18 of the 24 `stable` policies. The other categories, single policies, and the addresses, ports and namespaces of the templates are values, see [chart/README.md](chart/README.md). Without Helm, take the files of a release tag: `kubectl apply -f policies/stable/`.

The folders follow Falco's rulesets: `stable`, `incubating` and `sandbox`, with `deprecated` for a rule Falco has retired and `extra` for a policy without a Falco rule. A policy for rules of two rulesets is in the more mature one. Every ported policy also has Falco's tag, such as `maturity_stable`, so events can be filtered by it.

All policies only report (`action: Post`). Read these before you apply them to a cluster you care about:

- The chart of Tetragon 1.8.0 leaves events without a namespace, and those of `cilium` and `kube-system`, out of the JSON log. Events of the host have no namespace, so `user-management-on-host` and `launch-sensitive-mount` seem silent with the default. The `exportDenyList` above lets them through; expect more events.
- 31 policies select pods with `podSelector`. Without Tetragon's [runtime hook](https://tetragon.io/docs/installation/runtime-hooks/) they do not see what a container does right after it starts, so a short-lived pod can go unnoticed. The hook in turn can keep pods from starting. [Our test](docs/results.md#start-of-a-container-2026-12-22) has both sides.
- The 25 policies of the batches `files-read`, `files-write` and `files-privileged` in `ports.yaml` hook the opening of files on the whole node. Each of them adds 1 to 2 microseconds to every open, which takes 2 to 4 without them ([first cluster](docs/results.md#cost-of-the-policies-on-opening-files-2026-12-22), [second](docs/results.md#a-second-cluster-2026-12-23)). Load only the ones you need on a node that runs builds. `host-path-access-in-container` leaves out the namespaces `falco` and `alloy`: put those of your own agents that read the host in its `podSelector`, because one monitoring agent can set it off more than 100 times a second. `create-hidden-file` needs exceptions for the system services of your nodes.
- `directory-traversal-read` and `create-hidden-file` need kernel 6.17 for the operator `SubString`. The chart leaves them out by default.
- `outbound-connection-not-allowlisted`, `k8s-api-from-container`, `connection-outside-subnet` and `unexpected-inbound-source` are templates. Put your own addresses, ports and namespaces in them, or in the values of the chart.
- When you change a policy, delete it and create it again. `kubectl apply` over an existing one sometimes left the new version silent.

## Test

Most triggers run in one unprivileged pod, those of the batches `privileged` and `files-privileged` in a privileged one. Three of them fire Falco rules of priority Critical, so keep the namespace `sectest-tetragon` out of paging.

```sh
hack/kind-up.sh          # kind cluster with Falco, Tetragon, the policies and the trigger pods
export ON_HOST="docker exec falco-ports-control-plane sh -c"
tools/run-triggers       # about an hour; needs PyYAML; --no-falco to check Tetragon only
```

On an existing cluster, apply `policies/` and `triggers/pod.yaml` and point `--tetragon` and `--falco` at your agents. The test scenarios are in [docs/testing.md](docs/testing.md). The results so far, with the overhead of both agents, are in [docs/results.md](docs/results.md).

## Keeping up with Falco

`upstream.lock.json` holds a hash of every stable, incubating and sandbox rule, including the macros and lists it uses. A weekly job reports rules that were added, removed or changed in the current Falco rules, and runs the triggers against the latest Falco and Tetragon releases.

## License

Apache-2.0. Rule names, descriptions, tags and value lists come from the Falco rules, see [NOTICE](NOTICE). This project is not affiliated with Falco or Cilium.
