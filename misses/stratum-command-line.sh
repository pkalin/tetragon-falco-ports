#!/bin/sh
# The address in the middle of an argument.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod '/bin/true --pool=stratum+tcp://192.0.2.1:3333; true'
