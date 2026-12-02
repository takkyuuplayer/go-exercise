# go-exercise

![CI](https://github.com/takkyuuplayer/go-exercise/actions/workflows/ci.yml/badge.svg)

## Development tools

Install [mise](https://mise.jdx.dev/) and activate it in your shell, then run:

```sh
mise install --locked go golangci-lint
make fmt
make tparagen
make golangci-lint
```

`mise.toml` requests Go 1.27 and the latest golangci-lint. `mise.lock` records
their resolved versions, download URLs and checksums for macOS and Linux on
arm64 and x64. CI uses the locked golangci-lint; Go in CI continues to use
`setup-go` with `check-latest`.

To update golangci-lint manually, run the following, validate the change and
commit `mise.lock`. Dependabot does not update this lockfile.

```sh
mise lock --bump golangci-lint
mise install --locked golangci-lint
make fmt
make golangci-lint
```

tparagen is pinned in `go.mod` and `go.sum`; it runs through `go tool tparagen`.
Its first run builds the tool, and later runs reuse Go's build cache.

Dependabot updates tparagen monthly through the existing Go module group.
To add or remove a CI action, regenerate `.github/workflows/actions.lock` with
`gh actions-lock`.
