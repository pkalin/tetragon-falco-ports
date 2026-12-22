#!/bin/sh
# Both spellings of the option.
. "$(dirname "$0")/lib.sh"
in_pod 'echo aGk= | base64 -d; echo aGk= | base64 --decode'
