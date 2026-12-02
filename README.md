# go-exercise

![CI](https://github.com/takkyuuplayer/go-exercise/actions/workflows/ci.yml/badge.svg)

## Development tools

Install [mise](https://mise.jdx.dev/) and activate it in your shell, then run:

```sh
mise install
make fmt
make tparagen
make golangci-lint
```

Formatting and linting use golangci-lint pinned in `mise.toml`.
Update its version manually; it is not managed by Dependabot.

tparagen is pinned in `go.mod` and `go.sum`; it runs through `go tool tparagen`.
Its first run builds the tool, and later runs reuse Go's build cache.

Dependabot updates tparagen monthly through the existing Go module group.
To add or remove a CI action, regenerate `.github/workflows/actions.lock` with
`gh actions-lock`.
