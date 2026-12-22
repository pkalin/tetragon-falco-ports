#!/bin/sh
# grep for the name of a key and find for the credentials file, both in one harmless file.
. "$(dirname "$0")/lib.sh"
in_pod 'grep -r aws_secret_access_key /etc/hostname; find /etc/hostname -path "*.aws/credentials"; true'
