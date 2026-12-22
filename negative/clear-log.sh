#!/bin/sh
# Append to a file in /var/log, and empty a file that is not a log.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'echo tg >>/var/log/tg.log && : >/tmp/tg; r=$?; rm -f /var/log/tg.log /tmp/tg; exit $r'
