#!/bin/sh
# A shell without a terminal, and a shell with one that another program started, not the container runtime.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'echo ok; true'
nested='import subprocess; subprocess.run(["/bin/sh", "-c", "tty; true"])'
if [ "$(uname)" = Darwin ]; then
  # shellcheck disable=SC2086 # KUBECTL may carry flags.
  script -q /dev/null $KUBECTL -n "$NS" exec -it "$POD" -- python3 -c "$nested" </dev/null
else
  script -qec "$KUBECTL -n $NS exec -it $POD -- python3 -c '$nested'" /dev/null </dev/null
fi
