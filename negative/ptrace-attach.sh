#!/bin/sh
# A ptrace request that neither attaches nor writes (PTRACE_PEEKDATA).
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod_py '
import ctypes, os
libc = ctypes.CDLL(None, use_errno=True)
print("peek", libc.ptrace(2, os.getpid(), None, None), ctypes.get_errno())
'
