#!/bin/sh
# cat the pod's service account token.
# Expected Tetragon event: process_kprobe security_file_open, policy serviceaccount-token-read, file /run/secrets/kubernetes.io/serviceaccount/..<date>/token, binary /usr/bin/cat.
. "$(dirname "$0")/lib.sh"
in_pod 'cat /var/run/secrets/kubernetes.io/serviceaccount/token >/dev/null'
