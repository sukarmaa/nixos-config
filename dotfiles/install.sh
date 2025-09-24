#!/usr/bin/env bash

# Define color variables
RED='\e[0;31m'
GREEN='\e[0;32m'
YELLOW='\e[1;33m'
RESET='\e[0m'

# ZSH Shell plugins
ZSH_PLUGINS="${HOME}/.config/zsh/plugins"
[ ! -d "$ZSH_PLUGINS" ] && mkdir -p "$ZSH_PLUGINS"
[ ! -d "$ZSH_PLUGINS" ] && echo "Cloning zsh plugins to ${ZSH_PLUGINS}"

if [ ! -d "$ZSH_PLUGINS"/zsh-completions ]; then
  git clone https://github.com/zsh-users/zsh-completions.git \
    "$ZSH_PLUGINS/zsh-completions"
fi

if [ ! -d "$ZSH_PLUGINS"/zsh-autosuggestions ]; then
  git clone https://github.com/zsh-users/zsh-autosuggestions \
    "$ZSH_PLUGINS/zsh-autosuggestions"
fi

if [ ! -d "$ZSH_PLUGINS"/zsh-history-substring-search ]; then
  git clone https://github.com/zsh-users/zsh-history-substring-search \
    "$ZSH_PLUGINS/zsh-history-substring-search"
fi

if [ ! -d "$ZSH_PLUGINS"/fzf-tab ]; then
  git clone https://github.com/Aloxaf/fzf-tab \
    "$ZSH_PLUGINS/fzf-tab"
fi

if [ ! -d "$ZSH_PLUGINS"/zsh-edit ]; then
  git clone --depth 1 https://github.com/marlonrichert/zsh-edit.git \
    "$ZSH_PLUGINS/zsh-edit"
fi

if [ ! -d "$ZSH_PLUGINS"/zsh-syntax-highlighting ]; then
  git clone https://github.com/zsh-users/zsh-syntax-highlighting.git \
    "$ZSH_PLUGINS/zsh-syntax-highlighting"
fi

if [ ! -d "$ZSH_PLUGINS"/pure ]; then
  git clone https://github.com/sindresorhus/pure.git \
    "$ZSH_PLUGINS/pure"
fi

# FISH shell(plugin manager and fish plugins)
if ! fish -c 'type -q fisher' &>/dev/null; then
  echo -e "${RED}Fisher command not available in fish.${RESET}"
  echo -e "${GREEN}[INSTALLING]${RESET}: fish plugin manager" && fish -l --command 'curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source && fisher install jorgebucaran/fisher &>/dev/null'
fi

if fish -c 'type -q fisher' &>/dev/null; then
  echo -e "${GREEN}[INSTALLING]${RESET}: hydro prompt" && fish -l --command 'fisher install jorgebucaran/hydro &>/dev/null'
  echo -e "${GREEN}[INSTALLING]${RESET}: nix fish" && fish -l --command 'fisher install kpbaks/nix.fish &>/dev/null'
  echo -e "${GREEN}[INSTALLING]${RESET}: puffer fish" && fish -l --command 'fisher install nickeb96/puffer-fish &>/dev/null'
  echo -e "${GREEN}[INSTALLING]${RESET}: replay fish" && fish -l --command 'fisher install jorgebucaran/replay.fish &>/dev/null'
  echo -e "${GREEN}[INSTALLING]${RESET}: fzf fish" && fish -l --command 'fisher install PatrickF1/fzf.fish &>/dev/null'
fi
