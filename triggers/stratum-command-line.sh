#!/bin/sh
# true with the arguments of a miner. Nothing connects.
. "$(dirname "$0")/lib.sh"
in_pod '/bin/true -o stratum+tcp://192.0.2.1:3333; true'
