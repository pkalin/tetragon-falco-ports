#!/bin/sh
# Write a file with an unusual name into .ssh below /home.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'mkdir -p /home/tg/.ssh && echo tg >/home/tg/.ssh/notes; r=$?; rm -rf /home/tg; exit $r'
