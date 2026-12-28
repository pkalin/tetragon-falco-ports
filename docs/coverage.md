# Coverage

Generated from ports.yaml by `tools/check --write`. The categories are Falco's rulesets.

- `full`: the same condition as the Falco rule, apart from the differences below.
- `wider`: reports everything the Falco rule does, and more.
- `partial`: misses something the Falco rule reports. It may also report more.

## Differences that hold for every policy

- **Failed calls.** A policy that hooks the start of a call also reports attempts that fail, where several Falco rules ask for success. The other way round, a policy on a started program or on `tcp_connect` does not see an exec that fails or a connection without a route.
- **Containers.** Falco asks for a container id. The policies select pods with `podSelector`, so containers outside Kubernetes are not covered, and without Tetragon's runtime hook they miss what a container does right after it starts. Falco saw it in [our test](results.md#start-of-a-container-2026-12-22). A short-lived pod can do its work unseen. The policies about the start of a container do without `podSelector` and see its first process, but at that moment the event has no pod yet.
- **Process names.** Both compare the name the kernel keeps for a process, at most 15 characters. Falco keeps the names of ancestors from when they started. A policy reads them live, so it misses an ancestor that has exited or renamed itself.
- **Exceptions.** Falco's lists of trusted programs are included where the table does not say otherwise. Its exceptions by image, command line or package vendor are not.
- **Host and user namespaces.** User ids are those of the host, for both.

| Category | Falco rules | Ported |
| --- | --- | --- |
| stable | 25 | 25 |
| incubating | 32 | 29 |
| sandbox | 39 | 37 |

## Not ported

| Falco rule | Why |
| --- | --- |
| Java Process Class File Download | Needs the bytes that recvfrom returned. A filter on the return sees the number of bytes, not what they are. |
| Launch Disallowed Container | A policy can select containers by image, but like `podSelector` that misses the start of the container. An admission policy fits better. |
| Potential Local Privilege Escalation via Environment Variables Misuse | Needs the environment of the new program, where `GLIBC_TUNABLES` can be anywhere. A string filter ends at the first variable. |
| Program run with disallowed http proxy env | Needs the environment of the new program. A string filter ends at the first variable. |

Still open: Modify Python Startup Hook File.

## Stable

| Policy | Falco rule | Coverage | Why |
| --- | --- | --- | --- |
| [`bulk-data-removal`](../policies/stable/bulk-data-removal.yaml) | Remove Bulk Data from Disk | full | The same condition. |
| [`clear-log`](../policies/stable/clear-log.yaml) | Clear Log Activities | wider | Also reports subdirectories of /var/log, containerd excepted everywhere, and the logging images that Falco leaves out. |
| [`debugfs-in-privileged-container`](../policies/stable/debugfs-in-privileged-container.yaml) | Debugfs Launched in Privileged Container | partial | Recognises the container by the capabilities of the process, which a user other than root does not have. |
| [`directory-traversal-read`](../policies/stable/directory-traversal-read.yaml) | Directory traversal monitored file read | partial | Sees two steps up only next to each other, and only if the typed path names /etc/, .ssh or id_rsa. Not the old system call open. |
| [`drop-and-execute`](../policies/stable/drop-and-execute.yaml) | Drop and execute new binary in container | partial | Falco knows the binary was written after the container started (overlay upper layer). This matches the usual writable directories by path. |
| [`execution-from-dev-shm`](../policies/stable/execution-from-dev-shm.yaml) | Execution from /dev/shm | partial | Misses a relative path given to a shell or an interpreter that runs in /dev/shm (python3 ./x.py). Also reports the images that Falco leaves out. |
| [`fileless-execution-memfd`](../policies/stable/fileless-execution-memfd.yaml) | Fileless execution via memfd_create | full | The same condition, with crun left out as well as runc. A file on disk whose name starts with "memfd:" would match too. |
| [`find-aws-credentials`](../policies/stable/find-aws-credentials.yaml) | Find AWS Credentials | partial | Looks at fixed positions, three for grep and two for find, and at the start of the pattern in the usual spellings. |
| [`hardlink-to-sensitive-file`](../policies/stable/hardlink-to-sensitive-file.yaml) | Create Hardlink Over Sensitive Files | full | The same condition. On arm64 one entry has to go, see the policy. |
| [`k8s-api-from-container`](../policies/stable/k8s-api-from-container.yaml) | Contact K8S API Server From Container | partial | A template with one address, where Falco looks up the name of the service. Also reports the images that Falco leaves out. |
| [`kernel-module-load`](../policies/stable/kernel-module-load.yaml) | Linux Kernel Module Injection Detected | wider | Also reports a caller without CAP_SYS_MODULE, such as the trigger pod, which Falco leaves out. |
| [`netcat-remote-shell`](../policies/stable/netcat-remote-shell.yaml) | Netcat Remote Code Execution in Container<br>Netcat/Socat Remote Code Execution on Host (sandbox) | partial | Sees the option only among the first four arguments, and for socat only in the second one. Also reports socat in a container. The host case is not tested. |
| [`packet-socket-in-container`](../policies/stable/packet-socket-in-container.yaml) | Packet socket created in container | full | The same condition. |
| [`ptrace-attach`](../policies/stable/ptrace-attach.yaml) | PTRACE attached to process<br>PTRACE anti-debug attempt | full | The same condition. |
| [`read-sensitive-file`](../policies/stable/read-sensitive-file.yaml) | Read sensitive file untrusted | wider | Has the names of trusted programs, but not the exceptions by command line or parent. Also covers subdirectories of /etc/sudoers.d and /etc/pam.d. |
| [`read-sensitive-file-by-server`](../policies/stable/read-sensitive-file-by-server.yaml) | Read sensitive file trusted after startup | wider | A policy cannot tell the age of a process, so it also reports the first five seconds. Falco leaves them out. |
| [`redirect-std-to-socket`](../policies/stable/redirect-std-to-socket.yaml) | Redirect STDOUT/STDIN to Network Connection in Container | partial | Sees dup2 and dup3, but not dup after a standard descriptor was closed. Also reports UNIX sockets. |
| [`release-agent-write`](../policies/stable/release-agent-write.yaml) | Detect release_agent File Container Escapes | full | The same condition. |
| [`run-shell-untrusted`](../policies/stable/run-shell-untrusted.yaml) | Run shell untrusted | partial | Looks at three ancestors, Falco at all. Misses the Java servers, which Falco knows by command line. Has none of the exceptions by command line or for unicorn and package managers. |
| [`search-private-keys`](../policies/stable/search-private-keys.yaml) | Search Private Keys or Passwords | partial | Looks at fixed positions, three for grep and two for find, and at the start of the pattern or the end of the file name. Upper case headers only. |
| [`ssh-non-standard-port`](../policies/stable/ssh-non-standard-port.yaml) | Disallowed SSH Connection Non Standard Port | full | The same condition. |
| [`symlink-to-sensitive-file`](../policies/stable/symlink-to-sensitive-file.yaml) | Create Symlink Over Sensitive Files | full | The same condition. On arm64 one entry has to go, see the policy. |
| [`system-user-interactive`](../policies/stable/system-user-interactive.yaml) | System user interactive | partial | Knows the users by number, and not sshd. Looks at three ancestors, Falco at all. |
| [`terminal-shell-in-container`](../policies/stable/terminal-shell-in-container.yaml) | Terminal shell in container | full | The same condition. |

## Incubating

| Policy | Falco rule | Coverage | Why |
| --- | --- | --- | --- |
| [`authorized-keys-write`](../policies/incubating/authorized-keys-write.yaml) | Adding ssh keys to authorized_keys | wider | Also reports authorized_keys files outside .ssh. |
| [`backdoored-liblzma`](../policies/incubating/backdoored-liblzma.yaml) | Backdoored library loaded into SSHD (CVE-2024-3094) | partial | Looks at the end of the name, where Falco takes the version anywhere in the path. |
| [`bpf-program-load`](../policies/incubating/bpf-program-load.yaml) | BPF Program Not Profiled | full | The same condition with two more programs left out, Cilium and Tetragon. |
| [`change-thread-namespace`](../policies/incubating/change-thread-namespace.yaml) | Change thread namespace | wider | Has the names of trusted programs, but not the exceptions by image or for the Java agent of Sysdig. |
| [`cloud-metadata-access`](../policies/incubating/cloud-metadata-access.yaml) | Contact cloud metadata service from container<br>Contact EC2 Instance Metadata Service From Container | partial | Sees connect() for every protocol, but not a UDP sendto without connect, which the condition of the Falco rule allows for. In our test Falco did not report one either. |
| [`connection-outside-subnet`](../policies/incubating/connection-outside-subnet.yaml) | Network Connection outside Local Subnet | partial | A template for chosen namespaces, as in Falco, whose own list is empty. Does not see a program start to listen. |
| [`create-file-below-dev`](../policies/incubating/create-file-below-dev.yaml) | Create files below dev | wider | Also reports subdirectories of /dev, apart from shm, pts, mqueue and hugepages. |
| [`db-program-spawned-process`](../policies/incubating/db-program-spawned-process.yaml) | DB program spawned process | full | The same condition, without the exception for WAL-E backups. |
| [`delete-shell-history`](../policies/incubating/delete-shell-history.yaml) | Delete or rename shell history | partial | Looks at the end of the name. Falco also takes a name with fish_read_history in the middle. |
| [`download-tool-in-container`](../policies/incubating/download-tool-in-container.yaml) | Launch Ingress Remote File Copy Tools in Container | partial | Sees the output option of curl only among the first four arguments. Also reports options that start the same, such as -ofile and --output-dir. |
| [`kubectl-cp-from-container`](../policies/incubating/kubectl-cp-from-container.yaml) | Exfiltrating Artifacts via Kubernetes Control Plane | wider | Also reports directories, which Falco leaves out. |
| [`launch-capable-container`](../policies/incubating/launch-capable-container.yaml) | Launch Excessively Capable Container | wider | Also reports the images that Falco leaves out. The event names the program, not the pod. |
| [`launch-privileged-container`](../policies/incubating/launch-privileged-container.yaml) | Launch Privileged Container | partial | Recognises the container by its capabilities, so it misses a privileged one that does not run as root. Also reports the images that Falco leaves out. The event names the program, not the pod. |
| [`modify-shell-config`](../policies/incubating/modify-shell-config.yaml) | Modify Shell Configuration File | wider | Also covers subdirectories of /etc/zsh. |
| [`mount-in-privileged-container`](../policies/incubating/mount-in-privileged-container.yaml) | Mount Launched in Privileged Container | partial | Recognises the container by the capabilities of the process. Also reports the storage drivers of the cloud providers, which Falco leaves out. |
| [`network-tool-launched`](../policies/incubating/network-tool-launched.yaml) | Launch Suspicious Network Tool in Container<br>Launch Suspicious Network Tool on Host | full | The same condition. The host case is not tested. |
| [`package-manager-in-container`](../policies/incubating/package-manager-in-container.yaml) | Launch Package Management Process in Container | wider | Also reports the user _apt, and update-alternatives in the kube-proxy image, which Falco leaves out. |
| [`read-proc-environ`](../policies/incubating/read-proc-environ.yaml) | Read environment variable from /proc files | full | The same condition. |
| [`read-ssh-information`](../policies/incubating/read-ssh-information.yaml) | Read ssh information | partial | Below /home it knows the usual file names, where Falco takes every file in .ssh. |
| [`remote-file-copy-in-container`](../policies/incubating/remote-file-copy-in-container.yaml) | Launch Remote File Copy Tools in Container | full | The same condition. |
| [`schedule-cron-job`](../policies/incubating/schedule-cron-job.yaml) | Schedule Cron Jobs | full | The same condition. |
| [`setuid-bit-set`](../policies/incubating/setuid-bit-set.yaml) | Set Setuid or Setgid bit | full | The same condition, and fchmodat2 as well. Without the exception for docker save. |
| [`setuid-to-root`](../policies/incubating/setuid-to-root.yaml) | Non sudo setuid | partial | Containers only, and only calls that ask for uid 0. Falco reports setuid to any other user. Also hooks setreuid and setresuid, which Falco does not. |
| [`system-program-network`](../policies/incubating/system-program-network.yaml) | System procs network activity | wider | Also reports DNS lookups by login, which Falco leaves out. |
| [`unexpected-udp`](../policies/incubating/unexpected-udp.yaml) | Unexpected UDP Traffic | wider | Looks at the remote port only. Falco also leaves out a connection whose local port is in the list. |
| [`unshare-without-capability`](../policies/incubating/unshare-without-capability.yaml) | Change namespace privileges via unshare | full | The same condition. Tetragon also reported an unshare into a new user namespace that succeeded, which Falco did not. |
| [`user-management-on-host`](../policies/incubating/user-management-on-host.yaml) | User mgmt binaries | wider | Has the names of trusted parents, but not the exceptions by command line or grandparent. |

## Sandbox

| Policy | Falco rule | Coverage | Why |
| --- | --- | --- | --- |
| [`base64-decode-in-container`](../policies/sandbox/base64-decode-in-container.yaml) | Decoding Payload in Container | partial | Looks at the first three arguments, and does not see -d behind another letter, as in -id. |
| [`container-run-as-root`](../policies/sandbox/container-run-as-root.yaml) | Container Run as Root User | full | The same condition. The event names the program, not the pod. |
| [`create-hidden-file`](../policies/sandbox/create-hidden-file.yaml) | Create Hidden Files or Directories | full | The same condition. |
| [`crypto-miner`](../policies/sandbox/crypto-miner.yaml) | Known Cryptominer Process Executed<br>Detect outbound connections to common miner pool ports | partial | The same miners. The network half matches 17 of 29 ports and leaves out 80 and 443, which Falco has for the domains of known pools. TCP only, any public address where Falco asks for such a domain, and no attempt that fails for want of a route. |
| [`device-access-in-container`](../policies/sandbox/device-access-in-container.yaml) | Privileged Container Device Access | full | The same condition. Tested with a plain file, not with a disk. |
| [`drift-chmod-in-container`](../policies/sandbox/drift-chmod-in-container.yaml) | Container Drift Detected (chmod) | full | The same condition, and fchmodat2 as well. |
| [`drift-create-in-container`](../policies/sandbox/drift-create-in-container.yaml) | Container Drift Detected (open+create) | partial | Sees openat, not open, creat or openat2. |
| [`gpu-device-in-container`](../policies/sandbox/gpu-device-in-container.yaml) | Container Accessing GPU Device | full | The same condition. Tested with a plain file, not with a GPU. |
| [`gpu-management-tool-in-container`](../policies/sandbox/gpu-management-tool-in-container.yaml) | GPU Management Tool Run in Container | full | The same condition. |
| [`host-path-access-in-container`](../policies/sandbox/host-path-access-in-container.yaml) | Container Access to Host Sensitive Paths | partial | The same condition, without the namespaces falco and alloy, whose agents read the host all the time. |
| [`interactive-reconnaissance`](../policies/sandbox/interactive-reconnaissance.yaml) | Basic Interactive Reconnaissance | wider | Also reports a command that a script runs in the terminal. Falco wants the leader of a process group. |
| [`interpreter-inbound`](../policies/sandbox/interpreter-inbound.yaml) | Interpreted procs inbound network activity | partial | Sees listen and accepted connections, not UDP. |
| [`interpreter-outbound`](../policies/sandbox/interpreter-outbound.yaml) | Interpreted procs outbound network activity | partial | Sees connect() but not a UDP packet sent without it. |
| [`kubernetes-client-in-container`](../policies/sandbox/kubernetes-client-in-container.yaml) | Kubernetes Client Tool Launched in Container | wider | Also reports the three images that Falco leaves out. |
| [`launch-sensitive-mount`](../policies/sandbox/launch-sensitive-mount.yaml) | Launch Sensitive Mount Container | partial | Reports only the paths in the list. In our test Falco reported every container, also one without a host path. The event names the runtime, not the container. |
| [`mkdir-binary-dir`](../policies/sandbox/mkdir-binary-dir.yaml) | Mkdir binary dirs | full | The same condition. |
| [`modify-binary-dir`](../policies/sandbox/modify-binary-dir.yaml) | Modify binary dirs | full | The same condition. |
| [`modify-container-entrypoint`](../policies/sandbox/modify-container-entrypoint.yaml) | Modify Container Entrypoint | partial | Sees openat, not open or openat2. |
| [`nodeport-connection`](../policies/sandbox/nodeport-connection.yaml) | Unexpected K8s NodePort Connection | full | The same condition. |
| [`npm-install-network-tool`](../policies/sandbox/npm-install-network-tool.yaml) | Network Tool Executed During NPM Package Install | partial | Any Node.js program above the tool counts, not only a package manager, and only node and bun in the usual paths. |
| [`pkexec-without-arguments`](../policies/sandbox/pkexec-without-arguments.yaml) | Polkit Local Privilege Escalation Vulnerability (CVE-2021-4034) | full | The same condition, but looks at the file and not at the name, so a link named pkexec to another program is not reported. |
| [`read-shell-config`](../policies/sandbox/read-shell-config.yaml) | Read Shell Configuration File | wider | Also covers subdirectories of /etc/zsh. |
| [`stratum-command-line`](../policies/sandbox/stratum-command-line.yaml) | Detect crypto miners using the Stratum protocol | partial | The address has to start one of the first five arguments, or follow --url=. |
| [`sudo-heap-overflow`](../policies/sandbox/sudo-heap-overflow.yaml) | Sudo Potential Privilege Escalation | partial | Expects the option first and an argument that ends in a backslash second. Misses a backslash followed by a space inside the argument. |
| [`unexpected-inbound-source`](../policies/sandbox/unexpected-inbound-source.yaml) | Unexpected inbound connection source | partial | Sees accepted connections, not listen or UDP. Allows all private ranges and no source by domain name. |
| [`update-package-repository`](../policies/sandbox/update-package-repository.yaml) | Update Package Repository | wider | Leaves out children of a package manager for two generations, where Falco does for four. Also covers other files below /etc/apt, and directories inside it. |
| [`userfaultfd-by-non-root`](../policies/sandbox/userfaultfd-by-non-root.yaml) | Unprivileged Delegation of Page Faults Handling to a Userspace Process | full | The same condition. |
| [`web-server-reverse-shell`](../policies/sandbox/web-server-reverse-shell.yaml) | Reverse Shell from Web Server | partial | Knows how the usual one-liners start, where Falco finds them anywhere in the command line. Also reports bash -e, and code that starts with import socket. |
| [`web-server-spawned-shell`](../policies/sandbox/web-server-spawned-shell.yaml) | Web Server Spawned Shell | wider | Also reports health checks and sh -c /usr/bin/..., which Falco leaves out by their command line. |
| [`web-server-suspicious-child`](../policies/sandbox/web-server-suspicious-child.yaml) | Web Server Spawned Suspicious Child Process | wider | Also reports command lines with healthcheck or status, which Falco leaves out. |
| [`write-below-binary-dir`](../policies/sandbox/write-below-binary-dir.yaml) | Write below binary dir | wider | Also covers subdirectories and /usr/local, which Falco leaves out. |
| [`write-below-etc`](../policies/sandbox/write-below-etc.yaml) | Write below etc | wider | Has the names of trusted programs and the safe directories, but not the exceptions for single programs and files. |
| [`write-below-monitored-dir`](../policies/sandbox/write-below-monitored-dir.yaml) | Write below monitored dir | partial | Also reports subdirectories, which for /usr/lib and /usr/local/lib is a lot. Below /home it knows the usual names in .ssh only. |
| [`write-below-root`](../policies/sandbox/write-below-root.yaml) | Write below root | partial | Leaves out names in / that start with a number. Also reports every top-level directory that is not in its list, and has none of the exceptions for single programs. |
| [`write-below-rpm-database`](../policies/sandbox/write-below-rpm-database.yaml) | Write below rpm database | wider | Has the names of the programs, but not the exceptions for Python scripts by command line. |

## Deprecated

| Policy | Falco rule | Coverage | Why |
| --- | --- | --- | --- |
| [`outbound-connection-not-allowlisted`](../policies/deprecated/outbound-connection-not-allowlisted.yaml) | Unexpected outbound connection destination | partial | Containers and TCP only, web ports allowed everywhere, and no allowlist by domain name. IPv6 is not tested. A template to fill in, like the Falco rule, which Falco has since retired. |

## Extra

| Policy | Falco rule | Coverage | Why |
| --- | --- | --- | --- |
| [`serviceaccount-token-read`](../policies/extra/serviceaccount-token-read.yaml) | none | none | No Falco rule reads the token file. Added because it is what an attacker in a pod takes first. |
