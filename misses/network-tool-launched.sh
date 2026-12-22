#!/bin/sh
# A script named mitmproxy: Tetragon sees its interpreter.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'printf "#!/bin/sh\ntrue\n" >/usr/local/bin/mitmproxy && chmod 755 /usr/local/bin/mitmproxy && /usr/local/bin/mitmproxy; r=$?; rm -f /usr/local/bin/mitmproxy; exit $r'
