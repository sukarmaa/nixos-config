#!/usr/bin/env bash

# ZSH Shell
ZSH_PLUGINS="${HOME}/.config/zsh/plugins"
[ ! -d "$ZSH_PLUGINS" ] && mkdir -p "$ZSH_PLUGINS"
echo "Cloning zsh plugins to ${ZSH_PLUGINS}"

if [ ! -d $ZSH_PLUGINS/zsh-completions ]; then
  git clone https://github.com/zsh-users/zsh-completions.git \
  "$ZSH_PLUGINS/zsh-completions"
fi

if [ ! -d $ZSH_PLUGINS/zsh-autosuggestions ]; then
  git clone https://github.com/zsh-users/zsh-autosuggestions \
  "$ZSH_PLUGINS/zsh-autosuggestions"
fi

if [ ! -d $ZSH_PLUGINS/zsh-history-substring-search ]; then
  git clone https://github.com/zsh-users/zsh-history-substring-search \
  "$ZSH_PLUGINS/zsh-history-substring-search"
fi

if [ ! -d $ZSH_PLUGINS/fzf-tab ]; then
  git clone https://github.com/Aloxaf/fzf-tab \
  "$ZSH_PLUGINS/fzf-tab"
fi

if [ ! -d $ZSH_PLUGINS/zsh-edit ]; then
  git clone --depth 1 https://github.com/marlonrichert/zsh-edit.git \
  "$ZSH_PLUGINS/zsh-edit"
fi

if [ ! -d $ZSH_PLUGINS/zsh-syntax-highlighting ]; then
  git clone https://github.com/zsh-users/zsh-syntax-highlighting.git \
  "$ZSH_PLUGINS/zsh-syntax-highlighting"
fi

if [ ! -d $ZSH_PLUGINS/pure ]; then
  git clone https://github.com/sindresorhus/pure.git \
  "$ZSH_PLUGINS/pure"
fi
