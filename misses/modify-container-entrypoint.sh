#!/bin/sh
# The same with openat2, whose flags are in a structure.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod_py 'import ctypes, os, struct
def openat2(path, flags, mode=0):  # system call 437, libc has no function for it
    how = struct.pack("QQQ", flags, mode, 0)
    fd = ctypes.CDLL(None, use_errno=True).syscall(437, -100, path.encode(), how, len(how))
    assert fd >= 0, os.strerror(ctypes.get_errno())
f = open("/tmp/tg", "w")
openat2(f"/proc/self/fd/{f.fileno()}", os.O_WRONLY)
os.remove("/tmp/tg")'
