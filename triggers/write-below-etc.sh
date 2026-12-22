#!/bin/sh
# Write a file below /etc, and create an empty one next to a directory Falco treats as safe.
. "$(dirname "$0")/lib.sh"
in_pod 'echo tg >/etc/tg-marker && : >/etc/alertmanager.yml; rm -f /etc/tg-marker /etc/alertmanager.yml'
