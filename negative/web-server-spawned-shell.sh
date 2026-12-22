#!/bin/sh
# A shell started by a program that is not a web server.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod_py 'import subprocess; subprocess.run(["/bin/sh", "-c", "true; true"])'
