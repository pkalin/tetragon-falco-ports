#!/bin/sh
# The option in the fourth place.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'echo aGk= | base64 -i -w 0 -d'
