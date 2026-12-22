#!/bin/sh
# Write a repository list, and move one into place.
. "$(dirname "$0")/lib.sh"
in_pod 'mkdir -p /etc/apt/sources.list.d && echo "# tg" >/etc/apt/sources.list.d/tg.list && echo "# tg" >/tmp/tg2.list && mv /tmp/tg2.list /etc/apt/sources.list.d/tg2.list; r=$?; rm -f /etc/apt/sources.list.d/tg.list /etc/apt/sources.list.d/tg2.list; exit $r'
