#!/bin/sh
# A Python named nginx starts id three times, with none to two programs in between.
. "$(dirname "$0")/lib.sh"
in_pod 'cp "$(readlink -f "$(command -v python3)")" /usr/local/bin/nginx && /usr/local/bin/nginx -c "import subprocess
for depth in range(3):
    subprocess.run([\"timeout\", \"5\"] * depth + [\"id\"])"; rm -f /usr/local/bin/nginx'
