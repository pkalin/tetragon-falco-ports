#!/bin/sh
# chage prints its help in the pod.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'chage --help'
