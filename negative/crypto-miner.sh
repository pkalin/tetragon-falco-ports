#!/bin/sh
# Connect to a public address on a port that is not a mining port.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod_py '
import socket
s = socket.socket()
s.settimeout(2)
try:
    s.connect(("203.0.113.10", 443))
except OSError as e:
    print("connect", e)
'
