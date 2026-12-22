#!/bin/sh
# Empty a file in /var/log, and one named like a log elsewhere.
. "$(dirname "$0")/lib.sh"
in_pod ': >/var/log/tg.log && : >/tmp/auth.log; rm -f /var/log/tg.log /tmp/auth.log'
