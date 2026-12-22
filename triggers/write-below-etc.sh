#!/bin/sh
# Write a file below /etc.
# Expected Tetragon event: process_kprobe security_file_permission, policy write-below-etc, file /etc/tg-marker, mask 2.
. "$(dirname "$0")/lib.sh"
in_pod 'echo tg >/etc/tg-marker && rm -f /etc/tg-marker'
