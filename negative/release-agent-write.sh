#!/bin/sh
# The same file, only read.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_privileged_pod 'cat /tmp/release_agent; true'
in_pod 'echo x > /tmp/release_agent; rm -f /tmp/release_agent'
