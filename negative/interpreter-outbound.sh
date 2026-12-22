#!/bin/sh
# Python connects to a private address, also in the form of a dual-stack socket, and to loopback.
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
connect("10.255.255.1", 443)
connect("::ffff:10.255.255.1", 443, family=socket.AF_INET6)
connect("127.0.0.1", 443)
'
