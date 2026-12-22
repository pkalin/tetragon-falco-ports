#!/bin/sh
# Python opens .bashrc and a file in /etc/zsh to append to them.
. "$(dirname "$0")/lib.sh"
in_pod_py 'import os
os.makedirs("/etc/zsh", exist_ok=True)
open("/root/.bashrc", "a").close()
open("/etc/zsh/tg", "a").close()
os.remove("/etc/zsh/tg")'
