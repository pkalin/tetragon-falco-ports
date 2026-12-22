#!/bin/sh
# chage prints its help on a node.
. "$(dirname "$0")/lib.sh"
on_host 'chage --help'
