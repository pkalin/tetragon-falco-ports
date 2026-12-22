#!/bin/sh
# A third option before the pattern.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'grep -r -n -i "BEGIN RSA PRIVATE" /etc/hostname; true'
