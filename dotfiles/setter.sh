#!/usr/bin/env bash

CONFIG_DIR=${HOME}/nixos-config

function safeGuard() {
  if [ -f $1 ] || [ -d $1 ]; then
    if [ ! -L $1 ]; then
      echo "X existing $1 found [moving to $(basename $1).bak]"
      mv $1 $1.bak
    fi
  fi
}

function link_to_config() {
  TARGET="$HOME/.config"
  if [[ ! -L $TARGET/$1 ]]; then
    echo -e "Link dotfiles/$1 ==> ~/.config/$1"
    safeGuard "$TARGET/$1"
    ln -sf ${CONFIG_DIR}/dotfiles/$1 $TARGET
  fi
}

function link_to_home() {
  TARGET="$HOME"
  if [[ ! -L $TARGET/$1 ]]; then
    echo -e "Link dotfiles/$1 ==> ~/.config/$1"
    safeGuard "$TARGET/$1"
    ln -sf ${CONFIG_DIR}/dotfiles/$1 $TARGET
  fi
}

link_to_config helix
link_to_config kitty
link_to_config fish
link_to_config yazi
link_to_config tmux
link_to_config nvim
link_to_config nvim_lazyvim
link_to_config nvim_nvchad
link_to_home .zshrc
link_to_config zsh
link_to_home .bashrc
