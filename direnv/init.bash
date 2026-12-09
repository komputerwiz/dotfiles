# NOTE: the output of `direnv hook bash` is rendered into this file at deploy time (saves a subprocess on every shell
#       start). Deploys run as part of updates, so it is refreshed whenever dotfiles are redeployed. If the tool
#       wasn't installed at deploy time, this falls back to running it at shell start.
# hook direnv into shell
{{#if (is_executable "direnv")}}
{{command_output "direnv hook bash"}}
{{else}}
eval "$(direnv hook bash)"
{{/if}}
