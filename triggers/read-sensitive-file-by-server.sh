#!/bin/sh
# A Python named nginx waits six seconds and reads /etc/shadow.
. "$(dirname "$0")/lib.sh"
in_pod 'cp "$(readlink -f "$(command -v python3)")" /usr/local/bin/nginx && /usr/local/bin/nginx -c "import time; time.sleep(6); open(\"/etc/shadow\").read()"; r=$?; rm -f /usr/local/bin/nginx; exit $r'
