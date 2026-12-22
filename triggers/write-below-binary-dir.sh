#!/bin/sh
# Write a file into /usr/local/bin.
# Expected Tetragon event: process_kprobe security_file_permission, policy write-below-binary-dir, file /usr/local/bin/tg-marker, mask 2.
. "$(dirname "$0")/lib.sh"
in_pod 'echo tg >/usr/local/bin/tg-marker && rm -f /usr/local/bin/tg-marker'
