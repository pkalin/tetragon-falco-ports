#!/bin/sh
# Hard link to another file in /etc.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'ln /etc/passwd /tmp/tg-hardlink; r=$?; rm -f /tmp/tg-hardlink; exit $r'
