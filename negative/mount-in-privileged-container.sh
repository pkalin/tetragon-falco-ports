#!/bin/sh
# mount only lists, or prints its version.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_privileged_pod 'mount; mount -V; mount -l'
