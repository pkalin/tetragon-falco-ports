#!/bin/sh
# A Python named sshd reads an empty file named like the bad library.
. "$(dirname "$0")/lib.sh"
in_pod 'cp "$(readlink -f "$(command -v python3)")" /usr/local/bin/sshd && /usr/local/bin/sshd -c "open(\"/tmp/liblzma.so.5.6.1\", \"w\").close(); open(\"/tmp/liblzma.so.5.6.1\").read(); import os; os.remove(\"/tmp/liblzma.so.5.6.1\")"; r=$?; rm -f /usr/local/bin/sshd; exit $r'
