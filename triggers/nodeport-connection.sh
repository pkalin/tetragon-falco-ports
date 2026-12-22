#!/bin/sh
# Connect to a public address on port 30080, then listen on port 30081 of the pod and connect to it.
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
own = socket.gethostbyname(socket.gethostname())
connect("203.0.113.10", 30080)
serve(own, 30081)
'
