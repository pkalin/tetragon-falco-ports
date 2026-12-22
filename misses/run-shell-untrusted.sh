#!/bin/sh
# The server is the grandparent of the shell, with timeout in between.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cp "$(readlink -f "$(command -v python3)")" /usr/local/bin/redis-server && /usr/local/bin/redis-server -c "import subprocess; subprocess.run([\"timeout\", \"5\", \"sh\", \"-c\", \"true; true\"])"; r=$?; rm -f /usr/local/bin/redis-server; exit $r'
