# Security policy

Report a vulnerability through GitHub's private vulnerability reporting ([Report a vulnerability](https://github.com/pkalin/tetragon-falco-ports/security/advisories/new)), not in a public issue. Include the version or commit, the versions of Tetragon and the kernel, the steps to reproduce it and what an attacker gains.

A policy that misses an attack its Falco rule reports is not a vulnerability if [docs/coverage.md](docs/coverage.md) lists the difference. If it does not, open an issue.

Fixes go to `main` and into the next release. Older releases get none.
