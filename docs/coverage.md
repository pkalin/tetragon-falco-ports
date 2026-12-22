# Coverage

Generated from ports.yaml by `tools/check --write`. The categories are Falco's rulesets.

| Category | Falco rules | Ported |
| --- | --- | --- |
| stable | 25 | 15 |
| incubating | 31 | 13 |
| sandbox | 39 | 13 |

## Stable

| Policy | Falco rule | Coverage | Why |
| --- | --- | --- | --- |
| [`bulk-data-removal`](../policies/stable/bulk-data-removal.yaml) | Remove Bulk Data from Disk | full | The same condition. |
| [`drop-and-execute`](../policies/stable/drop-and-execute.yaml) | Drop and execute new binary in container | partial | Falco knows the binary is not part of the image (overlay upper layer). This matches the usual writable directories by path. |
| [`execution-from-dev-shm`](../policies/stable/execution-from-dev-shm.yaml) | Execution from /dev/shm | partial | Misses a script handed to an interpreter (sh /dev/shm/x.sh), which Falco finds in the arguments. |
| [`fileless-execution-memfd`](../policies/stable/fileless-execution-memfd.yaml) | Fileless execution via memfd_create | full | The same condition. A file on disk whose name starts with "memfd:" would match too. |
| [`hardlink-to-sensitive-file`](../policies/stable/hardlink-to-sensitive-file.yaml) | Create Hardlink Over Sensitive Files | full | The same condition. |
| [`kernel-module-load`](../policies/stable/kernel-module-load.yaml) | Linux Kernel Module Injection Detected | wider | Reports every attempt. Falco reports only callers that hold CAP_SYS_MODULE, which the trigger pod does not. |
| [`netcat-remote-shell`](../policies/stable/netcat-remote-shell.yaml) | Netcat Remote Code Execution in Container<br>Netcat/Socat Remote Code Execution on Host (sandbox) | partial | Sees the option only among the first four arguments, and for socat only in the second address. Also reports socat in a container. The host case is not tested. |
| [`packet-socket-in-container`](../policies/stable/packet-socket-in-container.yaml) | Packet socket created in container | full | The same condition. |
| [`ptrace-attach`](../policies/stable/ptrace-attach.yaml) | PTRACE attached to process<br>PTRACE anti-debug attempt | full | The same ptrace requests. |
| [`read-sensitive-file`](../policies/stable/read-sensitive-file.yaml) | Read sensitive file untrusted | partial | Containers only, any open and not only for reading, and a shorter list of trusted programs. |
| [`run-shell-untrusted`](../policies/stable/run-shell-untrusted.yaml) | Run shell untrusted | partial | Looks at the parent only, and has none of the exceptions for known command lines. Falco goes up every generation. |
| [`ssh-non-standard-port`](../policies/stable/ssh-non-standard-port.yaml) | Disallowed SSH Connection Non Standard Port | full | The same condition. |
| [`symlink-to-sensitive-file`](../policies/stable/symlink-to-sensitive-file.yaml) | Create Symlink Over Sensitive Files | full | The same condition. |
| [`terminal-shell-in-container`](../policies/stable/terminal-shell-in-container.yaml) | Terminal shell in container | full | The same condition. |

## Incubating

| Policy | Falco rule | Coverage | Why |
| --- | --- | --- | --- |
| [`authorized-keys-write`](../policies/incubating/authorized-keys-write.yaml) | Adding ssh keys to authorized_keys | partial | Sees write(), not an open for writing that writes nothing. Matches authorized_keys in any .ssh directory. |
| [`bpf-program-load`](../policies/incubating/bpf-program-load.yaml) | BPF Program Not Profiled | full | The same condition with two more programs left out, Cilium and Tetragon. |
| [`cloud-metadata-access`](../policies/incubating/cloud-metadata-access.yaml) | Contact cloud metadata service from container<br>Contact EC2 Instance Metadata Service From Container | partial | TCP only. Falco also sees a UDP connect. |
| [`db-program-spawned-process`](../policies/incubating/db-program-spawned-process.yaml) | DB program spawned process | full | The same condition, without the exception for WAL-E backups. |
| [`download-tool-in-container`](../policies/incubating/download-tool-in-container.yaml) | Launch Ingress Remote File Copy Tools in Container | partial | Sees the output option of curl only among the first four arguments. |
| [`network-tool-launched`](../policies/incubating/network-tool-launched.yaml) | Launch Suspicious Network Tool in Container<br>Launch Suspicious Network Tool on Host | partial | Misses a tool that is a script, such as mitmproxy. The host case is not tested. |
| [`package-manager-in-container`](../policies/incubating/package-manager-in-container.yaml) | Launch Package Management Process in Container | partial | Misses package managers that are scripts, such as pip and npm, because Tetragon sees the interpreter. Leaves out children of a package manager only one generation down. |
| [`remote-file-copy-in-container`](../policies/incubating/remote-file-copy-in-container.yaml) | Launch Remote File Copy Tools in Container | full | The same condition. |
| [`setuid-bit-set`](../policies/incubating/setuid-bit-set.yaml) | Set Setuid or Setgid bit | full | The same condition, and fchmodat2 as well. |
| [`setuid-to-root`](../policies/incubating/setuid-to-root.yaml) | Non sudo setuid | partial | Containers only, and only calls asking for uid 0. Falco reports a setuid to any other user by a non-root process. |
| [`unshare-without-capability`](../policies/incubating/unshare-without-capability.yaml) | Change namespace privileges via unshare | full | The same condition. Tetragon also reported an unshare into a new user namespace that succeeded, which Falco did not. |

## Sandbox

| Policy | Falco rule | Coverage | Why |
| --- | --- | --- | --- |
| [`crypto-miner`](../policies/sandbox/crypto-miner.yaml) | Known Cryptominer Process Executed<br>Detect outbound connections to common miner pool ports | partial | Fewer names and ports than Falco, and it does not check that the destination is a known pool. |
| [`gpu-management-tool-in-container`](../policies/sandbox/gpu-management-tool-in-container.yaml) | GPU Management Tool Run in Container | partial | Misses rocm-smi, which is a Python script. |
| [`kubernetes-client-in-container`](../policies/sandbox/kubernetes-client-in-container.yaml) | Kubernetes Client Tool Launched in Container | full | The same condition. |
| [`npm-install-network-tool`](../policies/sandbox/npm-install-network-tool.yaml) | Network Tool Executed During NPM Package Install | partial | Any Node.js program above the tool counts, not only a package manager, and only node and bun in the usual paths. |
| [`pkexec-without-arguments`](../policies/sandbox/pkexec-without-arguments.yaml) | Polkit Local Privilege Escalation Vulnerability (CVE-2021-4034) | full | The same condition. |
| [`sudo-heap-overflow`](../policies/sandbox/sudo-heap-overflow.yaml) | Sudo Potential Privilege Escalation | partial | Expects the option first and the backslash second. |
| [`userfaultfd-by-non-root`](../policies/sandbox/userfaultfd-by-non-root.yaml) | Unprivileged Delegation of Page Faults Handling to a Userspace Process | full | The same condition. |
| [`web-server-spawned-shell`](../policies/sandbox/web-server-spawned-shell.yaml) | Web Server Spawned Shell | partial | Looks at the parent only. Falco goes up three generations and leaves out health checks by their command line. |
| [`web-server-suspicious-child`](../policies/sandbox/web-server-suspicious-child.yaml) | Web Server Spawned Suspicious Child Process | partial | Looks at the parent only. Falco goes up three generations and leaves out health checks by their command line. |
| [`write-below-binary-dir`](../policies/sandbox/write-below-binary-dir.yaml) | Write below binary dir | partial | As write-below-etc. Also covers /usr/local, which Falco's list leaves out. |
| [`write-below-etc`](../policies/sandbox/write-below-etc.yaml) | Write below etc | partial | Containers only. Sees write(), not an open for writing that writes nothing. Shorter list of trusted programs. |

## Deprecated

| Policy | Falco rule | Coverage | Why |
| --- | --- | --- | --- |
| [`outbound-connection-not-allowlisted`](../policies/deprecated/outbound-connection-not-allowlisted.yaml) | Unexpected outbound connection destination | partial | TCP only, and no allowlist by domain name. A template to fill in, like the Falco rule, which Falco has since retired. |

## Extra

| Policy | Falco rule | Coverage | Why |
| --- | --- | --- | --- |
| [`serviceaccount-token-read`](../policies/extra/serviceaccount-token-read.yaml) | none | none | No Falco rule reads the token file. Added because it is what an attacker in a pod takes first. |
