# Neovim configuration

Plugins are managed with [lazy.nvim](https://github.com/folke/lazy.nvim), which bootstraps itself on first launch
(see `config/lua/config/lazy.lua`). After deploying the dotfiles, install everything with:

    nvim --headless "+Lazy! sync" +qa

`update.sh` (deployed to `~/.config/update.d/80-nvim.sh`) updates lazy.nvim plugins, every installed Mason package and
the treesitter parsers. It runs Neovim headless; `config/lua/config/update.lua` blocks until the asynchronous Mason and
treesitter updates finish, since a plain `+Command +qall` would quit before they complete.

Plugin specs live in `config/lua/plugins/`; `lazy-lock.json` pins plugin versions.

`system.vim` is a dotter template deployed to `~/.config/nvim/plugin/system.vim`. It holds machine-specific settings
(shell, host programs, license keys) taken from dotter variables.
