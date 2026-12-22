#!/bin/sh
# Read the environment of process 1 of the pod.
. "$(dirname "$0")/lib.sh"
in_pod 'cat /proc/1/environ >/dev/null'
