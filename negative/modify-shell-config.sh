#!/bin/sh
# A shell does the same to .bashrc, and Python only reads it.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod ': >>/root/.bashrc && python3 -c "open(\"/root/.bashrc\").read()"'
