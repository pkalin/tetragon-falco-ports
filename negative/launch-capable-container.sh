#!/bin/sh
# A pod with the default capabilities.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
start_pod start-default '{}'
