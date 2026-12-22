#!/bin/sh
# base64 encodes.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'echo hi | base64'
