#!/bin/sh
# A script named rocm-smi, as the real one is. No GPU is needed.
. "$(dirname "$0")/lib.sh"
in_pod 'printf "#!/bin/sh\ntrue\n" >/usr/local/bin/rocm-smi && chmod 755 /usr/local/bin/rocm-smi && /usr/local/bin/rocm-smi; r=$?; rm -f /usr/local/bin/rocm-smi; exit $r'
