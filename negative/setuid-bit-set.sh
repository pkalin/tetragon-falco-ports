#!/bin/sh
# chmod without a setuid or setgid bit.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cp /bin/true /usr/local/bin/tg-suid && chmod 755 /usr/local/bin/tg-suid; r=$?; rm -f /usr/local/bin/tg-suid; exit $r'
