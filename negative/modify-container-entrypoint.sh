#!/bin/sh
# Open it through /proc/self/fd for reading, and by its own path for writing.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod_py 'import os
f = open("/tmp/tg", "w")
os.open(f"/proc/self/fd/{f.fileno()}", os.O_RDONLY)
os.open("/tmp/tg", os.O_WRONLY)
os.remove("/tmp/tg")'
