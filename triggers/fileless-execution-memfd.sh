#!/bin/sh
# Write /bin/true into a memfd and execute it from memory.
# Expected Tetragon event: process_kprobe security_bprm_check, policy fileless-execution-memfd, name memfd:tg.
. "$(dirname "$0")/lib.sh"
in_pod_py '
import os
fd = os.memfd_create("tg", 0)
os.write(fd, open("/bin/true", "rb").read())
pid = os.fork()
if pid == 0:
    os.execve(fd, ["tg"], {})
os.waitpid(pid, 0)
print("memfd-ok")
'
