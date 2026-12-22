#!/bin/sh
# List the modules.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cat /proc/modules >/dev/null'
