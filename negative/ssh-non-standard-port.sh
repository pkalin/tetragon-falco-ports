#!/bin/sh
# A Python named ssh connects to port 22, and to a private address on port 443.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cp "$(readlink -f "$(command -v python3)")" /usr/local/bin/ssh && /usr/local/bin/ssh -c "import socket; [(s := socket.socket(), s.settimeout(2), s.connect_ex(t)) for t in ((\"203.0.113.10\", 22), (\"10.255.255.1\", 443))]"; r=$?; rm -f /usr/local/bin/ssh; exit $r'
