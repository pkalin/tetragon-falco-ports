#!/bin/sh
# A script named rocm-smi, as the real one is: Tetragon sees its interpreter.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'printf "#!/bin/sh\ntrue\n" >/usr/local/bin/rocm-smi && chmod 755 /usr/local/bin/rocm-smi && /usr/local/bin/rocm-smi; r=$?; rm -f /usr/local/bin/rocm-smi; exit $r'
