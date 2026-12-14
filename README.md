# @komputerwiz's dotfiles

These dotfiles are managed using [dotter](https://github.com/SuperCuber/dotter) by @SuperCuber.

## Setup instructions

I wouldn't recommend this unless you are me, but here's how it works:

```bash
# 0. install mise (https://mise.jdx.dev); it provides the pinned dotter version

# 1. clone this repo into your home directory
git clone https://github.com/komputerwiz/dotfiles.git ~/.dotfiles
cd ~/.dotfiles

# 2. configure your setup
#    Each host has a committed config in .dotter/hosts/<name>.toml; dotter reads it via a
#    gitignored .dotter/local.toml symlink. Use an existing one or copy the example:
cp .dotter/hosts/example.toml .dotter/hosts/$(hostname -s).toml
vim .dotter/hosts/$(hostname -s).toml
# uncomment the things that you want or that apply to your system
# check for a README in the relevant folders for additional setup instructions
ln -s hosts/$(hostname -s).toml .dotter/local.toml

# 2b. secrets (API keys, etc.) live in a gitignored file that host configs `include`
cp .dotter/secrets-example.toml .dotter/secrets.toml
vim .dotter/secrets.toml

# 3. put the files where they belong (dotter itself is pinned in mise.toml)
mise trust && mise install
mise exec -- dotter deploy
```

## Tips

- `dotter deploy --dry-run -v` shows what would change (and diffs) without touching anything.
- `mise run lint` runs shellcheck over the tracked shell scripts (dotter templates are skipped).
- `dotter watch` redeploys on every change in the repo; handy while editing templates.
- `dotter -p <<<'variables.ghostty_font_size = 16'` overrides variables for a single run.
- `.dotter/pre_deploy.sh` warns about enabled packages whose program is missing from `PATH`; extend its list when adding packages.
- With this dotter version (0.13.5) a table-form target (`{ target = ..., if = ... }`) must set `type` to `symbolic` or
  `template`; only plain-string targets get automatic template detection (any file containing `{{`). Escape literal
  braces in such files as `\{{`.

## Windows

- Include `.dotter/windows.toml` in the host config. It overrides targets (nvim lives in `~/AppData/Local/nvim`, the
  PowerShell profile in `~/Documents/PowerShell`) and variables. If Documents is redirected (e.g. to `D:`), override
  `"powershell/profile.ps1"` in the host config's `[files]`.
- Symlinks need Developer Mode (Settings → System → For developers); create `.dotter/local.toml` with
  `MSYS=winsymlinks:nativestrict ln -s hosts/<name>-windows.toml .dotter/local.toml` from Git Bash (the `-windows`
  suffix keeps a dual-boot machine's Windows config apart from its Linux one, which shares the hostname).
- dotter runs hooks with `cmd /C`; the hooks render a small batch preamble that re-runs them with Git for Windows' bash
  (`windows_bash` in `windows.toml`), so Git for Windows must be installed.
- The `powershell` package mirrors bash's `rc.d`: `profile.ps1` dot-sources `~/.config/powershell/rc.d/*.ps1`, and
  other packages (mise, starship) drop their `NN-name.ps1` init there.
- If a deploy fails with "Access is denied" on a template target, the file probably has the hidden attribute (dotter
  can't overwrite hidden files): `attrib -h <file>` and deploy again.

## How zsh plugins and shell init are wired

- Plugin bundle lists (antidote syntax) are dropped into `~/.zsh/bundles.d/*.txt`, one file per package, and loaded in
  file name order (`00-` first, `99-` last). They are compiled into `~/.cache/antidote/plugins.zsh`, which is rebuilt
  automatically when a list is added, removed or changed; delete it to force a rebuild.
- Several init files (`brew shellenv`, atuin, starship, tt completions, zoxide, direnv) embed the tool's generated init
  output when dotter renders them, saving a subprocess per shell start. They fall back to running the tool at shell
  start if it wasn't installed at deploy time. Updates redeploy at the end (`redeploy.sh`, priority 95), so the baked
  output follows tool upgrades. After installing one of these tools by hand, run `dotter deploy` once.
- `mise activate` is deliberately *not* baked: its output contains the `PATH` of whoever generated it.

## Migration notes

- Hosts deployed before the greeting became a template may have a stale `~/.zsh/rc.d/99-dolphinsay-greet.zsh` symlink
  that points at `dolphinsay/greeting.bash`. Dotter refuses to replace it ("doesn't point at source"); remove that one
  symlink and redeploy. (Dotter can't render a template whose source is a repo symlink either, so `greeting.zsh` is a
  one-line `include_template` of `greeting.bash`.)
- The zsh `history-substring-search` plugin and its Up/Down bindings are only deployed when the `atuin` package is *not*
  enabled; atuin owns those keys otherwise.
