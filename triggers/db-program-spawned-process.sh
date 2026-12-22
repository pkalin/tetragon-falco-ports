#!/bin/sh
# A Python named postgres starts another program.
. "$(dirname "$0")/lib.sh"
in_pod 'cp "$(readlink -f "$(command -v python3)")" /usr/local/bin/postgres && /usr/local/bin/postgres -c "import subprocess; subprocess.run([\"/bin/true\"])"; r=$?; rm -f /usr/local/bin/postgres; exit $r'
