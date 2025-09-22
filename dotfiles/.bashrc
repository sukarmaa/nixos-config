if [ "$TERM" != "dumb" ] || [ -n "$INSIDE_EMACS" ]; then
  PROMPT_COLOR="1;31m"
  ((UID)) && PROMPT_COLOR="1;32m"
  if [ -n "$INSIDE_EMACS" ]; then
    # Emacs term mode doesn't support xterm title escape sequence (\e]0;)
    PS1="\n\[\033[$PROMPT_COLOR\][\u@\h:\w]\\$\[\033[0m\] "
  else
    PS1="\n\[\033[$PROMPT_COLOR\][\[\e]0;\u@\h: \w\a\]\u@\h:\w]\\$\[\033[0m\] "
  fi
  if test "$TERM" = "xterm"; then
    PS1="\[\033]2;\h:\u:\w\007\]$PS1"
  fi
fi

export EDITOR="hx"
export VISUAL="hx"
export PAGER="most"
export LANG="en_US.UTF-8"
export LC_LL="en_US.UTF-8"

export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/bin:$PATH"

export GREP_OPTIONS='--color=auto' GREP_COLOR='1;32'
export CLICOLOR=1

export HISTCONTROL=ignoredups
shopt -s checkwinsize # After each command, checks the windows size and changes lines and columns

alias profileme="history | awk '{print \$2}' | awk 'BEGIN{FS=\"|\"}{print \$1}' | sort | uniq -c | sort -n | tail -n 20 | sort -nr"

# History
shopt -s \
  histappend \
  histreedit \
  histverify \
  cdspell \
  autocd \
  no_empty_cmd_completion \
  extglob \
  globstar \
  checkwinsize
HISTIGNORE='&:[bf]g:exit'
HISTCONTROL=ignoredups:ignorespace
HISTSIZE=5000
HISTFILESIZE=5000

bind '"\e[A": history-search-backward'
bind '"\e[B": history-search-forward'

function hs() {
  history | grep $1
}

function mcd() {
  mkdir -p "$@" && cd "$@"
}

alias c="clear"
alias q="exit"
alias ":w"="clear"
alias ":q"="exit"

alias lg='lazygit'

alias ls='eza --icons --group-directories-first'
alias lt='ls --tree'
alias lt1='ls --tree --level 1'
alias lt2='ls --tree --level 2'
alias lt3='ls --tree --level 3'
alias ll='ls --all --long'
alias ..='cd ..'
alias ...='cd ../..'
alias ~='cd ~' # user directory
alias ebash="nvim ~/.bashrc"

alias lvim="NVIM_APPNAME=nvim_lazyvim nvim"
alias cvim="NVIM_APPNAME=nvim_nvchad nvim"

# git stuff
alias gs="git status"
alias gc="git commit -am"

function yy() {
  local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
  yazi "$@" --cwd-file="$tmp"
  IFS= read -r -d '' cwd <"$tmp"
  [ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
  rm -f -- "$tmp"
}

eval "$(fzf --bash)"
eval "$(zoxide init bash)"

microfetch
