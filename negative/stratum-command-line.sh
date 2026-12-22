#!/bin/sh
# The same with a plain TCP address.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod '/bin/true -o tcp://192.0.2.1:3333; true'
