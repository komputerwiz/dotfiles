#!/bin/bash

if test -t 0; then
  vim +PlugClean +PlugUpdate +PlugInstall +qall
else
  # headless: ex mode, no swap/viminfo; PlugClean! skips its confirmation prompt
  vim -es -i NONE '+PlugClean!' +PlugUpdate +PlugInstall +qall
fi
