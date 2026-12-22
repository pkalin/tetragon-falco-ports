#!/bin/sh
# Connect to a public address on another port, and to a private address on a mining port, also from a dual-stack socket.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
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
connect("203.0.113.10", 443)
connect("10.255.255.1", 3333)
connect("::ffff:10.255.255.1", 3333, family=socket.AF_INET6)
'
