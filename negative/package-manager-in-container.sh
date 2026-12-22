#!/bin/sh
# dpkg-query, which changes nothing and is not on the list.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'dpkg-query --version >/dev/null'
