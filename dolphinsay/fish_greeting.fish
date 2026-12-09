function fish_greeting
	if not type -q fortune
		return
	end

	# Set greetings directory using XDG_CONFIG_HOME with fallback
	if test -z "$fish_greetings_dir"
		if test -z "$XDG_CONFIG_HOME"
			set fish_greetings_dir "$HOME/.config/dolphinsay/text"
		else
			set fish_greetings_dir "$XDG_CONFIG_HOME/dolphinsay/text"
		end
	end

	set message (fortune "$fish_greetings_dir")

	if not type -q dolphinsay
		echo "$message"
		return
	end

{{#if greeting_lolcat}}
	if type -q lolcat
		echo "$message" | dolphinsay -r | lolcat
		return
	end

{{/if}}
	if set -q NO_COLOR
		echo "$message" | dolphinsay -r
	else
		# a random color from the terminal's own palette (red..cyan) follows the theme, so it stays legible
		set_color (random choice red green yellow blue magenta cyan)
		echo "$message" | dolphinsay -r
		set_color normal
	end
end
