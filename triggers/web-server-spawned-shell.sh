#!/bin/sh
# A Python named nginx starts a shell.
. "$(dirname "$0")/lib.sh"
in_pod 'cp "$(readlink -f "$(command -v python3)")" /usr/local/bin/nginx && /usr/local/bin/nginx -c "import subprocess; subprocess.run([\"/bin/sh\", \"-c\", \"true; true\"])"; rm -f /usr/local/bin/nginx'
