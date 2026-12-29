# Changelog

Versions follow [Semantic Versioning](https://semver.org). Before 1.0, a minor version can rename policies or change what they report.

## [0.1.2] - 2026-12-29

The policies are the same as in 0.1.0.

### Added

- `helm install` and `helm upgrade` stop when the Tetragon in `tetragonNamespace` (default `kube-system`) is older than 1.8. A version that cannot be read passes, and `helm template` checks nothing. Helm needs the right to list DaemonSets in that namespace; set `tetragonNamespace` to `""` if it has none.
- The chart has an icon, and `appVersion` says which Tetragon the policies were tested on.

## [0.1.1] - 2026-12-29

The policies are the same as in 0.1.0.

### Changed

- The chart says what Artifact Hub shows about it: the security category and links to the coverage table, the test results and the issues.

## [0.1.0] - 2026-12-23

First release, tested on Tetragon 1.8.0.

### Added

- 87 policies ported from Falco rules and one addition. They cover 91 of the 95 stable, incubating and sandbox rules; [docs/coverage.md](https://github.com/pkalin/tetragon-falco-ports/blob/v0.1.0/docs/coverage.md) says how close each one comes and why four have none.
- A trigger and a harmless lookalike for every policy, and a script that runs them on kind.
- A Helm chart, `oci://ghcr.io/pkalin/charts/tetragon-falco-ports`, signed with cosign. By default it installs 18 of the 24 stable policies. Categories, single policies and the addresses, ports and namespaces of the four templates are values.

### Known limits

- The policies only report, they block nothing.
- `directory-traversal-read` and `create-hidden-file` need kernel 6.17.
- 25 policies hook the opening of files and add 1 to 2 microseconds each to every open. The chart leaves them out by default.
