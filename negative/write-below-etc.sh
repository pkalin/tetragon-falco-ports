#!/bin/sh
# Read below /etc, write below /tmp.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cat /etc/hostname >/tmp/tg-copy; r=$?; rm -f /tmp/tg-copy; exit $r'
