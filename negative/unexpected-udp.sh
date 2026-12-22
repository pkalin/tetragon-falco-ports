#!/bin/sh
# UDP to the DNS port and to loopback, and TCP to the port of the trigger.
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
connect("203.0.113.10", 53, socket.SOCK_DGRAM)
connect("127.0.0.1", 5005, socket.SOCK_DGRAM)
connect("203.0.113.10", 5005)
'
