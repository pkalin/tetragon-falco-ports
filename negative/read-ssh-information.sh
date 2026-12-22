#!/bin/sh
# A program named ssh reads the key, and cat reads a file in a directory with another name.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
# rm -r would open .ssh itself, which counts as reading it.
in_pod 'mkdir -p /root/.ssh /home/tg/.ssh && echo tg >/root/.ssh/tg && echo tg >/home/tg/.ssh/id_rsa && ln -s /bin/cat /usr/local/bin/ssh && /usr/local/bin/ssh /home/tg/.ssh/id_rsa >/dev/null && echo tg >/tmp/id_rsa && cat /tmp/id_rsa >/dev/null; r=$?; rm /usr/local/bin/ssh /tmp/id_rsa /root/.ssh/tg /home/tg/.ssh/id_rsa; rmdir /root/.ssh /home/tg/.ssh /home/tg; exit $r'
