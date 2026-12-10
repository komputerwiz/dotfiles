#!/bin/zsh

# antidoterc only loads antidote when the static plugin file needs rebuilding, so make sure it (and its clone) exists
source "$HOME/.zsh/antidoterc"
source "$HOME/.antidote/antidote.zsh"

antidote update

# Invalidate the compiled static file so updated plugins are picked up, then rebuild it
rm -f "${XDG_CACHE_HOME:-$HOME/.cache}/antidote/plugins.zsh"
source "$HOME/.zsh/antidoterc"
