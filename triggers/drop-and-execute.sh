#!/bin/sh
# Copy a binary into /tmp and run it, from a shell and as the command of kubectl exec.
. "$(dirname "$0")/lib.sh"
in_pod 'cp /bin/true /tmp/tg-true && /tmp/tg-true'
$KUBECTL -n "$NS" exec "$POD" -- /tmp/tg-true
in_pod 'rm -f /tmp/tg-true'
