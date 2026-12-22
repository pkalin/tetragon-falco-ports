#!/bin/sh
# Read a file in /etc that is not sensitive, and let passwd, a trusted program, read /etc/shadow.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cat /etc/passwd >/dev/null && passwd -S root >/dev/null'
