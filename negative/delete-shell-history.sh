#!/bin/sh
# Append to a history, and empty, rename and delete another file.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'echo tg >>/root/.zsh_history && : >/tmp/tg && mv /tmp/tg /tmp/tg2 && rm /tmp/tg2'
