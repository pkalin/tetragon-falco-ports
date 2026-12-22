#!/bin/sh
# Read a file in /etc that is not sensitive.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cat /etc/passwd >/dev/null'
