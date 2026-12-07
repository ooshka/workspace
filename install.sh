#!/usr/bin/env bash
# Put `ws` on PATH. Idempotent; run from anywhere.
set -euo pipefail
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="${BIN_DIR:-$HOME/.local/bin}"
mkdir -p "$BIN_DIR"
ln -sfn "$REPO/bin/ws" "$BIN_DIR/ws"
echo "linked $BIN_DIR/ws -> $REPO/bin/ws"
case ":$PATH:" in *":$BIN_DIR:"*) ;; *) echo "note: $BIN_DIR is not on PATH" ;; esac
