# Falco rules as Tetragon policies

14 [Tetragon](https://tetragon.io/) TracingPolicies. 13 are ports of [Falco](https://falco.org/) rules, one is an addition. Each has a script that sets it off and a note on how close it comes to the Falco rule.

Use it to see what a Falco rule turns into in Tetragon and what gets lost, or as a starting point for your own policies. It is not a replacement for Falco's ruleset: of the 13 ports, 2 match the same condition, 10 are partial and 1 fires on more. [docs/coverage.md](docs/coverage.md) has the reason for each.

## Use

You need Tetragon 1.8 with `--parents-map-enabled` (`terminal-shell-in-container` selects on the parent process):

```sh
helm install tetragon cilium/tetragon -n kube-system --set-string tetragon.extraArgs.parents-map-enabled=true
kubectl apply -f policies/
```

All policies only report (`action: Post`). Read these before you apply them to a cluster you care about:

- `write-below-etc` and `write-below-binary-dir` hook `security_file_permission`, which runs on every read and write on the node. In [a benchmark by DevOps Daily](https://dev.to/devopsdaily/falco-vs-tetragon-what-your-containers-do-at-runtime-measured-1l8p), a policy on such a hook took 81% off small reads and writes. Leave the two out on I/O-heavy nodes.
- `outbound-connection-not-allowlisted` is a template. Put your own networks and ports in it.
- When you change a policy, delete it and create it again. `kubectl apply` over an existing one sometimes left the new version silent.

## Test

The triggers run in one unprivileged pod. Three of them fire Falco rules of priority Critical, so keep the namespace `sectest-tetragon` out of paging.

```sh
hack/kind-up.sh          # kind cluster with Falco, Tetragon, the policies and the trigger pod
tools/run-triggers       # needs PyYAML; --no-falco to check Tetragon only
```

On an existing cluster, apply `policies/` and `triggers/pod.yaml` and point `--tetragon` and `--falco` at your agents. The results of the first run, with the overhead of both agents, are in [docs/results.md](docs/results.md).

## Keeping up with Falco

`upstream.lock.json` holds a hash of every ported rule, including the macros and lists it uses. A weekly job compares it with the current Falco rules and runs the triggers against the latest Falco and Tetragon releases.

## Not ported

| Falco rule | Why |
| --- | --- |
| Redirect STDOUT/STDIN to Network Connection in Container | Needs the type of the duplicated descriptor. A `dup2` selector sees only its number. |
| Search Private Keys or Passwords, Find AWS Credentials, Netcat Remote Code Execution in Container | Look for text anywhere in the command line. Selectors compare one argument at a fixed position. |
| Contact K8S API Server From Container | Possible with `tcp_connect`, but the address differs per cluster. |
| Detect release_agent File Container Escapes | Possible, but the trigger needs a privileged container. |

## License

Apache-2.0. Rule names, descriptions, tags and value lists come from the Falco rules, see [NOTICE](NOTICE). This project is not affiliated with Falco or Cilium.
