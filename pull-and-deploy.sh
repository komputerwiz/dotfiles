#!/bin/bash
set -e

INSTALL_DIR="$HOME/.dotfiles"

cd "$INSTALL_DIR"
BRANCH="$(git rev-parse --abbrev-ref HEAD)"

git fetch
git -c "user.name=Matthew Barry" -c "user.email=matthew@komputerwiz.net" rebase "origin/$BRANCH"

# dotter is pinned in mise.toml; mise exec works without mise being activated in this shell
mise exec -- dotter deploy
