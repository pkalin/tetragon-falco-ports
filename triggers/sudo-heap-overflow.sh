#!/bin/sh
# A copy of true named sudoedit, with -s and a lone backslash.
. "$(dirname "$0")/lib.sh"
in_pod 'cp /bin/true /usr/local/bin/sudoedit && /usr/local/bin/sudoedit -s "\\"; r=$?; rm -f /usr/local/bin/sudoedit; exit $r'
