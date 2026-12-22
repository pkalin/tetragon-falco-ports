# Coverage

Generated from ports.yaml by `tools/check --write`.

| Policy | Falco rule | Ruleset | Coverage | Why |
| --- | --- | --- | --- | --- |
| [`terminal-shell-in-container`](../policies/terminal-shell-in-container.yaml) | Terminal shell in container | falco_rules | full | The same condition. |
| [`read-sensitive-file`](../policies/read-sensitive-file.yaml) | Read sensitive file untrusted | falco_rules | partial | Containers only, any open and not only for reading, and a shorter list of trusted programs. |
| [`drop-and-execute`](../policies/drop-and-execute.yaml) | Drop and execute new binary in container | falco_rules | partial | Falco knows the binary is not part of the image (overlay upper layer). This matches the usual writable directories by path. |
| [`execution-from-dev-shm`](../policies/execution-from-dev-shm.yaml) | Execution from /dev/shm | falco_rules | partial | Misses a script handed to an interpreter (sh /dev/shm/x.sh), which Falco finds in the arguments. |
| [`fileless-execution-memfd`](../policies/fileless-execution-memfd.yaml) | Fileless execution via memfd_create | falco_rules | full | The same condition. A file on disk whose name starts with "memfd:" would match too. |
| [`ptrace-attach`](../policies/ptrace-attach.yaml) | PTRACE attached to process<br>PTRACE anti-debug attempt | falco_rules | full | The same ptrace requests. |
| [`kernel-module-load`](../policies/kernel-module-load.yaml) | Linux Kernel Module Injection Detected | falco_rules | wider | Reports every attempt. Falco reports only callers that hold CAP_SYS_MODULE, which the trigger pod does not. |
| [`packet-socket-in-container`](../policies/packet-socket-in-container.yaml) | Packet socket created in container | falco_rules | full | The same condition. |
| [`write-below-etc`](../policies/write-below-etc.yaml) | Write below etc | falco-sandbox_rules | partial | Containers only. Sees write(), not an open for writing that writes nothing. Shorter list of trusted programs. |
| [`write-below-binary-dir`](../policies/write-below-binary-dir.yaml) | Write below binary dir | falco-sandbox_rules | partial | As write-below-etc. Also covers /usr/local, which Falco's list leaves out. |
| [`outbound-connection-not-allowlisted`](../policies/outbound-connection-not-allowlisted.yaml) | Unexpected outbound connection destination | falco-deprecated_rules | partial | TCP only, and no allowlist by domain name. A template to fill in, like the Falco rule, which Falco has since retired. |
| [`setuid-to-root`](../policies/setuid-to-root.yaml) | Non sudo setuid | falco-incubating_rules | partial | Containers only, and only calls asking for uid 0. Falco reports a setuid to any other user by a non-root process. |
| [`crypto-miner`](../policies/crypto-miner.yaml) | Known Cryptominer Process Executed<br>Detect outbound connections to common miner pool ports | falco-sandbox_rules | partial | Fewer names and ports than Falco, and it does not check that the destination is a known pool. |
| [`serviceaccount-token-read`](../policies/serviceaccount-token-read.yaml) | none | - | none | No Falco rule reads the token file. Added because it is what an attacker in a pod takes first. |
| [`cloud-metadata-access`](../policies/cloud-metadata-access.yaml) | Contact cloud metadata service from container<br>Contact EC2 Instance Metadata Service From Container | falco-incubating_rules | partial | TCP only. Falco also sees a UDP connect. |
| [`web-server-spawned-shell`](../policies/web-server-spawned-shell.yaml) | Web Server Spawned Shell | falco-sandbox_rules | partial | Looks at the parent only. Falco goes up three generations and leaves out health checks by their command line. |
| [`authorized-keys-write`](../policies/authorized-keys-write.yaml) | Adding ssh keys to authorized_keys | falco-incubating_rules | partial | Sees write(), not an open for writing that writes nothing. Matches authorized_keys in any .ssh directory. |
| [`unshare-without-capability`](../policies/unshare-without-capability.yaml) | Change namespace privileges via unshare | falco-incubating_rules | full | The same condition. Tetragon also reported an unshare into a new user namespace that succeeded, which Falco did not. |
| [`setuid-bit-set`](../policies/setuid-bit-set.yaml) | Set Setuid or Setgid bit | falco-incubating_rules | full | The same condition, and fchmodat2 as well. |
| [`symlink-to-sensitive-file`](../policies/symlink-to-sensitive-file.yaml) | Create Symlink Over Sensitive Files | falco_rules | full | The same condition. |
| [`hardlink-to-sensitive-file`](../policies/hardlink-to-sensitive-file.yaml) | Create Hardlink Over Sensitive Files | falco_rules | full | The same condition. |
| [`bpf-program-load`](../policies/bpf-program-load.yaml) | BPF Program Not Profiled | falco-incubating_rules | full | The same condition with two more programs left out, Cilium and Tetragon. |
| [`userfaultfd-by-non-root`](../policies/userfaultfd-by-non-root.yaml) | Unprivileged Delegation of Page Faults Handling to a Userspace Process | falco-sandbox_rules | full | The same condition. |
| [`ssh-non-standard-port`](../policies/ssh-non-standard-port.yaml) | Disallowed SSH Connection Non Standard Port | falco_rules | full | The same condition. |
| [`run-shell-untrusted`](../policies/run-shell-untrusted.yaml) | Run shell untrusted | falco_rules | partial | Looks at the parent only, and has none of the exceptions for known command lines. Falco goes up every generation. |
| [`db-program-spawned-process`](../policies/db-program-spawned-process.yaml) | DB program spawned process | falco-incubating_rules | full | The same condition, without the exception for WAL-E backups. |
| [`web-server-suspicious-child`](../policies/web-server-suspicious-child.yaml) | Web Server Spawned Suspicious Child Process | falco-sandbox_rules | partial | Looks at the parent only. Falco goes up three generations and leaves out health checks by their command line. |
| [`bulk-data-removal`](../policies/bulk-data-removal.yaml) | Remove Bulk Data from Disk | falco_rules | full | The same condition. |
| [`package-manager-in-container`](../policies/package-manager-in-container.yaml) | Launch Package Management Process in Container | falco-incubating_rules | partial | Misses package managers that are scripts, such as pip and npm, because Tetragon sees the interpreter. Leaves out children of a package manager only one generation down. |
| [`network-tool-launched`](../policies/network-tool-launched.yaml) | Launch Suspicious Network Tool in Container<br>Launch Suspicious Network Tool on Host | falco-incubating_rules | partial | Misses a tool that is a script, such as mitmproxy. The host case is not tested. |
| [`npm-install-network-tool`](../policies/npm-install-network-tool.yaml) | Network Tool Executed During NPM Package Install | falco-sandbox_rules | partial | Any Node.js program above the tool counts, not only a package manager, and only node and bun in the usual paths. |
| [`remote-file-copy-in-container`](../policies/remote-file-copy-in-container.yaml) | Launch Remote File Copy Tools in Container | falco-incubating_rules | full | The same condition. |
| [`download-tool-in-container`](../policies/download-tool-in-container.yaml) | Launch Ingress Remote File Copy Tools in Container | falco-incubating_rules | partial | Sees the output option of curl only among the first four arguments. |
| [`kubernetes-client-in-container`](../policies/kubernetes-client-in-container.yaml) | Kubernetes Client Tool Launched in Container | falco-sandbox_rules | full | The same condition. |
| [`gpu-management-tool-in-container`](../policies/gpu-management-tool-in-container.yaml) | GPU Management Tool Run in Container | falco-sandbox_rules | partial | Misses rocm-smi, which is a Python script. |
| [`netcat-remote-shell`](../policies/netcat-remote-shell.yaml) | Netcat Remote Code Execution in Container<br>Netcat/Socat Remote Code Execution on Host | falco_rules<br>falco-sandbox_rules | partial | Sees the option only among the first four arguments, and for socat only in the second address. Also reports socat in a container. The host case is not tested. |
| [`sudo-heap-overflow`](../policies/sudo-heap-overflow.yaml) | Sudo Potential Privilege Escalation | falco-sandbox_rules | partial | Expects the option first and the backslash second. |
| [`pkexec-without-arguments`](../policies/pkexec-without-arguments.yaml) | Polkit Local Privilege Escalation Vulnerability (CVE-2021-4034) | falco-sandbox_rules | full | The same condition. |
