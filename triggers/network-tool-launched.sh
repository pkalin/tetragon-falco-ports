#!/bin/sh
# A link named nmap to another program, as BusyBox does it.
. "$(dirname "$0")/lib.sh"
in_pod 'ln -s /bin/true /usr/local/bin/nmap && /usr/local/bin/nmap; r=$?; rm -f /usr/local/bin/nmap; exit $r'
