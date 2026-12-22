#!/bin/sh
# pip is a Python script, so Tetragon sees python.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'pip --version >/dev/null'
