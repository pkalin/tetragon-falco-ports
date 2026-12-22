#!/bin/sh
# cat reads a file in /root/.ssh and a key below /home. The files are made for the test.
. "$(dirname "$0")/lib.sh"
# rm -r would open .ssh itself, which counts as reading it.
in_pod 'mkdir -p /root/.ssh /home/tg/.ssh && echo tg >/root/.ssh/tg && echo tg >/home/tg/.ssh/id_rsa && cat /root/.ssh/tg /home/tg/.ssh/id_rsa >/dev/null; r=$?; rm /root/.ssh/tg /home/tg/.ssh/id_rsa; rmdir /root/.ssh /home/tg/.ssh /home/tg; exit $r'
