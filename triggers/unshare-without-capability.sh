#!/bin/sh
# unshare(CLONE_NEWNS), which the kernel refuses, then unshare(CLONE_NEWUSER), which it allows.
. "$(dirname "$0")/lib.sh"
in_pod_py '
import ctypes, os
libc = ctypes.CDLL(None, use_errno=True)
for flag in (0x20000, 0x10000000):
    print("unshare", libc.unshare(flag), ctypes.get_errno())
'
