#!/bin/sh
# The same without the dot, and a read of a hidden file.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'mkdir /tmp/tg-dir && echo tg >/tmp/tg-file && mv /tmp/tg-file /tmp/tg-moved && cat /root/.bashrc >/dev/null; r=$?; rm -rf /tmp/tg-dir /tmp/tg-moved; exit $r'
