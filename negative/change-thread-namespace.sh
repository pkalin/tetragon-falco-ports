#!/bin/sh
# Reads the namespace, does not enter it.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_privileged_pod 'readlink /proc/self/ns/net'
