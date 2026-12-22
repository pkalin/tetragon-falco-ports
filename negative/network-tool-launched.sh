#!/bin/sh
# A name lookup with getent, which is not on the list.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'getent hosts localhost >/dev/null'
