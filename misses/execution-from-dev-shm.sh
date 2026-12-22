#!/bin/sh
# A shell in /dev/shm is given the script by a relative path.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cd /dev/shm && echo true >tg.sh && sh ./tg.sh; r=$?; rm -f /dev/shm/tg.sh; exit $r'
