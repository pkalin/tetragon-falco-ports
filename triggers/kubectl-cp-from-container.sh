#!/bin/sh
# Run tar in the pod the way kubectl cp does.
. "$(dirname "$0")/lib.sh"
$KUBECTL -n "$NS" exec "$POD" -- tar cf - /root/.bashrc >/dev/null 2>&1
