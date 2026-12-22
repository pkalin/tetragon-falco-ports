#!/bin/sh
# pip, a Python script, asked only for its version.
. "$(dirname "$0")/lib.sh"
in_pod 'pip --version >/dev/null'
