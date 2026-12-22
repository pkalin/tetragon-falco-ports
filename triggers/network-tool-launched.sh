#!/bin/sh
# A copy of true named nmap.
. "$(dirname "$0")/lib.sh"
in_pod 'cp /bin/true /usr/local/bin/nmap && /usr/local/bin/nmap; r=$?; rm -f /usr/local/bin/nmap; exit $r'
