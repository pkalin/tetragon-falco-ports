#!/bin/sh
# Start a process without unshare.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod '/bin/true'
