#!/bin/sh
# Read a file there, and write to /tmp.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cat /usr/lib/os-release >/tmp/tg; r=$?; rm -f /tmp/tg; exit $r'
