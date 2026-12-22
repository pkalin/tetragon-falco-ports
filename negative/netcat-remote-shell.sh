#!/bin/sh
# nc that only tests a port.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cp /bin/true /usr/local/bin/nc && /usr/local/bin/nc -z 203.0.113.10 4444; r=$?; rm -f /usr/local/bin/nc; exit $r'
