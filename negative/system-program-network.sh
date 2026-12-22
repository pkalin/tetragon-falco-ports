#!/bin/sh
# The same by a Python under its own name, and by one named whoami on loopback.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'python3 -c "
import socket
def connect(host, port, kind=socket.SOCK_STREAM, family=socket.AF_INET):
    s = socket.socket(family, kind)
    s.settimeout(2)
    try:
        s.connect((host, port))
    except OSError as e:
        print(\"connect\", host, port, e)
    return s
def serve(host, port, client=None, family=socket.AF_INET):
    server = socket.socket(family, socket.SOCK_STREAM)
    server.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    server.bind((host, port))
    server.listen(1)
    c = connect(client or host, port, family=socket.AF_INET if \".\" in (client or host) else family)
    return c, server.accept()[0]
own = socket.gethostbyname(socket.gethostname())
serve(own, 18080)
" && cp "$(readlink -f "$(command -v python3)")" /usr/local/bin/whoami && /usr/local/bin/whoami -c "
import socket
def connect(host, port, kind=socket.SOCK_STREAM, family=socket.AF_INET):
    s = socket.socket(family, kind)
    s.settimeout(2)
    try:
        s.connect((host, port))
    except OSError as e:
        print(\"connect\", host, port, e)
    return s
def serve(host, port, client=None, family=socket.AF_INET):
    server = socket.socket(family, socket.SOCK_STREAM)
    server.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    server.bind((host, port))
    server.listen(1)
    c = connect(client or host, port, family=socket.AF_INET if \".\" in (client or host) else family)
    return c, server.accept()[0]
serve(\"127.0.0.1\", 18080)
"; r=$?; rm -f /usr/local/bin/whoami; exit $r'
