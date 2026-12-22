#!/bin/sh
# rm, asked only for its version.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'rm --version >/dev/null'
