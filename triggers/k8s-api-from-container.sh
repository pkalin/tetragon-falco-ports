#!/bin/sh
# Connect to the address in the policy, and to the API server of this cluster for Falco.
. "$(dirname "$0")/lib.sh"
in_pod_py '
import socket
def connect(host, port, kind=socket.SOCK_STREAM, family=socket.AF_INET):
    s = socket.socket(family, kind)
    s.settimeout(2)
    try:
        s.connect((host, port))
    except OSError as e:
        print("connect", host, port, e)
    return s
import os
connect("10.96.0.1", 443)
connect(os.environ["KUBERNETES_SERVICE_HOST"], 443)
'
