#!/bin/sh
# Connect to a public address, and accept a connection from ::1, which is not in the list of private ranges.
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
def serve(host, port, client=None, family=socket.AF_INET):
    server = socket.socket(family, socket.SOCK_STREAM)
    server.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    server.bind((host, port))
    server.listen(1)
    c = connect(client or host, port, family=socket.AF_INET if "." in (client or host) else family)
    return c, server.accept()[0]
connect("203.0.113.10", 443)
serve("::1", 18080, family=socket.AF_INET6)
'
