#!/bin/sh
# A copy of true named pkexec, without arguments.
. "$(dirname "$0")/lib.sh"
in_pod 'cp /bin/true /usr/local/bin/pkexec && /usr/local/bin/pkexec; r=$?; rm -f /usr/local/bin/pkexec; exit $r'
