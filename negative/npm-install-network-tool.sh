#!/bin/sh
# nc without a package manager above it.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cp /bin/true /usr/local/bin/nc && /usr/local/bin/nc; r=$?; rm -f /usr/local/bin/nc; exit $r'
