#!/bin/sh
# Create an executable file with openat2, whose mode is in a structure.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod_py 'import ctypes, os, struct
def openat2(path, flags, mode=0):  # system call 437, libc has no function for it
    how = struct.pack("QQQ", flags, mode, 0)
    fd = ctypes.CDLL(None, use_errno=True).syscall(437, -100, path.encode(), how, len(how))
    assert fd >= 0, os.strerror(ctypes.get_errno())
openat2("/tmp/tg", os.O_CREAT | os.O_WRONLY, 0o755)
os.remove("/tmp/tg")'
