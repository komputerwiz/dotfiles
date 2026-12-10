# NOTE: the gem user directory is rendered into this file when dotfiles are deployed, which saves a `ruby` subprocess on
#       every shell start. Redeploy after upgrading Ruby to a new minor version.
fish_add_path --global (string trim -- "{{command_output "gem env user_gemhome"}}")/bin
