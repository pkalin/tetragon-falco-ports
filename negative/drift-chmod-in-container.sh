#!/bin/sh
# Change other bits of the mode.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod ': >/tmp/tg && chmod 600 /tmp/tg; r=$?; rm -f /tmp/tg; exit $r'
