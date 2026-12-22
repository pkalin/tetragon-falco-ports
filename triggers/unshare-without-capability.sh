#!/bin/sh
# unshare(CLONE_NEWUSER) in a child process.
. "$(dirname "$0")/lib.sh"
in_pod_py '
import ctypes, os
libc = ctypes.CDLL(None, use_errno=True)
print("unshare", libc.unshare(0x10000000), ctypes.get_errno())
'
