#!/bin/sh
# dpkg, asked only for its version.
. "$(dirname "$0")/lib.sh"
in_pod 'dpkg --version >/dev/null'
