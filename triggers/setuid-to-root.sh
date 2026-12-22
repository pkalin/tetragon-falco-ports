#!/bin/sh
# Drop to uid 1, then ask for uid 0 again (the kernel refuses).
. "$(dirname "$0")/lib.sh"
in_pod_py '
import os
os.setuid(1)
try:
    os.setuid(0)
except PermissionError as e:
    print("setuid", e)
'
