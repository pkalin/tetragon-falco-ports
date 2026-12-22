#!/bin/sh
# Empty, rename and delete the history of zsh. The files are made for the test.
. "$(dirname "$0")/lib.sh"
in_pod ': >/root/.zsh_history && mv /root/.zsh_history /root/.old.zsh_history && rm /root/.old.zsh_history'
