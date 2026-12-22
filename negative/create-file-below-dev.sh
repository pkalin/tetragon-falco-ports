#!/bin/sh
# Write to /dev/null, create a file in /dev/shm, and read a device.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'echo tg >/dev/null && echo tg >/dev/shm/tg && head -c1 /dev/zero >/tmp/tg; r=$?; rm -f /dev/shm/tg /tmp/tg; exit $r'
