#!/bin/sh
# TCP connect to a public address on port 4444 (TEST-NET-3, nothing answers).
# Expected Tetragon event: process_kprobe tcp_connect, policy outbound-connection-not-allowlisted, daddr 203.0.113.10 dport 4444.
. "$(dirname "$0")/lib.sh"
in_pod_py '
import socket
s = socket.socket()
s.settimeout(2)
try:
    s.connect(("203.0.113.10", 4444))
except OSError as e:
    print("connect", e)
'
