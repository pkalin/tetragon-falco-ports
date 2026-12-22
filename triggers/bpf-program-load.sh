#!/bin/sh
# bpf(BPF_PROG_LOAD) with an empty program. The kernel refuses it.
. "$(dirname "$0")/lib.sh"
in_pod_py '
import ctypes, os
libc = ctypes.CDLL(None, use_errno=True)
nr = {"x86_64": 321, "aarch64": 280}[os.uname().machine]  # bpf
attr = ctypes.create_string_buffer(128)
print("bpf", libc.syscall(nr, 5, attr, 128), ctypes.get_errno())
'
