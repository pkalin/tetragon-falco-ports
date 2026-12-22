#!/bin/sh
# grep for a key header and find for a key file, both in one harmless file.
. "$(dirname "$0")/lib.sh"
in_pod 'grep -r "BEGIN RSA PRIVATE" /etc/hostname; find /etc/hostname -name id_rsa; true'
