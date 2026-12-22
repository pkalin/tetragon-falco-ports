#!/bin/sh
# uid 1 asks for uid 2, which the policy does not look for.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod_py '
import os
os.setuid(1)
try:
    os.setuid(2)
except PermissionError as e:
    print("setuid", e)
'
