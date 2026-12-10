{{#if borg_repo}}
$env.BORG_REPO = '{{borg_repo}}'
# borg runs the command without a shell, so the path must be absolute
$env.BORG_PASSCOMMAND = $"cat ($env.HOME)/.config/borg/passphrase"
{{/if}}
