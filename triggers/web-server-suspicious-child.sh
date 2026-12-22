#!/bin/sh
# A Python named nginx starts id.
. "$(dirname "$0")/lib.sh"
in_pod 'cp "$(readlink -f "$(command -v python3)")" /usr/local/bin/nginx && /usr/local/bin/nginx -c "import subprocess; subprocess.run([\"/usr/bin/id\"])"; r=$?; rm -f /usr/local/bin/nginx; exit $r'
