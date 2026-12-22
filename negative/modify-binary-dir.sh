#!/bin/sh
# Do the same in /usr/local/bin, which Falco does not watch.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'echo tg >/tmp/tg && mv /tmp/tg /usr/local/bin/tg && mv /usr/local/bin/tg /usr/local/bin/tg2 && rm /usr/local/bin/tg2'
