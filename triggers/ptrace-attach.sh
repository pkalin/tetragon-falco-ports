#!/bin/sh
# PTRACE_ATTACH to a child process, then PTRACE_TRACEME.
# Expected Tetragon event: process_kprobe sys_ptrace, policy ptrace-attach, request 16 (and 0).
. "$(dirname "$0")/lib.sh"
in_pod_py '
import ctypes, os, signal, time
libc = ctypes.CDLL(None, use_errno=True)
libc.ptrace.argtypes = [ctypes.c_long, ctypes.c_long, ctypes.c_void_p, ctypes.c_void_p]
pid = os.fork()
if pid == 0:
    time.sleep(5)
    os._exit(0)
print("attach", libc.ptrace(16, pid, None, None), ctypes.get_errno())
os.kill(pid, signal.SIGKILL)
os.waitpid(pid, 0)
print("traceme", libc.ptrace(0, 0, None, None), ctypes.get_errno())
'
