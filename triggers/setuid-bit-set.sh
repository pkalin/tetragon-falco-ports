#!/bin/sh
# chmod u+s on a copy of true.
. "$(dirname "$0")/lib.sh"
in_pod 'cp /bin/true /usr/local/bin/tg-suid && chmod u+s /usr/local/bin/tg-suid; rm -f /usr/local/bin/tg-suid'
