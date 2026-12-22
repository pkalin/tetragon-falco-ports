#!/bin/sh
# A copy of true named debugfs, in the privileged pod.
. "$(dirname "$0")/lib.sh"
in_privileged_pod 'cp /bin/true /usr/local/bin/debugfs && /usr/local/bin/debugfs; r=$?; rm -f /usr/local/bin/debugfs; exit $r'
