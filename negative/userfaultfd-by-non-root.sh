#!/bin/sh
# userfaultfd as root.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod_py '
import ctypes, os
libc = ctypes.CDLL(None, use_errno=True)
nr = {"x86_64": 323, "aarch64": 282}[os.uname().machine]  # userfaultfd
print("userfaultfd", libc.syscall(nr, 1), ctypes.get_errno())
'
