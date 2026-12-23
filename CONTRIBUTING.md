# Contributing

Pull requests are squashed, so the title of the pull request becomes the commit. It follows [Conventional Commits](https://www.conventionalcommits.org), for example `fix(crypto-miner): match IPv6 addresses`. CI checks the title. Allowed types: `feat`, `fix`, `perf`, `docs`, `build`, `ci`, `chore`, `refactor`, `test`, `style`.

Run `tools/check` and `python3 -m unittest discover -s tools` before you push. `tools/check --write` regenerates docs/coverage.md from ports.yaml.

CI starts a kind cluster and runs every trigger, lookalike and known miss, which takes about 45 minutes. `hack/kind-up.sh` and `tools/run-triggers` do the same on a Linux machine. Every new policy needs a trigger and a lookalike.
