#!/bin/sh
# Write a binary to /tmp without running it, and run one from the image.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cp /bin/true /tmp/tg-true && /bin/true; r=$?; rm -f /tmp/tg-true; exit $r'
