#!/bin/sh
# Write a binary to /dev/shm without running it.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cp /bin/true /dev/shm/tg-true; r=$?; rm -f /dev/shm/tg-true; exit $r'
