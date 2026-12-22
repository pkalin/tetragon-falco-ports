#!/bin/sh
# A program named rpm writes there, and a shell writes to the database directory of dpkg.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'mkdir /var/lib/rpm && ln -s /bin/cp /usr/local/bin/rpm && /usr/local/bin/rpm /etc/hostname /var/lib/rpm/tg && echo tg >/var/lib/dpkg/tg; r=$?; rm -rf /var/lib/rpm /usr/local/bin/rpm /var/lib/dpkg/tg; exit $r'
