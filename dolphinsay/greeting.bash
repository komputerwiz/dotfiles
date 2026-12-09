# only show for interactive shells
case $- in
	*i*) ;;
	*) return ;;
esac

__dolphinsay_greet () {
	command -v fortune >/dev/null 2>&1 || return 0

	local message color
	message="$(fortune "${XDG_CONFIG_HOME:-"$HOME/.config"}/dolphinsay/text")"

	if ! command -v dolphinsay >/dev/null 2>&1; then
		echo "$message"
		return 0
	fi

{{#if greeting_lolcat}}
	if command -v lolcat >/dev/null 2>&1; then
		echo "$message" | dolphinsay -r | lolcat
		return 0
	fi

{{/if}}
	if [ -z "${NO_COLOR-}" ]; then
		# a random color from the terminal's own palette (red..cyan) follows the theme, so it stays legible
		color=$(( RANDOM % 6 + 31 ))
		printf '\033[%sm' "$color"
		echo "$message" | dolphinsay -r
		printf '\033[0m'
	else
		echo "$message" | dolphinsay -r
	fi
}

__dolphinsay_greet
unset -f __dolphinsay_greet
