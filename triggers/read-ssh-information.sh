#!/bin/sh
# cat reads a file in /root/.ssh and a key below /home. The files are made for the test.
. "$(dirname "$0")/lib.sh"
in_pod 'mkdir -p /root/.ssh /home/tg/.ssh && echo tg >/root/.ssh/tg && echo tg >/home/tg/.ssh/id_rsa && cat /root/.ssh/tg /home/tg/.ssh/id_rsa >/dev/null; r=$?; rm -rf /root/.ssh /home/tg; exit $r'
