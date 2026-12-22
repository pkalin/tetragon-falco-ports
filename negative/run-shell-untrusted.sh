#!/bin/sh
# A Python named redis-server starts a program that is not a shell.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cp "$(readlink -f "$(command -v python3)")" /usr/local/bin/redis-server && /usr/local/bin/redis-server -c "import subprocess; subprocess.run([\"/bin/true\"])"; r=$?; rm -f /usr/local/bin/redis-server; exit $r'
