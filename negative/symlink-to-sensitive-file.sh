#!/bin/sh
# Symbolic link to another file in /etc.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'ln -s /etc/hostname /tmp/tg-symlink; r=$?; rm -f /tmp/tg-symlink; exit $r'
