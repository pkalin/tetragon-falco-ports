#!/bin/sh
# id without a terminal.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'id; true'
