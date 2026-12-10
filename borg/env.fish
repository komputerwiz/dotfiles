{{#if borg_repo}}
set -gx BORG_REPO '{{borg_repo}}'
# borg runs the command without a shell, so the path must be absolute
set -gx BORG_PASSCOMMAND "cat $HOME/.config/borg/passphrase"
{{/if}}
