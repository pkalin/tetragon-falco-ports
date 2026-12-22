#!/bin/sh
# Connect to a private address, also in the form of a dual-stack socket, and accept a connection from 127.0.0.1 on such a socket.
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
def serve(host, port, client=None, family=socket.AF_INET):
    server = socket.socket(family, socket.SOCK_STREAM)
    server.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    server.bind((host, port))
    server.listen(1)
    c = connect(client or host, port, family=socket.AF_INET if "." in (client or host) else family)
    return c, server.accept()[0]
connect("10.255.255.1", 443)
connect("::ffff:10.255.255.1", 443, family=socket.AF_INET6)
serve("::", 18080, "127.0.0.1", socket.AF_INET6)
'
