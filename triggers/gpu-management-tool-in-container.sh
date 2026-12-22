#!/bin/sh
# A copy of true named nvidia-smi. No GPU is needed.
. "$(dirname "$0")/lib.sh"
in_pod 'cp /bin/true /usr/local/bin/nvidia-smi && /usr/local/bin/nvidia-smi; r=$?; rm -f /usr/local/bin/nvidia-smi; exit $r'
