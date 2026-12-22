#!/bin/sh
# Create an empty file: an open for writing without a write.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod ': >/etc/tg-empty; r=$?; rm -f /etc/tg-empty; exit $r'
