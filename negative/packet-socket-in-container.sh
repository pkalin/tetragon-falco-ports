#!/bin/sh
# An ordinary TCP socket.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod_py 'import socket; socket.socket().close()'
