#!/bin/sh
# Write a file below /etc.
. "$(dirname "$0")/lib.sh"
in_pod 'echo tg >/etc/tg-marker && rm -f /etc/tg-marker'
