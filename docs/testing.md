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

For F, measure the same workload four times: with and without the `files` batch, each at the default `tetragon.processCacheSize` and at a smaller one. Record memory, CPU and missed probes per agent. Two different workloads cannot be compared.

## Batches

`ports.yaml` puts each policy in a batch. Load and test one batch at a time, and delete it before the next.

| Batch | Policies |
| --- | --- |
| `spike` | The first ones, without hooks on file access. |
| `wave-1` | The second set, without hooks on file access. |
| `files` | Every policy with a hook on file access. |

```sh
tools/run-triggers --batch wave-1 --all-rules --out results/run.tsv
```

`backlog.yaml` holds the Falco rules that have no policy yet, in the batches they will come in.

## Experiments

`experiments/` holds policies that answer one question each and are not ports. Load them by hand, run the trigger named in the header and look at the events:

- `experiment-shell-tty`: can a policy tell `kubectl exec -t` from `kubectl exec`?
- `experiment-memfd-name`: can a policy match a memfd by its name?

## Limits

- Every trigger runs in an unprivileged container. Rules about privileged containers and host processes wait in the backlog.
- A and B show that a policy tells two cases apart. They do not show that it catches every way to do the same thing.
