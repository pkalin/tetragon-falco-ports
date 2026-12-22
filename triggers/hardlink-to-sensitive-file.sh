#!/bin/sh
# Hard link to /etc/shadow.
. "$(dirname "$0")/lib.sh"
in_pod 'ln /etc/shadow /tmp/tg-hardlink; rm -f /tmp/tg-hardlink'
