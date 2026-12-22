#!/bin/sh
# A plain file with the name of a disk, in /dev of the ordinary pod. No device is touched.
. "$(dirname "$0")/lib.sh"
in_pod 'echo x > /dev/sdx-test; rm -f /dev/sdx-test'
