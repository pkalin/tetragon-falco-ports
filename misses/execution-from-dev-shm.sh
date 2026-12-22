#!/bin/sh
# Hand a script in /dev/shm to a shell.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'echo true >/dev/shm/tg.sh && sh /dev/shm/tg.sh; r=$?; rm -f /dev/shm/tg.sh; exit $r'
