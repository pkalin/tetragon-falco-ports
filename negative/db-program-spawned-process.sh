#!/bin/sh
# A program that is not a database starts another one.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod_py 'import subprocess; subprocess.run(["/bin/true"])'
