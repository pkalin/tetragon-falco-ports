#!/bin/sh
# A third option before the pattern.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'grep -r -n -i aws_secret_access_key /etc/hostname; true'
