#!/bin/bash
set -e

# download first, run second: with `curl | sh` an HTTP error page (or a truncated download) would be executed
installer="$(mktemp)"
trap 'rm -f "$installer"' EXIT
curl --fail --silent --show-error --location --output "$installer" https://starship.rs/install.sh
sh "$installer" --bin-dir="$HOME/.local/bin" --yes
