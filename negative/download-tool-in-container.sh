#!/bin/sh
# curl without an option that writes a file.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cp /bin/true /usr/local/bin/curl && /usr/local/bin/curl -s http://203.0.113.10/; r=$?; rm -f /usr/local/bin/curl; exit $r'
