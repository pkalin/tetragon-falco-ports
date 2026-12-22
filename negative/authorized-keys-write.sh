#!/bin/sh
# Write another file in .ssh.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'mkdir -p /root/.ssh && echo "# tg" >/root/.ssh/config; r=$?; rm -rf /root/.ssh; exit $r'
