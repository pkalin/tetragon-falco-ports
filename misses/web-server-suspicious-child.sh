#!/bin/sh
# The web server is the grandparent of id, with timeout in between.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cp "$(readlink -f "$(command -v python3)")" /usr/local/bin/nginx && /usr/local/bin/nginx -c "import subprocess; subprocess.run([\"timeout\", \"5\", \"id\"])"; r=$?; rm -f /usr/local/bin/nginx; exit $r'
