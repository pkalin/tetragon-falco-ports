# tetragon-falco-ports

Installs the policies of [tetragon-falco-ports](https://github.com/pkalin/tetragon-falco-ports) into a cluster that runs Tetragon 1.8. Tetragon itself is not part of the chart; it brings the resource type `TracingPolicy`, so it has to be there first.

```sh
helm install falco-ports oci://ghcr.io/pkalin/charts/tetragon-falco-ports --version 0.1.1
```

Without values this installs 18 of the 24 `stable` policies. The other six wait for a decision: four slow down the opening of files, one needs kernel 6.17, and one needs the address of your API server. [values.yaml](https://github.com/pkalin/tetragon-falco-ports/blob/main/chart/values.yaml) has all settings. An example:

```yaml
categories:
  incubating: true
policies:
  terminal-shell-in-container: false   # leave this one out
  read-sensitive-file: true            # one of the policies on opening files
settings:
  k8s-api-from-container:
    addresses: [10.96.0.1/32]
  connection-outside-subnet:
    namespaces: [payments]
```

A name under `policies` wins over its category. A name that does not exist, a range without a mask and an unknown key stop the installation.
