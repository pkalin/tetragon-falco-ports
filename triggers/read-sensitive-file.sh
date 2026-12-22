#!/bin/sh
# Read /etc/shadow.
# Expected Tetragon event: process_kprobe security_file_open, policy read-sensitive-file, file /etc/shadow, binary /usr/bin/cat.
. "$(dirname "$0")/lib.sh"
in_pod 'cat /etc/shadow >/dev/null'
