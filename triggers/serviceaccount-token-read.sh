#!/bin/sh
# cat the pod's service account token.
. "$(dirname "$0")/lib.sh"
in_pod 'cat /var/run/secrets/kubernetes.io/serviceaccount/token >/dev/null'
