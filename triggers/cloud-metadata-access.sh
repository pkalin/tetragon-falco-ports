#!/bin/sh
# Connect to the metadata address. Nothing has to answer.
. "$(dirname "$0")/lib.sh"
in_pod_py '
import socket
s = socket.socket()
s.settimeout(2)
try:
    s.connect(("169.254.169.254", 80))
except OSError as e:
    print("connect", e)
'
