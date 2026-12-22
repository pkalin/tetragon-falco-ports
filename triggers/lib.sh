# shellcheck shell=sh
# Shared by the trigger scripts. KUBECTL may carry flags (kubeconfig, context) as one command string run by sh;
# NS and POD name the trigger pod from pod.yaml.
: "${KUBECTL:=kubectl}"
: "${NS:=sectest-tetragon}"
: "${POD:=trigger}"

# Run a shell command in the trigger pod, without a TTY.
in_pod() {
  $KUBECTL -n "$NS" exec "$POD" -- sh -c "$1"
}

# Run Python in the trigger pod (the image is python:3.13-slim).
in_pod_py() {
  $KUBECTL -n "$NS" exec "$POD" -- python3 -c "$1"
}
