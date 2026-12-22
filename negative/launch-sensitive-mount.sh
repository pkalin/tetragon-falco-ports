#!/bin/sh
# A pod without a host path.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
start_pod start-no-mount '{"runAsUser": 1000}'
