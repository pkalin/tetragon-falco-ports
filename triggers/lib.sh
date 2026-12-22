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

# The privileged trigger pod from privileged.yaml.
in_privileged_pod() {
  $KUBECTL -n "$NS-privileged" exec "$POD" -- sh -c "$1"
}

# Delete the privileged trigger pod and start it again, for the policies about the start of such a container.
# Only the trigger scripts can call it: it looks for the manifest next to the script.
restart_privileged_pod() {
  $KUBECTL -n "$NS-privileged" delete pod "$POD" --ignore-not-found --timeout=60s &&
    $KUBECTL apply -f "$(dirname "$0")/privileged.yaml" &&
    $KUBECTL -n "$NS-privileged" wait pod "$POD" --for=condition=Ready --timeout=40s
}

# Start an unprivileged pod that ends at once, wait for it and delete it.
# $1 name, $2 securityContext as JSON, $3 a host path to mount read-only (optional). A pod with a host path goes
# to the namespace for privileged pods, because the ordinary one refuses it.
start_pod() {
  ns=$NS
  [ -z "${3:-}" ] || ns=$NS-privileged
  image=$($KUBECTL -n "$ns" get pod "$POD" -o 'jsonpath={.spec.containers[0].image}') || return 1
  mounts='' volumes=''
  if [ -n "${3:-}" ]; then
    mounts='{"name": "host", "mountPath": "/host", "readOnly": true}'
    volumes='{"name": "host", "hostPath": {"path": "'$3'"}}'
  fi
  $KUBECTL -n "$ns" apply -f - <<END || return 1
{"apiVersion": "v1", "kind": "Pod", "metadata": {"name": "$1", "labels": {"app.kubernetes.io/name": "falco-ports-trigger"}},
 "spec": {"restartPolicy": "Never", "automountServiceAccountToken": false, "terminationGracePeriodSeconds": 1, "volumes": [$volumes],
  "containers": [{"name": "main", "image": "$image", "command": ["sleep", "2"], "securityContext": $2, "volumeMounts": [$mounts],
   "resources": {"requests": {"cpu": "10m", "memory": "16Mi"}, "limits": {"memory": "64Mi"}}}]}}
END
  $KUBECTL -n "$ns" wait pod "$1" --for='jsonpath={.status.phase}=Succeeded' --timeout=60s
  ended=$?
  $KUBECTL -n "$ns" delete pod "$1" --wait=false
  return $ended
}

# Run a command on a node as root. ON_HOST is the command that gets you there, such as "ssh root@node".
on_host() {
  : "${ON_HOST:?set it to a command that runs its arguments as root on a node}"
  $ON_HOST "$1"
}
