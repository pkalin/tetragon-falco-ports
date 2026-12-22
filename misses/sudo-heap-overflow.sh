#!/bin/sh
# The backslash comes one argument later.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cp /bin/true /usr/local/bin/sudoedit && /usr/local/bin/sudoedit -s x "\\"; r=$?; rm -f /usr/local/bin/sudoedit; exit $r'
