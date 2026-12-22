#!/bin/sh
# Read /etc/shadow.
. "$(dirname "$0")/lib.sh"
in_pod 'cat /etc/shadow >/dev/null'
