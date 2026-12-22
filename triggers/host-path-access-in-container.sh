#!/bin/sh
# Write and read a file below /host. The directory is made for the test, nothing of the node is mounted.
. "$(dirname "$0")/lib.sh"
in_pod 'mkdir /host && echo tg >/host/tg && cat /host/tg >/dev/null; r=$?; rm -rf /host; exit $r'
