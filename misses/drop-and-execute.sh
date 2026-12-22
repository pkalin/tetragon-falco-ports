#!/bin/sh
# Run a new binary from a directory the policy does not list.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cp /bin/true /opt/tg-true && /opt/tg-true; r=$?; rm -f /opt/tg-true; exit $r'
