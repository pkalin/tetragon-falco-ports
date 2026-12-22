#!/bin/sh
# Copy a TCP connection to descriptor 9, and a pipe to the standard input.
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
import os
client, _ = serve("127.0.0.1", 18080)
os.dup2(client.fileno(), 9)
os.dup2(os.pipe()[0], 0)
'
