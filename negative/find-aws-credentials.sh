#!/bin/sh
# The same programs, looking for something else.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'grep -r aws_region /etc/hostname; find /etc/hostname -path "*.aws/config"; true'
