#!/bin/bash
set -e

DRY=false

print_help () {
  echo "Usage: $0 [OPTIONS]"
  echo ""
  echo "  Options:"
  echo "    -a DAYS  Automatic mode: only update if not run in the given number of DAYS."
  echo "    -n       Dry-run; don't actually execute scripts; just show what would be run."
  echo "    -h       Display this help message."
}

while getopts ":a:hn" opt; do
  case "$opt" in
    a)
      FREQ="$OPTARG"
      RE_NUMBER='^[0-9]+$'
      if ! [[ "$FREQ" =~ $RE_NUMBER ]]; then
        echo "Argument -a expected number, received '$FREQ'" >&2
        exit 1
      fi
      ;;
    n) DRY=true ;;
    h)
      print_help
      exit 0
      ;;
    ?)
      print_help
      exit 1
      ;;
  esac
done

DATA_DIR="${XDG_DATA_HOME:-"$HOME/.local/share"}/updater"
if test ! -d "$DATA_DIR"; then
  mkdir -p "$DATA_DIR"
fi

# prevent multiple instances from running simultaneously. mkdir is atomic, and the lock directory records the owner's
# PID so a lock left behind by a killed run (SIGKILL, power loss) can be detected and replaced
LOCKDIR="$DATA_DIR/update.lock"
if ! mkdir "$LOCKDIR" 2> /dev/null; then
  LOCK_PID="$(cat "$LOCKDIR/pid" 2> /dev/null || true)"
  if test -n "$LOCK_PID" && kill -0 "$LOCK_PID" 2> /dev/null; then
    echo "update script already running (pid $LOCK_PID)" >&2
    exit 1
  fi
  echo "removing stale lock${LOCK_PID:+ left by pid $LOCK_PID}" >&2
  rm -rf "$LOCKDIR"
  mkdir "$LOCKDIR"
fi
echo "$$" > "$LOCKDIR/pid"
unlock () { rm -rf "$LOCKDIR"; }
trap unlock EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

# attempt to load last update date from file
EPOCH_FILE="$DATA_DIR/update_epoch"
if test -f "$EPOCH_FILE"; then
  LAST_RUN="$(cat "$EPOCH_FILE")"
fi

NOW=$(( $(date +%s) / 60 / 60 / 24 ))
if test -n "$LAST_RUN" && test -n "$FREQ"; then
  if test $(( NOW - LAST_RUN )) -lt "$FREQ"; then
    echo "update was run recently; exiting"
    exit 0
  fi
fi

# helpers available to every update script (they run in subshells, which inherit functions)
have () { command -v "$1" > /dev/null 2>&1; }

CONF_DIR="${XDG_CONFIG_HOME:-"$HOME/.config"}"

# Scripts are run in subshells so that `set -e`, `cd`, `shopt` and variables can't leak between them, and so one
# failing script doesn't stop the rest. Failures are collected and summarized at the end.
#
# The exception is a script with a "# updater: source-in-parent" line near the top (e.g. a sudo shim): it is sourced
# into this shell first, so the functions and variables it defines are visible to all the others.
FAILED=()
PASSED=0

wants_parent () { head -n 5 "$1" | grep -q '^# updater: source-in-parent'; }

record () { # NAME STATUS
  if test "$2" -eq 0; then
    PASSED=$(( PASSED + 1 ))
  else
    echo "!!! $1 failed (exit $2)" >&2
    FAILED+=("$1")
  fi
}

# pass 1: scripts that must be sourced into this shell
for SCRIPT in "$CONF_DIR"/update.d/*; do
  if [[ "$SCRIPT" == *.sh ]] && wants_parent "$SCRIPT"; then
    echo ">>> env $SCRIPT"
    if test "$DRY" != true; then
      # shellcheck disable=SC1090
      source "$SCRIPT"
    fi
  fi
done

# refresh sudo credentials once up front if any script uses a real sudo, so prompts don't appear mid-run
if test "$DRY" != true && test -t 0 && test "$(type -t sudo)" = file; then
  if grep -qsE '(^|[^[:alnum:]_])sudo([^[:alnum:]_]|$)' "$CONF_DIR"/update.d/* 2> /dev/null; then
    sudo -v
  fi
fi

# pass 2: everything else, in order
for SCRIPT in "$CONF_DIR"/update.d/*; do
  if [[ "$SCRIPT" == *.sh ]]; then
    if wants_parent "$SCRIPT"; then
      continue
    fi
    # source bash scripts regardless of executable bit status
    echo ">>> src $SCRIPT"
    if test "$DRY" != true; then
      set +e
      ( set -e; source "$SCRIPT" )
      record "$SCRIPT" $?
      set -e
    fi
  elif test -x "$SCRIPT"; then
    # run executables
    echo ">>> run $SCRIPT"
    if test "$DRY" != true; then
      set +e
      "$SCRIPT"
      record "$SCRIPT" $?
      set -e
    fi
  else
    echo "!!! $SCRIPT is not source-able or executable: skipping"
  fi
done

if test "$DRY" = true; then
  echo "dry run: nothing executed, timestamp not updated"
  exit 0
fi

echo "update summary: $PASSED succeeded, ${#FAILED[@]} failed"
if test "${#FAILED[@]}" -gt 0; then
  printf '  failed: %s\n' "${FAILED[@]}" >&2
  # leave the timestamp alone so the next -a run retries
  exit 1
fi

# save epoch to file (real, fully successful runs only)
echo "$NOW" > "$EPOCH_FILE"
