#!/bin/sh
# The same tar reads a file in /etc, and a shell runs tar on the file of the trigger.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
$KUBECTL -n "$NS" exec "$POD" -- tar cf - /etc/hostname >/dev/null 2>&1
in_pod 'tar cf /tmp/tg.tar /root/.bashrc 2>/dev/null; r=$?; rm -f /tmp/tg.tar; exit $r'
