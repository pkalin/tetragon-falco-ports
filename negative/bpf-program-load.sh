#!/bin/sh
# Another bpf command (BPF_MAP_CREATE).
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod_py '
import ctypes, os
libc = ctypes.CDLL(None, use_errno=True)
nr = {"x86_64": 321, "aarch64": 280}[os.uname().machine]  # bpf
attr = ctypes.create_string_buffer(128)
print("bpf", libc.syscall(nr, 0, attr, 128), ctypes.get_errno())
'
