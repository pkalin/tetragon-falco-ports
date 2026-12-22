#!/bin/sh
# A pod with /etc of the node, read-only. It does not look at it.
. "$(dirname "$0")/lib.sh"
start_pod start-mount '{"runAsUser": 1000}' /etc
