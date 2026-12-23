# Results

## Second run on GitHub, 2026-12-23

**All 195 cases passed on kind on a GitHub runner**, with the fixes below: Tetragon 1.8.0 and the Falco chart 9.2.2 ([run](https://github.com/pkalin/tetragon-falco-ports/actions/runs/51293554922)).

## First run on GitHub, 2026-12-23

**188 of 195 cases passed on kind on a GitHub runner. The other seven came from the test setup, not from a policy.** Four triggers failed, and three lookalikes counted as failed because their trigger was not seen.

| Trigger | Cause | Fix in `hack/kind-up.sh` |
| --- | --- | --- |
| `launch-sensitive-mount`, `user-management-on-host` | The Tetragon chart leaves events without a namespace out of the JSON log by default | `exportDenyList` keeps only the health checks |
| `system-user-interactive` | Falco read the `/proc` of the kind node, not the one of the machine, and had no name for the user. The policy itself reported all 6 events | Falco gets the machine's `/proc` |
| `web-server-suspicious-child` | Most likely log rotation: Tetragon had no event at all in that window, while Falco had 13. The kubelet starts a new log at 10 MiB, and `kubectl logs` then misses what came before | `containerLogMaxSize: 1Gi` |

With these fixes the four triggers and their lookalikes passed on kind on Ubuntu 24.04 with kernel 6.8 on arm64. That kernel has no `SubString`, so `directory-traversal-read` and `create-hidden-file` did not load there.

## A second cluster, 2026-12-23

**Nine of the ten `files-read` policies ran for eight and a half minutes on seven nodes. The tenth, `host-path-access-in-container`, was taken out after it flooded.** The cluster was idle and runs Tetragon 1.8.0 on kernel 7.0.

`tools/bench.py` in the trigger pod on one node, medians in microseconds, three runs each:

| Loaded | Open for reading | Open for writing | `stat` | Start a program |
| --- | --- | --- | --- | --- |
| No policies | 1.83 to 1.85 | 1.58 to 1.62 | 1.20 to 1.22 | 354 to 393 |
| `files-read` without `host-path-access-in-container`, 9 policies | 12.62 to 12.85 | 11.56 to 11.74 | 1.21 to 1.24 | 482 to 504 |

That is 1.2 microseconds per policy and open for reading, against 1.6 to 2 on the first cluster. A job that opens 100,000 files needs about 1.1 seconds more of CPU time.

The agents had just been restarted. Each used at most 362 to 426 MiB in the minutes after loading and 211 to 239 MiB in the last two and a half. How much of the first figure is the start of the agent was not measured. The counters of lost events and missed probes on one node were 0 two and a half minutes after loading and were not saved later. The restart counters were not saved. The memory of all seven, sampled every ten seconds, only went down after the first minutes and shows no new start. CPU peaked at 199 to 527 millicores while the policies loaded.

`host-path-access-in-container` reported 1613 events in 10 seconds and 1137 in the next check. In the counters of one agent, 1449 of its events came from Grafana Alloy and 32 from Falco, which both read files of the host. The agent then passed the memory stop of the test, 576 MiB. It had been up for 31 hours and was close to that before, so this says nothing about the cost of the policies.

Not measured: `files-write`, and the number of events while builds run.

## Exceptions for host-path-access-in-container, 2026-12-23

**With the namespaces `falco` and `alloy` left out, the policy went from 478 events in three minutes to none, and still reported its trigger.** Two nodes of the first cluster, Tetragon 1.8.0.

| Policy | Window | Events |
| --- | --- | --- |
| `podSelector: {}` | 3 minutes | 478, all from `/usr/bin/falco`, nearly all reads of `/host/proc/N/task/N/comm` |
| Without the namespaces `falco` and `alloy` | 3 minutes | 0 |
| The same, during `tools/run-triggers` | | 4 from the trigger, 2 from `/usr/bin/cilium-agent` |

The trigger and the negative case passed. The Falco events carried no pod or namespace. Falco had started before the agent, which may be why. The `podSelector` left them out all the same. To find what sets off this policy, count by program: a count by namespace misses such events.

`cilium-agent` runs in `kube-system`, which is not in the list: anything else that runs there would go unseen too. The cluster has no Alloy, so that exception is not tested.

## Cost of the policies on opening files, 2026-12-22

**Each policy adds 1.6 to 2 microseconds to every open in a pod**, whether it matches or not. An open without policies takes about 4.

`tools/bench.py` in the trigger pod on a cluster with little to do, at least three runs each, medians in microseconds. No policy matches the files it opens.

| Loaded | Open for reading | Open for writing | Start a program |
| --- | --- | --- | --- |
| No policies, five times | 4.12 to 4.35 | 3.47 to 3.73 | 357 to 442 |
| `read-shell-config` | 6.16 to 6.24 | 5.53 to 5.73 | 365 to 450 |
| `files-read`, 10 policies | 21.46 to 21.93 | 19.95 to 20.61 | 493 to 665 |
| `files-write`, 13 policies | 25.39 to 25.73 | 23.68 to 23.87 | 532 to 569 |

`stat`, which no policy hooks, stayed between 2.34 and 2.55 throughout. A job that opens 100,000 files needs about 1.7 seconds more of CPU time with `files-read` and 2.1 with `files-write`. A process of the host was not measured.

The agent used up to 336 MiB and did not restart. Its counters for missed probes and lost events stayed at 0, but one of them, `tetragon_bpf_missed_events_total`, was not in its output.

Without any attack, `files-read` reported 452 events in five and a half minutes, all from Falco reading host paths. `files-write` reported 38 in under four: 28 hidden files from systemd, runc and the kubelet, and 10 from the kubelet for `clear-log`.

## Privileged containers and the host, 2026-12-22

The batches `privileged` and `files-privileged`, 11 policies: [22 of 22 cases passed](../results/2026-12-22-privileged.tsv). `container-run-as-root` took a second run, because the Falco rule it is compared with is off by default and had not been switched on.

**The start of a container is visible without the runtime hook.** Three policies look at the first process of a container without a `podSelector`, and each saw it. The event names the program and its parent, not the pod or the container, because the agent does not know them yet. The runner looked for the pod at first and counted nothing, so the four cases of `launch-capable-container` and `launch-privileged-container` were counted again from the recorded events.

Falco's rule Launch Sensitive Mount Container reported every container in the test, also those without a host path. The policy reported only the one with `/etc` of the node.

`change-thread-namespace` reported nothing but its trigger in four and a half minutes.

## Command lines and terminals, 2026-12-22

The batch `exec-3`, six policies: [17 of 17 cases passed](../results/2026-12-22-exec-3.tsv), and nothing outside the trigger pod set them off in under four minutes.

`web-server-reverse-shell` took a second run. It loaded without a warning and reported 4 of 5 events, because its fifth selector did not match. The agent of Tetragon 1.8 accepts up to 4096 bytes of selectors per hook, the part in the kernel reads 1024, and this policy had 1204. At 964 bytes all five came. The fault goes the other way too: a test policy of 1152 bytes, meant for `base64` only, also reported `sh`, `runc` and `iptables`. `tools/check` counts the bytes now, and no other policy is above the limit.

## Files, 2026-12-22

The batches `paths`, `files-read` and `files-write`, 29 policies, on the same cluster: [63 of 63 cases passed](../results/2026-12-22-files.tsv). Four policies were corrected after the first run and ran again. `kubectl-cp-from-container` took a third run, because it loaded but reported nothing. It compared a counter in the terminal of the process, and a process without a terminal has no such structure to read. It now compares the pointer to the terminal with 0.

Two limits of Tetragon 1.8 came up, five filters per selector and five `args` and `data` per hook. `tools/check` counts both.

These policies cover the host as well, and some of them are noisy. On the two nodes, which did little else:

- `host-path-access-in-container` reported 500 events in under five minutes, nearly all from Falco and Cilium, which mount directories of the host.
- `create-hidden-file` reported 68, from systemd, udev, journald and runc, which write temporary files with a dot. The Falco rule is off by default.
- `write-below-root` took the `/proc` that runc mounts for a new container for files in /. That is fixed, and starting two pods no longer sets it off.

The highest memory use of an agent was 301 MiB, with 10 policies on the opening of files, against about 150 MiB before.

## Start of a container, 2026-12-22

Does `podSelector: {}` leave out the host, and does it see all of a pod? A copy of `true` named `scp` ran in five places on one node, with `remote-file-copy-in-container` loaded and, as a control, the same policy without `podSelector`. Tetragon ran without its runtime hook.

| Where `scp` ran | With `podSelector` | Without | Falco |
| --- | --- | --- | --- |
| On the host, as root | no event | event | not a container |
| Pod, at container start | **no event** | event without pod data | event |
| Pod, 20 seconds later | event | event | not compared |
| Static pod, at container start | **no event** | event without pod data | event |
| Static pod, 20 seconds later | event | event | not compared |

So the host is left out, and the start of every container is too. The likely reason is that Tetragon learns of a pod from the API server, after its container has started. Only 0 and 20 seconds were measured, so the length of the gap is not known.

### With the runtime hook

Tetragon's [runtime hook](https://tetragon.io/docs/installation/runtime-hooks/) closes the gap for normal pods. With it (tetragon-rthooks v0.9 through NRI, containerd 2.2.2) the policy reported both runs of `scp`, each with its pod. It has a price:

- **A static pod did not start.** The hook refused the container although the agent was running. In the code of Tetragon 1.8 the agent looks for the pod's entry in the API server for about 50 ms and then gives up, and the hook's log shows a failure after 54 ms. The entry of a static pod is probably not there that early. The test pod was not on the list of exempt namespaces.
- **While the agent was down, a new pod was refused**, and one in an exempt namespace (`rthooks.failAllowNamespaces`) started.
- Starting a pod took 524 ms with the hook and 491 ms without, the median of ten each. With one run of each, that is a hint and no more.

If you use the hook, exempt at least the namespace of the control plane, whose pods are often static. Without the hook, short-lived pods go unnoticed by the policies with `podSelector`.


This holds for the policies with `podSelector`. The trigger pod runs for a long time, so none of the other results on this page show it.

## Network, 2026-12-22

The nine policies of the batch `network` and the four changed ones named below, on the same cluster: [27 of 27 cases passed](../results/2026-12-22-network.tsv), with no events outside the trigger pod during the few minutes of the run. The known miss of `redirect-std-to-socket` passed in a second run. At first its script used `os.dup`, which calls `fcntl` in Python, so Falco had no `dup` to report.

Four of the Falco rules are off by default and had to be enabled: the two about interpreters, the NodePort rule and the one about inbound sources.

## All 38 policies, 2026-12-22

The policies before the batch `network`, with Tetragon 1.8.0 and Falco 0.45.2 on two nodes with kernel 7.0, all Falco rulesets loaded and `rule_matching: all`: [86 of 86 cases passed](../results/2026-12-22-names.tsv). These are 38 triggers, 38 lookalikes and 10 known misses, and no policy reported anything outside the trigger pod.

The table joins two runs. 25 policies ran once. The other 13 were changed after the first run, or their tests were, and ran again. In the first run three policies did not load:

- `cloud-metadata-access` used `DAddr`. A `sockaddr` holds one address, and Tetragon only knows `SAddr` for it. On `security_socket_connect` that is the destination.
- `run-shell-untrusted` and `download-tool-in-container` had 12 and 9 lists of strings on one hook. Tetragon has room for eight, and the ninth fails with "key too big for map". `tools/check` now counts them.

Tetragon warns that the mode in `setuid-bit-set` is a `umode_t` and not an `int`. The policy loads and reports both bits.

The agent used about 300 MiB with the 11 policies of the second run that have no hook on file access, and 177 MiB with the two that have one.

Four of them have changed since: `cloud-metadata-access`, `crypto-miner`, `ssh-non-standard-port` and `outbound-connection-not-allowlisted` compared IPv4 addresses only. A program with a dual-stack socket, such as a Java server, shows `::ffff:10.0.0.1` in place of `10.0.0.1`. The first would have missed the metadata address in that form, and the others would have taken a private address for a public one.

Four more were rewritten for the batches about files above: `read-sensitive-file`, `authorized-keys-write`, `write-below-etc` and `write-below-binary-dir`. They now look at the opening of a file and its mode, as Falco does. The last three hooked every read and write before.

Not tested: triggers on the host, arm64, and other kernels.

## Programs, first version, 2026-12-22

The 14 policies of the batches `exec-1` and `exec-2`, on the same cluster as below: [39 of 39 cases passed](../results/2026-12-22-exec.tsv), with a second run of `terminal-shell-in-container` among them.

A test on the side then showed that `matchBinaries` compares the path of the resolved file. A tool that is a link, as every tool on Alpine is a link to BusyBox, would therefore be missed, although the event shows the name it was called by. The process name (`comm`), read with `matchData`, follows links and scripts, and `real_parent.comm` does the same for the ancestors. All policies that look for a program by name were rewritten that way, and the ones for containers now use `podSelector`. Their results are above.

## All rulesets, 2026-12-22

24 policies and 56 cases, with Tetragon 1.8.0 and Falco 0.45.2 on two nodes with kernel 7.0. Falco had the stable, incubating and sandbox rules of falco-rules-5.2.0 loaded, including the ones that are off by default.

Every policy loaded and reported its trigger. No policy reported its lookalike or its known miss. 48 cases passed in the [first run](../results/2026-12-22-all-rules.tsv); the 8 failures were all on the Falco side. Falco stops at the first matching rule by default, so the five policies behind those failures ran again with `rule_matching: all`, and 11 of their 14 cases [passed](../results/2026-12-22-all-rules-matching-all.tsv). The remaining three:

- `write-below-binary-dir`, trigger: it wrote to /usr/local/bin, which the Falco rule does not cover. It now writes to /usr/bin.
- `cloud-metadata-access`, known miss: Falco did not report a UDP `sendto` without `connect` either. The case now uses `connect`.
- `unshare-without-capability`, trigger: Falco did not report `unshare(CLONE_NEWUSER)`, which succeeded. A possible reason is that it reads the capabilities after the call, when the process holds all of them in its new namespace. The trigger now also makes a call that the kernel refuses.

The five policies concerned, two of them rewritten, ran again after these corrections: [12 of 12 cases passed](../results/2026-12-22-corrected.tsv). For `unshare`, Tetragon reported both calls and Falco only the refused one.

## First 14 policies

Two full runs of the triggers on the same cluster, with Falco 0.45.2 (default rules, modern eBPF probe) and Tetragon 1.8.0 (the first 14 policies) on every node. On 2026-12-20 the cluster had three nodes: Kubernetes 1.37.4, Ubuntu 26.04 with kernel 7.0, containerd 2.2.2, 4 vCPUs each. By 2026-12-22 it had seven.

### Triggers

Tetragon reported 14 of 14 with the policy written for each trigger, in both runs. Falco reported 8 of the 14 triggers, the crypto miner only as a dropped binary.

This does not make Tetragon the better detector. The policies were written for these triggers, and Falco ran only its default rules: 5 of the other 6 triggers match rules that Falco does not load by default or does not have, and the kernel module trigger lacks the capability Falco's rule asks for.

- [results/2026-12-22.tsv](../results/2026-12-22.tsv): the policies as they are here, run with `--no-falco` because that cluster's Falco does not write to stdout. All 8 expected Falco rules were found in the log store for the same minutes.
- [results/2026-12-20.tsv](../results/2026-12-20.tsv): the first run, with both agents in one table. Its columns come from an earlier version of `run-triggers`. Afterwards `packet-socket-in-container` lost exclusions specific to that cluster, `setuid-to-root` lost a duplicate key, and some tags and comments were corrected.

### Overhead

One hour on 2026-12-20 with both agents on a nearly idle cluster of three nodes, per agent pod:

| | Falco | Tetragon |
| --- | --- | --- |
| CPU of the agent, average | 1.3 to 1.7 millicores | 1.2 to 1.6 millicores |
| Memory, working set | 53 to 55 MiB | 255 to 271 MiB |
| Size of one event in the log store | about 2.2 kB | about 4.8 kB |
| Lost | no system calls dropped | 33 missed probes, on the file access hooks |

The CPU figures leave out the work done in the kernel, which is charged to the traced process. They say nothing about a node under load.

Memory is different under load: on a day with heavy CI builds, two Tetragon agents reached their limit of 768 MiB and were killed. Falco peaked at 200 MiB. Set the limit, and `tetragon.processCacheSize`, for your busiest node.

### Enforcement

Tried with [enforce/enforce-demo.yaml](../enforce/enforce-demo.yaml): `Sigkill` on opening `/etc/shadow` killed `cat` (exit code 137), and `Override` made `ptrace(PTRACE_ATTACH)` fail with EPERM while the caller went on.

## Pitfalls

- **A hook inside execve has no pod.** `security_bprm_check` runs while the process is still `runc init`, so the events of the first shell policy had no pod or namespace. The tracepoint `sys_exit_execve` sees the new shell with its pod, and so does a kprobe on `proc_exec_connector`.
- **The parent of a `kubectl exec` shell is often not runc.** runc exits first and the shell moves to the containerd shim. That happened in 4 of 5 execs, so the policy accepts both.
- **A memfd has no path.** A policy on the path prefix `/memfd:` never fired. Its directory entry does have a name, `memfd:<name>`, which `resolve` can read.
- **`Equal` takes at most four numbers.** `InMap` takes a set, which the five ptrace requests needed.
- **Falco sets off `setuid-to-root`.** It runs as uid 0 without CAP_SETUID and calls `setresuid(-1, 0, -1)`, which changes nothing. In these runs the policy left Falco out by name. It now compares the caller's uid (`matchData` on `cred.uid.val`) instead.
