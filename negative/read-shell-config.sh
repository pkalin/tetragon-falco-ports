#!/bin/sh
# A shell reads .bashrc, and cat reads another file in /root.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'read -r _ </root/.bashrc; echo tg >/root/tg && cat /root/tg >/dev/null; r=$?; rm -f /root/tg; exit $r'
