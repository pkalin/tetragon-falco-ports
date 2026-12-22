#!/bin/sh
# A copy of true named kubectl.
. "$(dirname "$0")/lib.sh"
in_pod 'cp /bin/true /usr/local/bin/kubectl && /usr/local/bin/kubectl get pods; r=$?; rm -f /usr/local/bin/kubectl; exit $r'
