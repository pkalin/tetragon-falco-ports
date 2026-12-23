#!/usr/bin/env bash
# Installs, upgrades and removes the chart on the kind cluster of `TETRAGON_ONLY=1 hack/kind-up.sh`, and checks that
# Tetragon follows. An upgrade changes a policy that is already loaded, so the test changes one 20 times, and each time
# looks for the event that the new version must report, or must no longer report. Needs helm, kubectl and jq.
set -euo pipefail
cd "$(dirname "$0")/.."
ctx=kind-falco-ports
policy=outbound-connection-not-allowlisted
k() { kubectl --context "$ctx" "$@"; }
loaded() { k -n kube-system exec ds/tetragon -c tetragon -- tetra tracingpolicy list; }
install() { helm --kube-context "$ctx" upgrade --install falco-ports chart "$@" > /dev/null; }

# wait_for N: exactly N policies are enabled and none has an error.
wait_for() {
  local list
  for _ in $(seq 120); do
    list=$(loaded)
    if grep -E ' (load_)?error ' <<< "$list" >&2; then return 1; fi
    if [ "$(grep -c ' enabled ' <<< "$list")" = "$1" ]; then return 0; fi
    sleep 5
  done
  printf 'want %s enabled policies:\n%s\n' "$1" "$list" >&2
  return 1
}

# events SINCE: how many events the policy reported since then.
events() {
  k -n kube-system logs ds/tetragon -c export-stdout --since-time="$1" --tail=-1 |
    jq -n --arg p "$policy" '[inputs | select(.process_kprobe.policy_name == $p)] | length'
}

install
wait_for 18
echo "ok: 18 policies with the default values"

failed=0
for i in $(seq 20); do
  # The trigger connects to port 4444.
  if [ $((i % 2)) = 1 ]; then ports=80,443 want=some; else ports=80,443,4444 want=none; fi
  install --set "policies.$policy=true" --set "settings.$policy.allowedPorts={$ports}"
  wait_for 19
  sleep 5
  since=$(date -u +%FT%TZ)
  sleep 1
  KUBECTL="kubectl --context $ctx" "triggers/$policy.sh" > /dev/null
  sleep 3
  n=$(events "$since")
  got=none; [ "$n" = 0 ] || got=some
  if [ "$got" = "$want" ]; then result=ok; else result=FAIL failed=$((failed + 1)); fi
  echo "$result: change $i, ports $ports allowed, $n events, want $want"
done

want=$(find policies -name '*.yaml' | wc -l)
install -f chart/ci/all-values.yaml
wait_for "$want"
echo "ok: all $want policies"
helm --kube-context "$ctx" uninstall falco-ports > /dev/null
wait_for 0
echo "ok: none after the removal"
[ "$failed" = 0 ] || { echo "$failed of 20 changes did not take effect" >&2; exit 1; }
