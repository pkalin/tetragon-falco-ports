#!/bin/sh
# Create a directory in /usr/local/bin, and a file in /usr/bin.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'mkdir /usr/local/bin/tg && : >/usr/bin/tg; r=$?; rmdir /usr/local/bin/tg; rm -f /usr/bin/tg; exit $r'
