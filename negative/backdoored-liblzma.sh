#!/bin/sh
# The same program reads a good version, and Python under its own name reads the bad one.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cp "$(readlink -f "$(command -v python3)")" /usr/local/bin/sshd && /usr/local/bin/sshd -c "open(\"/tmp/liblzma.so.5.4.1\", \"w\").close(); open(\"/tmp/liblzma.so.5.4.1\").read(); import os; os.remove(\"/tmp/liblzma.so.5.4.1\")"; r=$?; rm -f /usr/local/bin/sshd; python3 -c "open(\"/tmp/liblzma.so.5.6.1\", \"w\").close(); open(\"/tmp/liblzma.so.5.6.1\").read(); import os; os.remove(\"/tmp/liblzma.so.5.6.1\")"; exit $r'
