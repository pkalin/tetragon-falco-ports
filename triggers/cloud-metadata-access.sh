#!/bin/sh
# Connect to the metadata address over TCP and UDP. Nothing has to answer.
. "$(dirname "$0")/lib.sh"
in_pod_py '
import socket
for kind in (socket.SOCK_STREAM, socket.SOCK_DGRAM):
    s = socket.socket(socket.AF_INET, kind)
    s.settimeout(2)
    try:
        s.connect(("169.254.169.254", 80))
    except OSError as e:
        print("connect", e)
'
