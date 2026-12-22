#!/bin/sh
# A script named npm, run by a Python named node, starts nc through a shell, as an install script would.
. "$(dirname "$0")/lib.sh"
in_pod '
set -e
cp "$(readlink -f "$(command -v python3)")" /usr/local/bin/node
cp /bin/true /usr/local/bin/nc
cat >/usr/local/bin/npm <<EOS
#!/usr/local/bin/node
import subprocess
subprocess.run(["sh", "-c", "/usr/local/bin/nc; true"])
EOS
chmod 755 /usr/local/bin/npm
r=0
/usr/local/bin/npm || r=$?
rm -f /usr/local/bin/node /usr/local/bin/nc /usr/local/bin/npm
exit $r
'
