# go-exercise

![CI](https://github.com/takkyuuplayer/go-exercise/actions/workflows/ci.yml/badge.svg)

## Development tools

Install Go and start Docker, then run:

```sh
make fmt
make tparagen
make golangci-lint
```

Formatting and linting use the official image pinned in `compose.tools.yaml`.
The wrapper runs as your user and reuses container-specific Go and lint caches.
It does not require the application services or their `.env` file.

tparagen is pinned separately in `tools/go.mod` and `tools/go.sum`; it runs from
the repository root through `GOWORK=off go tool -modfile=tools/go.mod`. Its first
run builds the tool, and later runs reuse Go's build cache.

Dependabot updates the lint image and tparagen monthly through the existing
Docker Compose and Go module groups. To add or remove a CI action, regenerate
`.github/workflows/actions.lock` with `gh actions-lock`.
