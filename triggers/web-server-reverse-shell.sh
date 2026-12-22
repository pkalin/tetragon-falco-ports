#!/bin/sh
# A Python named nginx starts bash -i three times, with none to two programs in between, and Python with a socket through sh. Nothing connects.
. "$(dirname "$0")/lib.sh"
in_pod 'cp "$(readlink -f "$(command -v python3)")" /usr/local/bin/nginx && /usr/local/bin/nginx -c "import subprocess
for depth in range(3):
    subprocess.run([\"timeout\", \"5\"] * depth + [\"bash\", \"-i\", \"-c\", \"true\"], stdin=subprocess.DEVNULL)
subprocess.run([\"sh\", \"-c\", \"python3 -c \" + chr(39) + \"import socket\" + chr(39)])"; rm -f /usr/local/bin/nginx'
