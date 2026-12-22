#!/bin/sh
# A bind mount of an empty directory inside the privileged pod.
. "$(dirname "$0")/lib.sh"
in_privileged_pod 'mkdir -p /tmp/a /tmp/b && mount --bind /tmp/a /tmp/b && umount /tmp/b; r=$?; rmdir /tmp/a /tmp/b; exit $r'
