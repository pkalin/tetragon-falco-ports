#!/bin/sh
# A device that every container has.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'head -c 1 /dev/zero > /dev/null'
