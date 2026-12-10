{{#if borg_repo}}
export BORG_REPO='{{borg_repo}}'
# borg runs the command without a shell, so the path must be absolute
export BORG_PASSCOMMAND="cat $HOME/.config/borg/passphrase"
{{/if}}
