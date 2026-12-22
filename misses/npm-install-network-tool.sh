#!/bin/sh
# The same as the trigger with node in a directory the policy does not list.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod '
set -e
mkdir -p /usr/local/lib/tg-node
cp "$(readlink -f "$(command -v python3)")" /usr/local/lib/tg-node/node
cp /bin/true /usr/local/bin/nc
cat >/usr/local/bin/npm <<EOS
#!/usr/local/lib/tg-node/node
import subprocess
subprocess.run(["sh", "-c", "/usr/local/bin/nc; true"])
EOS
chmod 755 /usr/local/bin/npm
r=0
/usr/local/bin/npm || r=$?
rm -f /usr/local/lib/tg-node/node /usr/local/bin/nc /usr/local/bin/npm
rmdir /usr/local/lib/tg-node
exit $r
'
