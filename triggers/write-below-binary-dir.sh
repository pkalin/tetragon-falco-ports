#!/bin/sh
# Write a file into /usr/bin.
# Expected Tetragon event: process_kprobe security_file_permission, policy write-below-binary-dir, file /usr/bin/tg-marker, mask 2.
. "$(dirname "$0")/lib.sh"
in_pod 'echo tg >/usr/bin/tg-marker && rm -f /usr/bin/tg-marker'
