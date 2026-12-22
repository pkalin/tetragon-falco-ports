#!/bin/sh
# Symbolic link to /etc/shadow.
. "$(dirname "$0")/lib.sh"
in_pod 'ln -s /etc/shadow /tmp/tg-symlink; rm -f /tmp/tg-symlink'
