#!/bin/sh
# Create an empty file: an open for writing without a write.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod ': >/usr/bin/tg-empty; r=$?; rm -f /usr/bin/tg-empty; exit $r'
