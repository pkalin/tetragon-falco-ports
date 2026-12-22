#!/bin/sh
# The same programs, looking for something else.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'grep -r "BEGIN CERTIFICATE" /etc/hostname; find /etc/hostname -name hostname; true'
