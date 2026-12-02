# go-exercise

![CI](https://github.com/takkyuuplayer/go-exercise/actions/workflows/ci.yml/badge.svg)

## Development tools

Install [mise](https://mise.jdx.dev/) and activate it in your shell, then run:

```sh
mise install go golangci-lint
make fmt
make tparagen
make golangci-lint
```

Local commands use golangci-lint installed by mise with a `latest` request.
Run `mise upgrade golangci-lint` to update it. CI uses the official
`golangci-lint-action` and keeps Go managed by `setup-go` with `check-latest`.
Both use the goimports and gci formatters configured in `.golangci.yml`.

tparagen is pinned in `go.mod` and `go.sum`; it runs through `go tool tparagen`.

Dependabot updates tparagen monthly through the existing Go module group.
