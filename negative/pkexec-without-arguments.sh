#!/bin/sh
# pkexec with an argument.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cp /bin/true /usr/local/bin/pkexec && /usr/local/bin/pkexec --user root; r=$?; rm -f /usr/local/bin/pkexec; exit $r'
