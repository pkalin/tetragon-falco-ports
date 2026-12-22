#!/bin/sh
# Copy a binary into /tmp and run it.
. "$(dirname "$0")/lib.sh"
in_pod 'cp /bin/true /tmp/tg-true && /tmp/tg-true && rm -f /tmp/tg-true'
