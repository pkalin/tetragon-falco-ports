#!/bin/sh
# Starts the privileged trigger pod again, which holds every capability.
. "$(dirname "$0")/lib.sh"
restart_privileged_pod
