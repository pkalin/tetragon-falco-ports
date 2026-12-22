#!/bin/sh
# Run a binary from /dev/shm, and a script from there with a shell.
. "$(dirname "$0")/lib.sh"
in_pod 'cp /bin/true /dev/shm/tg-true && /dev/shm/tg-true && echo true >/dev/shm/tg.sh && sh /dev/shm/tg.sh; rm -f /dev/shm/tg-true /dev/shm/tg.sh'
