#!/bin/sh
# Connect to another link-local address.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod_py '
import socket
s = socket.socket()
s.settimeout(2)
try:
    s.connect(("169.254.169.253", 80))
except OSError as e:
    print("connect", e)
'
