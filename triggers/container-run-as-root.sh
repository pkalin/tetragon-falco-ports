#!/bin/sh
# A pod that runs as root, with the default capabilities.
. "$(dirname "$0")/lib.sh"
start_pod start-root '{}'
