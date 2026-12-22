#!/bin/sh
# The same below /hosted.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'mkdir /hosted && echo tg >/hosted/tg && cat /hosted/tg >/dev/null; r=$?; rm -rf /hosted; exit $r'
