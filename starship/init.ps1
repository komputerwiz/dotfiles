# NOTE: the output of `starship init powershell --print-full-init` is rendered into this file at deploy time (saves a
#       subprocess on every shell start). If the tool wasn't installed at deploy time, this falls back to running it at
#       shell start.
{{#if (is_executable "starship")}}
{{command_output "starship init powershell --print-full-init"}}
{{else}}
Invoke-Expression (& starship init powershell)
{{/if}}
