#!/bin/sh
# Run a miner name the policy does not list.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cp /bin/true /usr/local/bin/cgminer && /usr/local/bin/cgminer; r=$?; rm -f /usr/local/bin/cgminer; exit $r'
