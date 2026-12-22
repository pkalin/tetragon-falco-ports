#!/bin/sh
# Call finit_module from an unprivileged container (the kernel refuses it: no CAP_SYS_MODULE).
# Expected Tetragon event: process_kprobe __x64_sys_finit_module, policy kernel-module-load.
. "$(dirname "$0")/lib.sh"
in_pod_py '
import ctypes, os
libc = ctypes.CDLL(None, use_errno=True)
fd = os.open("/bin/true", os.O_RDONLY)
nr = {"x86_64": 313, "aarch64": 273}[os.uname().machine]  # finit_module
r = libc.syscall(nr, fd, b"", 0)
print("finit_module", r, os.strerror(ctypes.get_errno()))
'
