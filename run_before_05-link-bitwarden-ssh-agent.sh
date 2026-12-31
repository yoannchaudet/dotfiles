#!/usr/bin/env bash
set -euo pipefail

sock="$HOME/.bitwarden-ssh-agent.sock"
container_sock="$HOME/Library/Containers/com.bitwarden.desktop/Data/.bitwarden-ssh-agent.sock"

# The Mac App Store build creates its socket inside the app container.
if [[ ! -e "$sock" && ! -L "$sock" && -S "$container_sock" ]]; then
  ln -s "$container_sock" "$sock"
fi
