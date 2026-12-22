# Testing

Every policy has a trigger, a lookalike and, when the port is partial, a known miss. `tools/run-triggers` runs them one by one in the pod `sectest-tetragon/trigger`, reads both agents' logs for each one's own time window and prints what each agent reported.

| Scenario | Folder | Passes when |
| --- | --- | --- |
| A. Trigger | `triggers/` | The policy reports it, and so do the Falco rules expected in `ports.yaml`. |
| B. Lookalike | `negative/` | The policy does not report it, and did report its trigger in the same run. |
| C. Known miss | `misses/` | The policy does not report it. With `--all-rules`, a Falco rule it ports does. A policy that reports it does better than `ports.yaml` says, so the case fails until that is corrected. |
| D. Comparison | the same runs | A to C with `--all-rules`: Falco has the stable, incubating and sandbox rules loaded, and the ones that are off by default switched on. |
| E. Noise | none | No pass mark. One hour without triggers: events per policy and workload. |
| F. Cost | none | Peak working set of every agent below 75% of its memory limit, and no restart. |

A to D belong on a cluster you can throw away. E and F need a cluster that does real work, because an idle one shows neither.

For F, measure the same workload four times: with and without the batches `files-read` and `files-write`, each at the default `tetragon.processCacheSize` and at a smaller one. Record memory, CPU and missed probes per agent. Two different workloads cannot be compared.

`--all-rules` needs `rule_matching: all` in Falco's configuration. By default Falco stops at the first rule that matches an event, so one rule hides another.

## Batches

`ports.yaml` puts each policy in a batch. Load and test one batch at a time, and delete it before the next.

| Batch | Policies |
| --- | --- |
| `spike` | The first ones, without hooks on file access. |
| `wave-1` | The second set, without hooks on file access. |
| `exec-1`, `exec-2`, `exec-3` | Programs recognised by name, parent or arguments. |
| `network` | Connections, by program, address or port. |
| `paths` | Changes to names and modes, and paths as they were typed. |
| `files-read`, `files-write` | Every policy with a hook on the opening of files. |

```sh
tools/run-triggers --batch wave-1 --all-rules --out results/run.tsv
```

## Limits of Tetragon 1.8

`tools/check` counts these. The first four are refused when a policy is loaded. The last is not: the agent takes selectors of up to 4096 bytes, but the part in the kernel reads 1024. A selector beyond that is read from the wrong place, and may then match nothing or everything.

- Five selectors per hook, and five filters on arguments and data per selector.
- Five `args` and `data` per hook.
- Eight lists of strings per hook for each of `Equal`, `Prefix` and `Postfix`.
- Four numbers per filter.
- 1024 bytes of selectors per hook. An `Equal` on strings takes 60, a `Prefix` or `Postfix` 20, an empty selector 88 and its action 24.

## What the tests do not show

- Every trigger runs in an unprivileged container. Rules about privileged containers and host processes are not covered yet.
- A and B show that a policy tells two cases apart. They do not show that it catches every way to do the same thing.
