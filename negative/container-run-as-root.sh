#!/bin/sh
# The same pod as user 1000.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
start_pod start-user '{"runAsUser": 1000}'
