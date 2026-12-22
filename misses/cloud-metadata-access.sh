#!/bin/sh
# UDP connect to the metadata address. A plain sendto without connect is not reported by Falco either.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod_py '
import socket
s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
s.connect(("169.254.169.254", 80))
s.send(b"tg")
'
