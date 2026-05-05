#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly SCRIPT_DIR
PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
readonly PROJECT_DIR
PROJECT_NAME="$(basename "$PROJECT_DIR")"
readonly PROJECT_NAME
# shellcheck disable=SC2088
REMOTE_TARGET='~/programs/'"$PROJECT_NAME"
readonly REMOTE_TARGET

usage() {
  echo "Usage: $(basename "$0") <remote_host> <python_file>" >&2
  echo "  Syncs the project to the remote host and runs the specified Python file." >&2
  exit 1
}

sync_files() {
  local remote_host="$1"
  echo "==> Syncing files to $remote_host:$REMOTE_TARGET ..."
  rsync -avz --delete \
    --exclude='.git' \
    --exclude='__pycache__/' \
    --exclude='*.pyc' \
    "$PROJECT_DIR/" "$remote_host:$REMOTE_TARGET/"
}

run_remote() {
  local remote_host="$1"
  local python_file="$2"
  echo "==> Running $python_file on $remote_host ..."
  # SC2029: client-side expansion of $REMOTE_TARGET/$python_file is intentional.
  # shellcheck disable=SC2029
  ssh -t "$remote_host" "python3 $REMOTE_TARGET/$python_file"
}

main() {
  if [[ $# -lt 2 ]]; then
    usage
  fi

  local remote_host="$1"
  local python_file="$2"

  sync_files "$remote_host"
  run_remote "$remote_host" "$python_file"
}

main "$@"
