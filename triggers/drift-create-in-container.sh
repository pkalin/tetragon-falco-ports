#!/bin/sh
# Create a file that is executable from the start.
. "$(dirname "$0")/lib.sh"
in_pod_py 'import os
os.open("/tmp/tg", os.O_CREAT | os.O_WRONLY, 0o755)
os.remove("/tmp/tg")'
