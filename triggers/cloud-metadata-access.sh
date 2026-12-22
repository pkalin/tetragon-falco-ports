#!/bin/sh
# Connect to the metadata address over TCP and UDP, and over TCP from a dual-stack socket. Nothing has to answer.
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
connect("169.254.169.254", 80)
connect("169.254.169.254", 80, socket.SOCK_DGRAM)
connect("::ffff:169.254.169.254", 80, family=socket.AF_INET6)
'
