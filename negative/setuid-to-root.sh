#!/bin/sh
# Root asks for uid 0, which it has, and then drops to uid 1, as services do.
# shellcheck source=../triggers/lib.sh
. "$(dirname "$0")/../triggers/lib.sh"
in_pod_py 'import os; os.setuid(0); os.setresuid(-1, 0, -1); os.setuid(1)'
