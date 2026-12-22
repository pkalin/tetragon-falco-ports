#!/bin/sh
# A Python named redis-server starts a shell four times, with none to three programs in between.
. "$(dirname "$0")/lib.sh"
in_pod 'cp "$(readlink -f "$(command -v python3)")" /usr/local/bin/redis-server && /usr/local/bin/redis-server -c "import subprocess
for depth in range(4):
    subprocess.run([\"timeout\", \"5\"] * depth + [\"sh\", \"-c\", \"true; true\"])"; rm -f /usr/local/bin/redis-server'
