#!/bin/sh
# The same as a user of its own, and as nobody below another program.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cp "$(readlink -f "$(command -v python3)")" /usr/local/bin/sshd && /usr/local/bin/sshd -c "import subprocess
for depth in range(3):
    subprocess.run([\"timeout\", \"5\"] * depth + [\"id\"], user=1000)"; r=$?; rm -f /usr/local/bin/sshd; exit $r'
in_pod_py 'import subprocess; subprocess.run(["id"], user=65534)'
