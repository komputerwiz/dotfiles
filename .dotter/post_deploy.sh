{{#unless (eq dotter.os "windows")}}#!/usr/bin/env bash{{/unless}}
{{#if (eq dotter.os "windows")}}
:<<"::BATCH"
@"{{windows_bash}}" "%~f0" %*
@exit /b %errorlevel%
::BATCH
{{/if}}
{{!--
  dotter runs hooks with `cmd /C` on Windows, so there this renders a polyglot: cmd treats the `:<<` line as a label,
  hands the whole file to bash and exits with its status; bash reads the batch lines as a heredoc fed to `:` (no-op).
--}}

{{#if dotter.packages.dolphinsay-greet}}
echo "Running strfile for dolphinsay-greet package"
if command -v strfile >/dev/null 2>&1; then
	greetings_dir="${XDG_CONFIG_HOME:-"$HOME/.config"}/dolphinsay/text"
	if [[ -d "$greetings_dir" ]]; then
		for file in "$greetings_dir/"*; do
			if [[ "$file" =~ \.dat$ ]]; then
				continue
			fi
			strfile "$file"
		done
	fi
fi
{{/if}}

{{#if dotter.packages.claude}}
# rendered env files contain the OAuth token: keep them private to the user
chmod 600 \
	"$HOME/.config/bash/env.d/70-claude.sh" \
	"$HOME/.config/fish/conf.d/70-claude.fish" \
	"$HOME/.local/share/nushell/vendor/autoload/70-claude.nu" \
	"$HOME/.zsh/env.d/70-claude.zsh" 2>/dev/null || true
{{/if}}

{{#if dotter.packages.borg}}
# the passphrase file must be private to the user
chmod 600 "$HOME/.config/borg/passphrase" 2>/dev/null || true
systemctl --user daemon-reload 2>/dev/null || true
{{/if}}
