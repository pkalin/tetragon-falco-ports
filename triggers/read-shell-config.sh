#!/bin/sh
# cat reads .bashrc.
. "$(dirname "$0")/lib.sh"
in_pod 'cat /root/.bashrc >/dev/null'
