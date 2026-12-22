#!/bin/sh
# Copy a binary into /dev/shm and run it.
# Expected Tetragon event: process_kprobe security_bprm_check, policy execution-from-dev-shm, linux_binprm /dev/shm/tg-true.
. "$(dirname "$0")/lib.sh"
in_pod 'cp /bin/true /dev/shm/tg-true && /dev/shm/tg-true; rm -f /dev/shm/tg-true'
