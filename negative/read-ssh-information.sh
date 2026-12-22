#!/bin/sh
# A program named ssh reads the key, and cat reads a file in a directory with another name.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'mkdir -p /root/.ssh /home/tg/.ssh && echo tg >/root/.ssh/tg && echo tg >/home/tg/.ssh/id_rsa && ln -s /bin/cat /usr/local/bin/ssh && /usr/local/bin/ssh /home/tg/.ssh/id_rsa >/dev/null && echo tg >/tmp/id_rsa && cat /tmp/id_rsa >/dev/null; r=$?; rm -rf /usr/local/bin/ssh /tmp/id_rsa /root/.ssh /home/tg; exit $r'
