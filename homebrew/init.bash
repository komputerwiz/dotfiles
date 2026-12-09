# NOTE: `brew shellenv` output is rendered into this file when dotfiles are deployed (it only depends on the Homebrew
#       prefix), which saves a subprocess on every shell start. Redeploy after changing the Homebrew prefix.
{{command_output (replace "@PREFIX@/bin/brew shellenv bash" "@PREFIX@" homebrew_prefix)}}
