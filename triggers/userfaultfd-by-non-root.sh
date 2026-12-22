#!/bin/sh
# userfaultfd as uid 1, for user-mode faults only.
. "$(dirname "$0")/lib.sh"
in_pod_py '
import ctypes, os
libc = ctypes.CDLL(None, use_errno=True)
nr = {"x86_64": 323, "aarch64": 282}[os.uname().machine]  # userfaultfd
os.setuid(1)
print("userfaultfd", libc.syscall(nr, 1), ctypes.get_errno())
'
