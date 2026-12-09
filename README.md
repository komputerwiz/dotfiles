# @komputerwiz's dotfiles

These dotfiles are managed using [dotter](https://github.com/SuperCuber/dotter) by @SuperCuber.

## Setup instructions

I wouldn't recommend this unless you are me, but here's how it works:

```bash
# 1. clone this repo into your home directory
git clone https://github.com/komputerwiz/dotfiles.git ~/.dotfiles
cd ~/.dotfiles

# 2. configure your setup
cp .dotter/local-example.toml .dotter/local.toml
vim .dotter/local.toml
# uncomment the things that you want or that apply to your system
# check for a README in the relevant folders for additional setup instructions

# 3. put the files where they belong
dotter
```
