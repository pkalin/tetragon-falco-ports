#!/bin/sh
# Four programs in the trigger pod, for the policies in this folder: a link, a script, and the link started by a
# program named tg-server, directly and with timeout in between.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod '
set -e
d=/usr/local/bin
cp /bin/true $d/tg-resolved
ln -s tg-resolved $d/tg-invoked
printf "#!/bin/sh\ntrue\n" >$d/tg-script
chmod 755 $d/tg-script
cp "$(readlink -f "$(command -v python3)")" $d/tg-server
r=0
$d/tg-invoked || r=$?
$d/tg-script || r=$?
$d/tg-server -c "import subprocess; subprocess.run([\"$d/tg-invoked\", \"direct\"])" || r=$?
$d/tg-server -c "import subprocess; subprocess.run([\"timeout\", \"5\", \"$d/tg-invoked\", \"grandchild\"])" || r=$?
rm -f $d/tg-invoked $d/tg-resolved $d/tg-script $d/tg-server
exit $r
'
