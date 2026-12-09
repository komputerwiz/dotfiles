#!/bin/bash
set -e

# without a terminal there is nobody to answer prompts: confirm the sync automatically, but never remove packages
if test -t 0; then
  sudo pacman -Syu
else
  sudo pacman -Syu --noconfirm
fi

ORPHANS=$(pacman -Qtdq || true)
if test -n "$ORPHANS" && test -t 0; then
  # intentional word splitting: one argument per package name
  # shellcheck disable=SC2086
  sudo pacman -Rns $ORPHANS
elif test -n "$ORPHANS"; then
  echo "orphaned packages (not removed without a terminal): $ORPHANS"
fi
