#!/bin/sh
# A plain file named release_agent in /tmp of the privileged pod, not one of a cgroup.
. "$(dirname "$0")/lib.sh"
in_privileged_pod 'echo x > /tmp/release_agent; rm -f /tmp/release_agent'
