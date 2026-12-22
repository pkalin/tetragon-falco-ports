#!/bin/sh
# An interactive shell in the container through kubectl exec -it.
# Expected Tetragon event: process_tracepoint sys_exit_execve, policy terminal-shell-in-container, binary /usr/bin/sh.
. "$(dirname "$0")/lib.sh"
# script(1) gives kubectl a terminal, so the exec session gets a TTY as a person's would.
if [ "$(uname)" = Darwin ]; then
  # shellcheck disable=SC2086 # KUBECTL may carry flags.
  script -q /dev/null $KUBECTL -n "$NS" exec -it "$POD" -- sh -c 'echo shell-ok' </dev/null
else
  script -qec "$KUBECTL -n $NS exec -it $POD -- sh -c 'echo shell-ok'" /dev/null </dev/null
fi
