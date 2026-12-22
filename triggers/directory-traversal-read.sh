#!/bin/sh
# Python reads /etc/hostname by a path with two steps up.
. "$(dirname "$0")/lib.sh"
in_pod_py 'open("/usr/lib/../../etc/hostname").read()'
