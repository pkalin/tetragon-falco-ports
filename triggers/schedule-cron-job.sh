#!/bin/sh
# Write a cron file, and run a program named crontab.
. "$(dirname "$0")/lib.sh"
in_pod 'mkdir -p /etc/cron.d && echo "# tg" >/etc/cron.d/tg && ln -s /bin/true /usr/local/bin/crontab && /usr/local/bin/crontab; r=$?; rm -f /etc/cron.d/tg /usr/local/bin/crontab; exit $r'
