#!/bin/sh
# A shell started by Elasticsearch, which Falco knows by the command line of java. Python stands in for java.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod 'cp "$(readlink -f "$(command -v python3)")" /usr/local/bin/java && /usr/local/bin/java -c "import subprocess; subprocess.run([\"sh\", \"-c\", \"true; true\"])" org.elasticsearch.bootstrap.Elasticsearch; r=$?; rm -f /usr/local/bin/java; exit $r'
