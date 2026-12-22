#!/bin/sh
# Write a file into /usr/local/lib, and a key below /home.
. "$(dirname "$0")/lib.sh"
in_pod 'mkdir -p /home/tg/.ssh && echo tg >/usr/local/lib/tg && echo tg >/home/tg/.ssh/config; r=$?; rm -rf /usr/local/lib/tg /home/tg; exit $r'
