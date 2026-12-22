#!/bin/sh
# Open an AF_PACKET socket (needs CAP_NET_RAW, in the container default set).
. "$(dirname "$0")/lib.sh"
in_pod_py '
import socket
s = socket.socket(socket.AF_PACKET, socket.SOCK_RAW, socket.htons(3))
print("packet-ok")
s.close()
'
