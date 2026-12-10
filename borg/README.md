# Borg Backup

Hourly backups run as a systemd user timer (`borg.timer` → `borg.service`). Both are rendered from this package, so the
backup sets, repository, and passphrase are all configured through dotter.

## How it's wired

| What | Where |
|---|---|
| Repository URL | `borg_repo` host variable → `BORG_REPO` in the service and in every shell |
| Passphrase | `borg_passphrase` in `.dotter/secrets.toml` → `~/.config/borg/passphrase` (mode 600) |
| Passphrase lookup | `BORG_PASSCOMMAND="cat ~/.config/borg/passphrase"` (the passphrase itself is never exported) |
| Backup sets | `borg_archives` host variable (e.g. `["home", "vault"]`) |
| Patterns per set | `_host/<host>/borg/<set>.txt` → `~/.config/borg/patterns/<set>.txt` |

With `BORG_REPO` and `BORG_PASSCOMMAND` set in your shell, every command below works with no repository or passphrase
arguments. `::` means "the repository from `BORG_REPO`".

Archives are named `<user>-<set>-<timestamp>`, e.g. `matthew-home-2026-12-10T00:00:47`.

## Looking around

```sh
borg list --short                                  # all archives
borg list --last 5 --glob-archives 'matthew-home-*'  # recent archives of one set
borg list ::matthew-home-2026-12-10T00:00:47       # files in an archive
borg info ::matthew-home-2026-12-10T00:00:47       # size, duration, command line
borg info                                          # repository totals (dedup ratio)
```

## Restoring files

Paths inside archives have **no leading `/`** (`home/matthew/...`, `mnt/vault/home/matthew/...`), and `extract` writes
into the **current directory**, so restore somewhere safe instead of over the original:

```sh
mkdir ~/restore && cd ~/restore
borg extract --dry-run --list ::<archive> home/matthew/Documents/some-file   # preview first
borg extract ::<archive> home/matthew/Documents/some-file                    # then do it
```

Prefer to browse? Mount, copy out what you need, unmount:

```sh
mkdir -p ~/mnt/borg
borg mount :: ~/mnt/borg                  # every archive as a directory
borg mount ::<archive> ~/mnt/borg         # or just one
borg umount ~/mnt/borg
```

Compare two archives (what changed between them):

```sh
borg diff ::<older-archive> <newer-archive>   # note: second archive has no `::`
```

## Running and checking the backup

```sh
systemctl --user start borg.service           # run now
systemctl --user list-timers borg.timer       # last/next run
journalctl --user -u borg.service -e          # logs of recent runs
borg break-lock                               # only if a crashed run left a stale lock
```

## Adding a host or a backup set

1. Add `_host/<host>/borg/<set>.txt` pattern file(s) (copy `_host/ripper/borg/home.txt` as a starting point) and map the
   folder in the host's `[files]`: `"_host/<host>/borg" = "~/.config/borg/patterns"`.
2. In the host's `[variables]`, set `borg_archives = ["<set>", ...]` and `borg_repo = "ssh://user@host/path"`.
3. Enable the `borg` package and put `borg_passphrase` in `.dotter/secrets.toml`.
4. For a **new repository**, initialize it once by hand (`borg init -e repokey-blake2 "$BORG_REPO"`), then
   **export the key and keep a copy somewhere other than the repo**: `borg key export :: ~/borg-key.txt`.
   Without the key (or its repokey copy) and the passphrase, the backups cannot be restored.
5. `dotter deploy`, then `systemctl --user enable --now borg.timer`.

Linux/systemd only for now; macOS would need a launchd agent.
