#!/bin/sh
# sudoedit -s with an ordinary argument.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cp /bin/true /usr/local/bin/sudoedit && /usr/local/bin/sudoedit -s /etc/hosts; r=$?; rm -f /usr/local/bin/sudoedit; exit $r'
