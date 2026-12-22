#!/bin/sh
# Connect to a private address, which the allowlist has.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod_py '
import socket
s = socket.socket()
s.settimeout(2)
try:
    s.connect(("10.255.255.1", 4444))
except OSError as e:
    print("connect", e)
'
