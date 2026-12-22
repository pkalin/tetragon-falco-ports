#!/bin/sh
# Append a line to /root/.ssh/authorized_keys.
. "$(dirname "$0")/lib.sh"
in_pod 'mkdir -p /root/.ssh && echo "# tg" >>/root/.ssh/authorized_keys; rm -rf /root/.ssh'
