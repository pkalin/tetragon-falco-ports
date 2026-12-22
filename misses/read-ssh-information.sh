#!/bin/sh
# cat reads a file with an unusual name below /home.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'mkdir -p /root/.ssh /home/tg/.ssh && echo tg >/root/.ssh/tg && echo tg >/home/tg/.ssh/notes && cat /home/tg/.ssh/notes >/dev/null; r=$?; rm -rf /root/.ssh /home/tg; exit $r'
