# Results of 2026-12-20

Both agents on the same three nodes at the same time: Kubernetes 1.37.4, Ubuntu 26.04 with kernel 7.0, containerd 2.2.2, 4 vCPUs per node. Falco 0.45.2 with its default rules (modern eBPF probe) and Tetragon 1.8.0 with the 14 policies.

## Triggers

[results/2026-12-20.tsv](../results/2026-12-20.tsv) has every trigger with what each agent reported. Tetragon reported 14 of 14 with the policy written for it. Falco reported 8, the crypto miner only as a dropped binary.

This does not make Tetragon the better detector. The policies were written for these triggers, and Falco ran only its default rules: 5 of the other 6 triggers match rules that Falco does not load by default or does not have, and the kernel module trigger lacks the capability Falco's rule asks for.

The policies changed a little after this run. `packet-socket-in-container` lost exclusions that were specific to the test cluster, `setuid-to-root` lost a duplicate key, and comments, messages and tags were corrected. The file was written by an earlier version of `run-triggers`, so its columns differ from today's.

## Overhead

One hour with both agents on a nearly idle cluster, per agent pod:

| | Falco | Tetragon |
| --- | --- | --- |
| CPU of the agent, average | 1.3 to 1.7 millicores | 1.2 to 1.6 millicores |
| Memory, working set | 53 to 55 MiB | 255 to 271 MiB |
| Size of one event in the log store | about 2.2 kB | about 4.8 kB |
| Lost | no system calls dropped | 33 missed probes, on the file access hooks |

The CPU figures leave out the work done in the kernel, which is charged to the traced process. They say nothing about a node under load.

## Enforcement

Tried with [enforce/enforce-demo.yaml](../enforce/enforce-demo.yaml): `Sigkill` on opening `/etc/shadow` killed `cat` (exit code 137), and `Override` made `ptrace(PTRACE_ATTACH)` fail with EPERM while the caller went on.

## Pitfalls

- **A hook inside execve has no pod.** `security_bprm_check` runs while the process is still `runc init`, so the events of the first shell policy had no pod or namespace. The tracepoint `sys_exit_execve` sees the new shell with its pod.
- **The parent of a `kubectl exec` shell is often not runc.** runc exits first and the shell moves to the containerd shim. That happened in 4 of 5 execs, so the policy accepts both.
- **A memfd has no path.** A policy on the path prefix `/memfd:` never fired. The port matches the way such a file is run: `execveat` with `AT_EMPTY_PATH`, or `/proc/self/fd/N`.
- **`Equal` takes at most four numbers.** `InMap` takes a set, which the five ptrace requests needed.
- **Falco sets off `setuid-to-root`.** It runs as uid 0 without CAP_SETUID and calls `setresuid(-1, 0, -1)`, which changes nothing. No selector reads the caller's uid, so Falco is excluded by name.
