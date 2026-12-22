#!/bin/sh
# Write and read a file named like a GPU device.
. "$(dirname "$0")/lib.sh"
in_pod 'echo tg >/dev/nvidia-tg && cat /dev/nvidia-tg >/dev/null; r=$?; rm -f /dev/nvidia-tg; exit $r'
