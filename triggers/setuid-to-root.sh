#!/bin/sh
# Drop to uid 1000, then ask for uid 0 again (the kernel refuses).
# Expected Tetragon event: process_kprobe __x64_sys_setuid, policy setuid-to-root, uid 0, caller without CAP_SETUID.
. "$(dirname "$0")/lib.sh"
in_pod_py '
import os
os.setuid(1000)
try:
    os.setuid(0)
except PermissionError as e:
    print("setuid", e)
'
