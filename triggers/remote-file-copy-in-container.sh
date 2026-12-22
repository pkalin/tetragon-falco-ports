#!/bin/sh
# A copy of true named scp.
. "$(dirname "$0")/lib.sh"
in_pod 'cp /bin/true /usr/local/bin/scp && /usr/local/bin/scp; r=$?; rm -f /usr/local/bin/scp; exit $r'
