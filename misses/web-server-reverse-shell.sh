#!/bin/sh
# /dev/tcp/ in the middle of the command. It is only printed.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cp "$(readlink -f "$(command -v python3)")" /usr/local/bin/nginx && /usr/local/bin/nginx -c "import subprocess
subprocess.run([\"sh\", \"-c\", \"true; echo /dev/tcp/\"])"; rm -f /usr/local/bin/nginx'
