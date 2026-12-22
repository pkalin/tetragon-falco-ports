#!/bin/sh
# Read a cron file, and write to another directory.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'mkdir -p /etc/cron.d && ls /etc/cron.d >/dev/null && echo tg >/tmp/cron; r=$?; rm -f /tmp/cron; exit $r'
