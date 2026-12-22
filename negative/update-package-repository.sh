#!/bin/sh
# List the directory, and do the same in /tmp.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'ls -R /etc/apt >/dev/null && echo tg >/tmp/tg.list && mv /tmp/tg.list /tmp/tg2.list; r=$?; rm -f /tmp/tg2.list; exit $r'
