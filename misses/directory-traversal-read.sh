#!/bin/sh
# Two steps up that do not follow each other.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod_py 'open("/usr/../usr/../etc/hostname").read()'
