#!/bin/sh
# Read a binary, write below /tmp.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cat /usr/bin/env >/tmp/tg-copy; r=$?; rm -f /tmp/tg-copy; exit $r'
