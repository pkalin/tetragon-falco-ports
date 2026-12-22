#!/bin/sh
# kubectl exec of a program that is not a shell.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod_py 'print("ok")'
