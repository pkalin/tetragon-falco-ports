#!/bin/sh
# Write a file into / and one into /root.
. "$(dirname "$0")/lib.sh"
in_pod 'echo tg >/tg-marker && echo tg >/root/tg-marker; r=$?; rm -f /tg-marker /root/tg-marker; exit $r'
