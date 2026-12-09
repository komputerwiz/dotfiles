# updater: source-in-parent
# Sourced by the updater on tcat: route sudo through doas.
# The decrypted sudo password used to be exported here as LC_PASSWORD, which leaked it to every child process
# (curl | sh installers, npm, brew, ...). Nothing reads it anymore, so it was removed.
sudo() {
	doas "$@"
}
