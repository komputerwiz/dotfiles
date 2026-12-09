# NOTE: the output of `starship init zsh --print-full-init` is rendered into this file at deploy time (saves a subprocess on every shell
#       start). Deploys run as part of updates, so it is refreshed whenever dotfiles are redeployed. If the tool
#       wasn't installed at deploy time, this falls back to running it at shell start.
{{#if (is_executable "starship")}}
{{command_output "starship init zsh --print-full-init"}}
{{else}}
eval "$(starship init zsh)"
{{/if}}
