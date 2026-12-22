#!/bin/sh
# A shell through kubectl exec without a terminal.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'echo ok; true'
