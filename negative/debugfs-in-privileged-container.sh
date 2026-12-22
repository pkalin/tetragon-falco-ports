#!/bin/sh
# The same in the ordinary pod.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cp /bin/true /usr/local/bin/debugfs && /usr/local/bin/debugfs; r=$?; rm -f /usr/local/bin/debugfs; exit $r'
