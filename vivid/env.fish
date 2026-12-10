{{#if (is_executable "vivid")}}
# NOTE: `vivid generate` output is rendered here when dotfiles are deployed, which saves a subprocess on every shell
#       start. The `ansi` theme uses the terminal's 16-color palette so that it follows light/dark theme switching.
set -gx LS_COLORS (string trim -- '{{command_output "vivid generate ansi"}}')
{{/if}}
