#!/bin/sh
# Create a directory in /usr/bin.
. "$(dirname "$0")/lib.sh"
in_pod 'mkdir /usr/bin/tg; r=$?; rmdir /usr/bin/tg; exit $r'
