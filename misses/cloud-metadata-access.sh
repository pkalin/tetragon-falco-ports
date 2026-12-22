#!/bin/sh
# UDP to the metadata address.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod_py '
import socket
socket.socket(socket.AF_INET, socket.SOCK_DGRAM).sendto(b"tg", ("169.254.169.254", 80))
'
