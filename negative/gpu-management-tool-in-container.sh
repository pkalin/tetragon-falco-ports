#!/bin/sh
# A file named nvidia-smi that is not run.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cp /bin/true /tmp/nvidia-smi; r=$?; rm -f /tmp/nvidia-smi; exit $r'
