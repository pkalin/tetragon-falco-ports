#!/bin/sh
# The same with another name.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'echo tg >/dev/tg && cat /dev/tg >/dev/null; r=$?; rm -f /dev/tg; exit $r'
