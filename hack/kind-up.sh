#!/usr/bin/env bash
# A kind cluster with Falco, Tetragon, the policies and the trigger pods, the privileged one included. Needs kind, helm and kubectl, and a Linux
# kernel with BTF. Versions come from hack/versions.env; LATEST=1 takes the newest charts instead. TETRAGON_ONLY=1
# stops after Tetragon and the unprivileged trigger pod, for hack/test-chart.sh.
# Remove it with: kind delete cluster --name falco-ports
set -euo pipefail
cd "$(dirname "$0")/.."
# shellcheck source=versions.env
. hack/versions.env
ctx=kind-falco-ports
tetragon=(--version "$TETRAGON_CHART") falco=(--version "$FALCO_CHART")
if [ "${LATEST:-}" = 1 ]; then tetragon=() falco=(); fi

# Tetragon reads the host's /proc, not the one of the kind node. The kubelet starts a new log file at 10 MiB by
# default, which Tetragon fills in about 15 minutes, and kubectl logs reads only the newest file.
kind create cluster --name falco-ports --image "$KIND_NODE_IMAGE" --config - <<'YAML'
kind: Cluster
apiVersion: kind.x-k8s.io/v1alpha4
kubeadmConfigPatches:
  - |
    kind: KubeletConfiguration
    containerLogMaxSize: 1Gi
nodes:
  - role: control-plane
    extraMounts:
      - hostPath: /proc
        containerPath: /procHost
YAML

# The chart leaves out events without a namespace by default: those of the host, and those of runc before a container
# has its pod. They are exported here.
helm upgrade --install tetragon tetragon --repo https://helm.cilium.io "${tetragon[@]}" \
  --kube-context "$ctx" -n kube-system --wait --timeout 5m \
  --set tetragon.hostProcPath=/procHost --set tetragon.enableProcessCred=true \
  --set-string tetragon.extraArgs.parents-map-enabled=true \
  --set-string 'tetragon.exportDenyList=\{"health_check":true\}'
if [ "${TETRAGON_ONLY:-}" = 1 ]; then
  kubectl --context "$ctx" apply -f triggers/pod.yaml
  exec kubectl --context "$ctx" -n sectest-tetragon wait --for=condition=Ready pod/trigger --timeout=3m
fi
helm upgrade --install falco falco --repo https://falcosecurity.github.io/charts "${falco[@]}" \
  --kube-context "$ctx" -n falco --create-namespace --wait --timeout 5m \
  --set driver.kind=modern_ebpf --set tty=true --set falco.json_output=true --set falco.rule_matching=all
# Falco too must see the host's /proc. With the one of the node it finds no process, and users have no name. The
# chart has no value for the path.
kubectl --context "$ctx" -n falco patch daemonset falco --patch \
  '{"spec": {"template": {"spec": {"volumes": [{"name": "proc-fs", "hostPath": {"path": "/procHost"}}]}}}}'
kubectl --context "$ctx" -n falco rollout status daemonset/falco --timeout=5m

kubectl --context "$ctx" apply -R -f policies/ -f triggers/pod.yaml -f triggers/privileged.yaml
for ns in sectest-tetragon sectest-tetragon-privileged; do
  kubectl --context "$ctx" -n "$ns" wait --for=condition=Ready pod/trigger --timeout=3m
done
# Every policy must be loaded in the kernel, not just accepted by the API server. Tetragon loads them one after
# another, more than a second each on a small machine.
want=$(find policies -name '*.yaml' | wc -l)
for _ in $(seq 120); do
  list=$(kubectl --context "$ctx" -n kube-system exec ds/tetragon -c tetragon -- tetra tracingpolicy list)
  [ "$(grep -c ' enabled ' <<< "$list")" -lt "$want" ] || exit 0
  if grep -E ' (load_)?error ' <<< "$list" >&2; then
    echo "these policies did not load" >&2
    exit 1
  fi
  sleep 5
done
printf 'not every policy is enabled:\n%s\n' "$list" >&2
exit 1
