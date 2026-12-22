#!/bin/sh
# Write a file into /var/lib/rpm, which the image does not have.
. "$(dirname "$0")/lib.sh"
in_pod 'mkdir /var/lib/rpm && echo tg >/var/lib/rpm/tg; r=$?; rm -rf /var/lib/rpm; exit $r'
