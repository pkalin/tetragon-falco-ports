#!/bin/sh
# A local copy with cp.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cp /bin/true /tmp/tg-copy; r=$?; rm -f /tmp/tg-copy; exit $r'
