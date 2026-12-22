#!/bin/sh
# id with a terminal.
. "$(dirname "$0")/lib.sh"
# script(1) gives kubectl a terminal, so the exec session gets a TTY as a person's would.
if [ "$(uname)" = Darwin ]; then
  # shellcheck disable=SC2086 # KUBECTL may carry flags.
  script -q /dev/null $KUBECTL -n "$NS" exec -it "$POD" -- id </dev/null
else
  script -qec "$KUBECTL -n $NS exec -it $POD -- id" /dev/null </dev/null
fi
