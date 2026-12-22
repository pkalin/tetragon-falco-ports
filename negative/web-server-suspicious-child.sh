#!/bin/sh
# A Python named nginx starts a program that is not on the list.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cp "$(readlink -f "$(command -v python3)")" /usr/local/bin/nginx && /usr/local/bin/nginx -c "import subprocess; subprocess.run([\"/bin/true\"])"; r=$?; rm -f /usr/local/bin/nginx; exit $r'
