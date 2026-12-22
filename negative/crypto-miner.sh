#!/bin/sh
# Connect to a public address on another port, and to a private address on a mining port.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod_py '
import socket
for target in (("203.0.113.10", 443), ("10.255.255.1", 3333)):
    s = socket.socket()
    s.settimeout(2)
    try:
        s.connect(target)
    except OSError as e:
        print("connect", e)
'
