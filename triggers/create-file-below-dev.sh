#!/bin/sh
# Create a file in /dev.
. "$(dirname "$0")/lib.sh"
in_pod 'echo tg >/dev/tg; r=$?; rm -f /dev/tg; exit $r'
