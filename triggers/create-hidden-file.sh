#!/bin/sh
# Create a hidden directory and a hidden file, and rename a file to a hidden one.
. "$(dirname "$0")/lib.sh"
in_pod 'mkdir /tmp/.tg-dir && echo tg >/tmp/.tg-file && echo tg >/tmp/tg && mv /tmp/tg /tmp/.tg-moved; r=$?; rm -rf /tmp/.tg-dir /tmp/.tg-file /tmp/.tg-moved; exit $r'
