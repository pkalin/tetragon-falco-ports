#!/bin/sh
# A program reads its token, as every client library does.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod_py 'open("/var/run/secrets/kubernetes.io/serviceaccount/token").read()'
