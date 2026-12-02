# go-exercise

![CI](https://github.com/takkyuuplayer/go-exercise/actions/workflows/ci.yml/badge.svg)

This repository explores Go syntax and libraries through tests.
`tour/` covers language fundamentals, and `test/` contains examples of libraries and external services.

## Setup

- Install [mise](https://mise.jdx.dev/getting-started.html) and activate it in your shell.
- Install and start Docker with Docker Compose to run the full test suite.
- Make sure `bash`, `make`, `envsubst`, `lsof`, and `shasum` are available for service setup.

From the repository root, install Go and golangci-lint for local development:

```sh
mise install go golangci-lint
```

To try the language fundamentals, run:

```sh
go test ./tour
```

## Run the full test suite

Before the first run, install Chromium and its system dependencies:

```sh
go run github.com/mxschmitt/playwright-go/cmd/playwright install --with-deps chromium
```

Once per machine, add the Redis cluster hostnames to `/etc/hosts`.
This command uses `sudo`:

```sh
make load/etc/hosts/redis-cluster
```

Start MySQL, the BigQuery emulator, and the Redis cluster.
The startup command generates `.env` with their connection settings:

```sh
make compose/up
make compose/diagnose
```

Check the logs to confirm that the services are ready and the Redis cluster has finished initializing, then run:

```sh
make test
```

Stop the services when you are done:

```sh
make compose/down
```

On macOS, use `make unload/etc/hosts/redis-cluster` to remove the added `/etc/hosts`
entries when you no longer need them. On Linux, remove those entries manually.

## Check your changes

```sh
make fmt
make tparagen
make golangci-lint
go mod tidy -diff
```

`make fmt` formats code and imports with goimports and gci.
`make tparagen` adds missing `t.Parallel()` calls to tests.
CI uses the official golangci-lint Action to check formatting and missing parallel calls with `paralleltest`.

Update your local golangci-lint with `mise upgrade golangci-lint`.
tparagen is managed in the root `go.mod` and included in Dependabot's monthly updates.
