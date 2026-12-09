# NOTE: the output of `zoxide init bash --cmd <zoxide_command>` is rendered into this file at deploy time (saves a subprocess on every shell
#       start). Deploys run as part of updates, so it is refreshed whenever dotfiles are redeployed. If the tool
#       wasn't installed at deploy time, this falls back to running it at shell start.
{{#if (is_executable "zoxide")}}
{{command_output (replace "zoxide init bash --cmd @CMD@" "@CMD@" zoxide_command)}}
{{else}}
eval "$(zoxide init bash --cmd {{ zoxide_command }})"
{{/if}}
