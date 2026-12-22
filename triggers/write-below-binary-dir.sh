#!/bin/sh
# Write a file into /usr/bin, and create an empty one.
. "$(dirname "$0")/lib.sh"
in_pod 'echo tg >/usr/bin/tg-marker && : >/usr/bin/tg-empty; rm -f /usr/bin/tg-marker /usr/bin/tg-empty'
