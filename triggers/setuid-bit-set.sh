#!/bin/sh
# chmod 4755 and, after a reset, chmod 2755 on a copy of true: each bit by itself.
. "$(dirname "$0")/lib.sh"
in_pod 'cp /bin/true /usr/local/bin/tg-suid && chmod 4755 /usr/local/bin/tg-suid && chmod 755 /usr/local/bin/tg-suid && chmod 2755 /usr/local/bin/tg-suid; rm -f /usr/local/bin/tg-suid'
