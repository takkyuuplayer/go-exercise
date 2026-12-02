#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
# Keep container downloads separate to avoid cross-VM races with host Go.
LINT_CACHE_DIR="${LINT_CACHE_DIR:-${XDG_CACHE_HOME:-$HOME/.cache}/go-exercise}"
LINT_UID="$(id -u)"
LINT_GID="$(id -g)"
export LINT_UID LINT_GID LINT_CACHE_DIR
mkdir -p "$LINT_CACHE_DIR"

exec docker compose --project-name "${COMPOSE_PROJECT_NAME:-go-exercise}-tools" \
  --file "$repo_dir/compose.tools.yaml" run --rm --no-deps golangci-lint "$@"
