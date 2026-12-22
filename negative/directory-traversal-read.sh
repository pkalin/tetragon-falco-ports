#!/bin/sh
# One step up to the same file, and two steps up to a file outside /etc.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod_py 'open("/usr/../etc/hostname").read()
open("/usr/lib/../../proc/version").read()'
