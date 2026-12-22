#!/bin/sh
# Copy a binary into /tmp and run it.
# Expected Tetragon event: process_kprobe security_bprm_check, policy drop-and-execute, linux_binprm /tmp/tg-true.
. "$(dirname "$0")/lib.sh"
in_pod 'cp /bin/true /tmp/tg-true && /tmp/tg-true && rm -f /tmp/tg-true'
