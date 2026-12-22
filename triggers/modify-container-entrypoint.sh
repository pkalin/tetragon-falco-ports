#!/bin/sh
# Open a file of its own a second time, for writing, through /proc/self/fd. Nothing is replaced.
. "$(dirname "$0")/lib.sh"
in_pod_py 'import os
f = open("/tmp/tg", "w")
os.open(f"/proc/self/fd/{f.fileno()}", os.O_WRONLY)
os.remove("/tmp/tg")'
