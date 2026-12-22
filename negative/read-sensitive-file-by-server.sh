#!/bin/sh
# The same program reads another file, and a program that is not a server reads /etc/shadow.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cp "$(readlink -f "$(command -v python3)")" /usr/local/bin/nginx && /usr/local/bin/nginx -c "import time; time.sleep(6); open(\"/etc/passwd\").read()"; r=$?; rm -f /usr/local/bin/nginx; cat /etc/shadow >/dev/null; exit $r'
