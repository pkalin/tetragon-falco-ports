#!/bin/sh
# A Python named sshd starts id as nobody three times, with none to two programs in between. Those are timeout, which runs as nobody too, so six in all.
. "$(dirname "$0")/lib.sh"
in_pod 'cp "$(readlink -f "$(command -v python3)")" /usr/local/bin/sshd && /usr/local/bin/sshd -c "import subprocess
for depth in range(3):
    subprocess.run([\"timeout\", \"5\"] * depth + [\"id\"], user=65534)"; r=$?; rm -f /usr/local/bin/sshd; exit $r'
