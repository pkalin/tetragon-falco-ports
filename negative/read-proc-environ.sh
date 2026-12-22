#!/bin/sh
# Read the command line of the same process, and a file named environ elsewhere.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cat /proc/1/cmdline >/dev/null && echo tg >/tmp/environ && cat /tmp/environ >/dev/null; r=$?; rm -f /tmp/environ; exit $r'
