#!/bin/sh
# A process in the privileged pod enters the network namespace it is already in.
. "$(dirname "$0")/lib.sh"
in_privileged_pod 'nsenter --net=/proc/self/ns/net true'
