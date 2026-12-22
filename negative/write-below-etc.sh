#!/bin/sh
# Read below /etc, write below /tmp, and write to a directory Falco treats as safe.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cat /etc/hostname >/tmp/tg-copy && mkdir -p /etc/logstash && echo tg >/etc/logstash/tg; r=$?; rm -rf /tmp/tg-copy /etc/logstash; exit $r'
