# Contributing

Pull requests are squashed, so the title of the pull request becomes the commit. It follows [Conventional Commits](https://www.conventionalcommits.org), for example `fix(crypto-miner): match IPv6 addresses`. CI checks the title. Allowed types: `feat`, `fix`, `perf`, `docs`, `build`, `ci`, `chore`, `refactor`, `test`, `style`.

Run `tools/check` and `python3 -m unittest discover -s tools` before you push. `tools/check --write` regenerates docs/coverage.md from ports.yaml.

The chart in `chart/` reads the policies through a symbolic link, so a new policy is in it without a change there. `tools/test_chart.py` renders it, and `hack/test-chart.sh` installs, upgrades and removes it on a cluster of `TETRAGON_ONLY=1 hack/kind-up.sh`.

CI starts a kind cluster and runs every trigger, lookalike and known miss, which takes about 45 minutes. A change to only Markdown, `docs/`, `results/`, `chart/Chart.yaml`, other release metadata or workflows other than `ci.yml` skips the cluster jobs; a run by hand or on the weekly schedule never does. `hack/kind-up.sh` and `tools/run-triggers` do the same on a Linux machine. Every new policy needs a trigger and a lookalike.

For a release, a pull request sets `version` in chart/Chart.yaml and adds the section to CHANGELOG.md. `git cliff --unreleased --tag v<version>` drafts it from the commits; rewrite it for people who use the policies. After the merge, a tag `v<version>` on `main` pushes the signed chart to `ghcr.io/pkalin/charts` and creates the GitHub release with that section.
