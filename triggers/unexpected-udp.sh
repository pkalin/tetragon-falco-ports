#!/bin/sh
# Connect a UDP socket to a public address on port 5005. Nothing is sent.
. "$(dirname "$0")/lib.sh"
in_pod_py '
import socket
def connect(host, port, kind=socket.SOCK_STREAM, family=socket.AF_INET):
    s = socket.socket(family, kind)
    s.settimeout(2)
    try:
        s.connect((host, port))
    except OSError as e:
        print("connect", host, port, e)
    return s
connect("203.0.113.10", 5005, socket.SOCK_DGRAM)
'
