#!/bin/sh
# A Python named redis-server starts a shell.
. "$(dirname "$0")/lib.sh"
in_pod 'cp "$(readlink -f "$(command -v python3)")" /usr/local/bin/redis-server && /usr/local/bin/redis-server -c "import subprocess; subprocess.run([\"/bin/sh\", \"-c\", \"true; true\"])"; r=$?; rm -f /usr/local/bin/redis-server; exit $r'
