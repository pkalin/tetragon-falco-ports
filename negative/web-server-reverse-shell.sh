#!/bin/sh
# bash without -i below the same nginx, and bash -i below a program that is not a web server.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cp "$(readlink -f "$(command -v python3)")" /usr/local/bin/nginx && /usr/local/bin/nginx -c "import subprocess
subprocess.run([\"bash\", \"-c\", \"true\"])"; rm -f /usr/local/bin/nginx'
in_pod_py 'import subprocess; subprocess.run(["bash", "-i", "-c", "true"], stdin=subprocess.DEVNULL)'
