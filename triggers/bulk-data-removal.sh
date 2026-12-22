#!/bin/sh
# shred, asked only for its version.
. "$(dirname "$0")/lib.sh"
in_pod 'shred --version >/dev/null'
