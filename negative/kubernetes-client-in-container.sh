#!/bin/sh
# A file named kubectl that is not run.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cp /bin/true /tmp/kubectl; r=$?; rm -f /tmp/kubectl; exit $r'
