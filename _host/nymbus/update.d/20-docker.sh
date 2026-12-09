#!/bin/bash
set -e

for SCRIPT in "$HOME/_/docker/compose/"*"/update.sh"; do
  if test -x "$SCRIPT"; then
    echo "[docker]: $SCRIPT"
    # default behavior is to run script
    CONTINUE=y

    # presence of 'needs-confirm-update' file indicates that we should ask before updating
    if test -f "$(dirname "$SCRIPT")/needs-confirm-update"; then
      # overwrite value in CONTINUE variable
      # without a terminal nobody can confirm, so skip
      if test -t 0; then
        read -p "Continue? [y/N]: " -n1 -r CONTINUE || CONTINUE=n
        echo
      else
        CONTINUE=n
      fi
    fi

    if [[ "$CONTINUE" =~ ^[Yy]$ ]]; then
      "$SCRIPT"
    fi
  else
    echo "[docker]: !! $SCRIPT is not executable: skipping"
  fi
done

# pruning unused volumes deletes data: only do that when someone is there to answer docker's own confirmation
if test -t 0; then
  docker system prune --volumes
else
  docker system prune --force
fi
