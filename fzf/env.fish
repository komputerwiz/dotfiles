{{#if (and (is_executable "fzf") (is_executable "rg"))}}
# ripgrep is much faster than fzf's default `find`-based file listing
set -gx FZF_DEFAULT_COMMAND 'rg --files --hidden --glob "!.git/*"'
{{/if}}
