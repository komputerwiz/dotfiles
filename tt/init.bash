# NOTE: the output of `COMPLETE=bash tt` is rendered into this file at deploy time (saves a subprocess on every shell
#       start). Deploys run as part of updates, so it is refreshed whenever dotfiles are redeployed. If the tool
#       wasn't installed at deploy time, this falls back to running it at shell start.
{{#if (is_executable "tt")}}
{{command_output "COMPLETE=bash tt"}}
{{else}}
source <(COMPLETE=bash tt)
{{/if}}
