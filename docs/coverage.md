# Coverage

Generated from ports.yaml by `tools/check --write`.

| Policy | Falco rule | Ruleset | Coverage | Why |
| --- | --- | --- | --- | --- |
| [`terminal-shell-in-container`](../policies/terminal-shell-in-container.yaml) | Terminal shell in container | falco_rules | partial | No selector reads the TTY, so it also reports kubectl exec without -t and shell entrypoints. |
| [`read-sensitive-file`](../policies/read-sensitive-file.yaml) | Read sensitive file untrusted | falco_rules | partial | Containers only, any open and not only for reading, and a shorter list of trusted programs. |
| [`drop-and-execute`](../policies/drop-and-execute.yaml) | Drop and execute new binary in container | falco_rules | partial | Falco knows the binary is not part of the image (overlay upper layer). Tetragon sees only the path, so this matches the usual writable directories. |
| [`execution-from-dev-shm`](../policies/execution-from-dev-shm.yaml) | Execution from /dev/shm | falco_rules | partial | Misses a script handed to an interpreter (sh /dev/shm/x.sh), which Falco finds in the arguments. |
| [`fileless-execution-memfd`](../policies/fileless-execution-memfd.yaml) | Fileless execution via memfd_create | falco_rules | partial | Tetragon gives a memfd an empty path, so this matches any program run through a file descriptor. |
| [`ptrace-attach`](../policies/ptrace-attach.yaml) | PTRACE attached to process<br>PTRACE anti-debug attempt | falco_rules | full | The same ptrace requests. |
| [`kernel-module-load`](../policies/kernel-module-load.yaml) | Linux Kernel Module Injection Detected | falco_rules | wider | Reports every attempt. Falco reports only callers that hold CAP_SYS_MODULE, which the trigger pod does not. |
| [`packet-socket-in-container`](../policies/packet-socket-in-container.yaml) | Packet socket created in container | falco_rules | full | The same condition. |
| [`write-below-etc`](../policies/write-below-etc.yaml) | Write below etc | falco-sandbox_rules | partial | Containers only. Sees write(), not an open for writing that writes nothing. Shorter list of trusted programs. |
| [`write-below-binary-dir`](../policies/write-below-binary-dir.yaml) | Write below binary dir | falco-sandbox_rules | partial | As write-below-etc. Also covers /usr/local, which Falco's list leaves out. |
| [`outbound-connection-not-allowlisted`](../policies/outbound-connection-not-allowlisted.yaml) | Unexpected outbound connection destination | falco-deprecated_rules | partial | TCP only, and no allowlist by domain name. A template to fill in, like the Falco rule, which Falco has since retired. |
| [`setuid-to-root`](../policies/setuid-to-root.yaml) | Non sudo setuid | falco-incubating_rules | partial | Containers only, and only calls asking for uid 0 without CAP_SETUID. Falco reports a setuid to any user by a non-root process. |
| [`crypto-miner`](../policies/crypto-miner.yaml) | Known Cryptominer Process Executed<br>Detect outbound connections to common miner pool ports | falco-sandbox_rules | partial | Fewer names and ports than Falco, and it does not check that the destination is a known pool. |
| [`serviceaccount-token-read`](../policies/serviceaccount-token-read.yaml) | none | - | none | No Falco rule reads the token file. Added because it is what an attacker in a pod takes first. |
