#!/bin/sh
# A Python named ssh connects to a public address on port 443 (TEST-NET-3, nothing answers).
. "$(dirname "$0")/lib.sh"
in_pod 'cp "$(readlink -f "$(command -v python3)")" /usr/local/bin/ssh && /usr/local/bin/ssh -c "import socket; s = socket.socket(); s.settimeout(2); s.connect_ex((\"203.0.113.10\", 443))"; rm -f /usr/local/bin/ssh'
