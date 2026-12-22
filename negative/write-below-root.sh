#!/bin/sh
# Write to a directory of /root that Falco leaves out, and to /tmp.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'mkdir -p /root/.cache && echo tg >/root/.cache/tg && echo tg >/tmp/tg; r=$?; rm -f /root/.cache/tg /tmp/tg; exit $r'
