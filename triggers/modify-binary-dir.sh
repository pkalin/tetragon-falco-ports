#!/bin/sh
# Move a file into /usr/bin, rename it there and delete it.
. "$(dirname "$0")/lib.sh"
in_pod 'echo tg >/tmp/tg && mv /tmp/tg /usr/bin/tg && mv /usr/bin/tg /usr/bin/tg2 && rm /usr/bin/tg2'
