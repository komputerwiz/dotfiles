# Neovim configuration

Plugins are managed with [lazy.nvim](https://github.com/folke/lazy.nvim), which bootstraps itself on first launch
(see `config/lua/config/lazy.lua`). After deploying the dotfiles, install everything with:

    nvim --headless "+Lazy! sync" +qa

Plugin specs live in `config/lua/plugins/`; `lazy-lock.json` pins plugin versions.

`system.vim` is a dotter template deployed to `~/.config/nvim/plugin/system.vim`. It holds machine-specific settings
(shell, host programs, license keys) taken from dotter variables.
