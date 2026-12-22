#!/bin/sh
# Make a file executable.
. "$(dirname "$0")/lib.sh"
in_pod ': >/tmp/tg && chmod 755 /tmp/tg; r=$?; rm -f /tmp/tg; exit $r'
