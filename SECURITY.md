# Security policy

Report a vulnerability through GitHub's private vulnerability reporting ("Report a vulnerability" on the Security tab), not in a public issue. Include the commit, the versions of Tetragon and the kernel, the steps to reproduce it and what an attacker gains.

A policy that misses an attack its Falco rule reports is not a vulnerability if [docs/coverage.md](docs/coverage.md) lists the difference. If it does not, open an issue.

Fixes go to `main` only. There are no releases.
