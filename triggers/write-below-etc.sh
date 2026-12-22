#!/bin/sh
# Write two files below /etc from one shell, the second next to a directory Falco treats as safe.
. "$(dirname "$0")/lib.sh"
in_pod 'echo tg >/etc/tg-marker && echo tg >/etc/alertmanager.yml; rm -f /etc/tg-marker /etc/alertmanager.yml'
