#!/bin/sh
# Run a binary named xmrig and connect to a Stratum port (TEST-NET-3, nothing answers).
# Expected Tetragon event: process_kprobe security_bprm_check, policy crypto-miner, linux_binprm /tmp/xmrig; and tcp_connect dport 3333.
. "$(dirname "$0")/lib.sh"
in_pod 'cp /bin/true /tmp/xmrig && /tmp/xmrig; rm -f /tmp/xmrig'
in_pod_py '
import socket
s = socket.socket()
s.settimeout(2)
try:
    s.connect(("203.0.113.10", 3333))
except OSError as e:
    print("connect", e)
'
