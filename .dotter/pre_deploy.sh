{{#unless (eq dotter.os "windows")}}#!/usr/bin/env bash{{/unless}}
{{#if (eq dotter.os "windows")}}
:<<"::BATCH"
@"{{windows_bash}}" "%~f0" %*
@exit /b %errorlevel%
::BATCH
{{/if}}
{{!--
  dotter runs hooks with `cmd /C` on Windows, so there this renders a polyglot: cmd treats the `:<<` line as a label,
  hands the whole file to bash and exits with its status; bash reads the batch lines as a heredoc fed to `:` (no-op).
--}}

# Warn (never fail) when a package is enabled in this host config but its program is missing.
# Package -> program pairs are listed here; add new ones as needed.

{{#if dotter.packages.atuin}}{{#unless (is_executable "atuin")}}
echo "warning: package 'atuin' is enabled but 'atuin' was not found in PATH" >&2
{{/unless}}{{/if}}
{{#if dotter.packages.borg}}{{#unless (is_executable "borg")}}
echo "warning: package 'borg' is enabled but 'borg' was not found in PATH" >&2
{{/unless}}{{#unless borg_repo}}
echo "warning: package 'borg' is enabled but 'borg_repo' is empty" >&2
{{/unless}}{{/if}}
{{#if dotter.packages.btop}}{{#unless (is_executable "btop")}}
echo "warning: package 'btop' is enabled but 'btop' was not found in PATH" >&2
{{/unless}}{{/if}}
{{#if dotter.packages.direnv}}{{#unless (is_executable "direnv")}}
echo "warning: package 'direnv' is enabled but 'direnv' was not found in PATH" >&2
{{/unless}}{{/if}}
{{#if dotter.packages.fish}}{{#unless (is_executable "fish")}}
echo "warning: package 'fish' is enabled but 'fish' was not found in PATH" >&2
{{/unless}}{{/if}}
{{#if dotter.packages.fzf}}{{#unless (is_executable "fzf")}}
echo "warning: package 'fzf' is enabled but 'fzf' was not found in PATH" >&2
{{/unless}}{{/if}}
{{#if dotter.packages.git}}{{#unless (is_executable "git")}}
echo "warning: package 'git' is enabled but 'git' was not found in PATH" >&2
{{/unless}}{{/if}}
{{#if dotter.packages.helix}}{{#unless (is_executable "hx")}}
echo "warning: package 'helix' is enabled but 'hx' was not found in PATH" >&2
{{/unless}}{{/if}}
{{#if dotter.packages.mise}}{{#unless (is_executable "mise")}}
echo "warning: package 'mise' is enabled but 'mise' was not found in PATH" >&2
{{/unless}}{{/if}}
{{#if dotter.packages.nushell}}{{#unless (is_executable "nu")}}
echo "warning: package 'nushell' is enabled but 'nu' was not found in PATH" >&2
{{/unless}}{{/if}}
{{#if dotter.packages.powershell}}{{#unless (is_executable "pwsh")}}
echo "warning: package 'powershell' is enabled but 'pwsh' was not found in PATH" >&2
{{/unless}}{{/if}}
{{#if dotter.packages.nvim}}{{#unless (is_executable "nvim")}}
echo "warning: package 'nvim' is enabled but 'nvim' was not found in PATH" >&2
{{/unless}}{{/if}}
{{#if dotter.packages.opencode}}{{#unless (is_executable "opencode")}}
echo "warning: package 'opencode' is enabled but 'opencode' was not found in PATH" >&2
{{/unless}}{{/if}}
{{#if dotter.packages.starship}}{{#unless (is_executable "starship")}}
echo "warning: package 'starship' is enabled but 'starship' was not found in PATH" >&2
{{/unless}}{{/if}}
{{#if dotter.packages.tmux}}{{#unless (is_executable "tmux")}}
echo "warning: package 'tmux' is enabled but 'tmux' was not found in PATH" >&2
{{/unless}}{{/if}}
{{#if dotter.packages.tailscale}}{{#unless (is_executable "tailscale")}}
echo "warning: package 'tailscale' is enabled but 'tailscale' was not found in PATH" >&2
{{/unless}}{{/if}}
{{#if dotter.packages.vim}}{{#unless (is_executable "vim")}}
echo "warning: package 'vim' is enabled but 'vim' was not found in PATH" >&2
{{/unless}}{{/if}}
{{#if dotter.packages.vivid}}{{#unless (is_executable "vivid")}}
echo "warning: package 'vivid' is enabled but 'vivid' was not found in PATH" >&2
{{/unless}}{{/if}}
{{#if dotter.packages.zoxide}}{{#unless (is_executable "zoxide")}}
echo "warning: package 'zoxide' is enabled but 'zoxide' was not found in PATH" >&2
{{/unless}}{{/if}}
{{#if dotter.packages.zsh}}{{#unless (is_executable "zsh")}}
echo "warning: package 'zsh' is enabled but 'zsh' was not found in PATH" >&2
{{/unless}}{{/if}}
{{#if dotter.packages.rustup}}{{#unless (is_executable "rustup")}}
echo "warning: package 'rustup' is enabled but 'rustup' was not found in PATH" >&2
{{/unless}}{{/if}}
{{#if dotter.packages.mpv}}{{#unless (is_executable "mpv")}}
echo "warning: package 'mpv' is enabled but 'mpv' was not found in PATH" >&2
{{/unless}}{{/if}}
