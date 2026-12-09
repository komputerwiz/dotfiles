# NOTE: the output of `direnv hook fish` is rendered into this file at deploy time (saves a subprocess on every shell
#       start). Deploys run as part of updates, so it is refreshed whenever dotfiles are redeployed. If the tool
#       wasn't installed at deploy time, this falls back to running it at shell start.
set -g direnv_fish_mode eval_after_arrow

{{#if (is_executable "direnv")}}
{{command_output "direnv hook fish"}}
{{else}}
direnv hook fish | source
{{/if}}
