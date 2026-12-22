#!/bin/sh
# Use a memfd as a buffer and run a normal binary.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod_py '
import os, subprocess
fd = os.memfd_create("tg", 0)
os.write(fd, b"tg")
subprocess.run(["/bin/true"])
'
