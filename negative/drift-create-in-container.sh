#!/bin/sh
# Create one that is not.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod_py 'import os
os.open("/tmp/tg", os.O_CREAT | os.O_WRONLY, 0o644)
os.remove("/tmp/tg")'
