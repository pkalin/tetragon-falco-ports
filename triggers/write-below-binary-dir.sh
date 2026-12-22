#!/bin/sh
# Write a file into /usr/bin.
. "$(dirname "$0")/lib.sh"
in_pod 'echo tg >/usr/bin/tg-marker && rm -f /usr/bin/tg-marker'
