# zmodload zsh/zprof # top of your .zshrc file
ZSH_PLUGINS="${HOME}/.config/zsh/plugins"

export EDITOR="hx"
export VISUAL="hx"
export PAGER="most"
export LANG="en_US.UTF-8"
export LC_LL="en_US.UTF-8"

export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/bin:$PATH"

export GREP_OPTIONS='--color=auto' GREP_COLOR='1;32'
export CLICOLOR=1

# History file configuration
[ -z "$HISTFILE" ] && HISTFILE="$HOME/.zhistory"
HISTSIZE=5000
SAVEHIST=5000
setopt HIST_FIND_NO_DUPS
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_SAVE_NO_DUPS
setopt HIST_REDUCE_BLANKS
setopt HIST_IGNORE_SPACE
setopt HIST_VERIFY
setopt SHARE_HISTORY


setopt autocd
setopt correct

# Set terminal title to current directory
precmd() { print -Pn "\e]2;${PWD}\a" }

# autoload -Uz compinit
# if [[ -n ${ZSH_COMPDUMP}(#qN.mh+24) ]]; then
#     compinit -C
# else
#     compinit -C
# fi

# autoload -Uz compinit
# if [ "$(date +'%j')" != "$(stat -f '%Sm' -t '%j' ~/.zcompdump 2>/dev/null)" ]; then
#     compinit
# else
#     compinit -C
# fi   

# if [ -d "$ZSH_PLUGINS/zsh-completions" ]; then
# 	fpath=("$ZSH_PLUGINS/zsh-completions/src" $fpath)
# fi

[ -d $ZSH_PLUGINS/zsh-autosuggestions ] && source $ZSH_PLUGINS/zsh-autosuggestions/zsh-autosuggestions.zsh
[ -d $ZSH_PLUGINS/zsh-history-substring-search ] && source $ZSH_PLUGINS/zsh-history-substring-search/zsh-history-substring-search.zsh
[ -d $ZSH_PLUGINS/zsh-syntax-highlighting ] && source $ZSH_PLUGINS/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
[ -d $ZSH_PLUGINS/fzf-tab ] && source $ZSH_PLUGINS/fzf-tab/fzf-tab.plugin.zsh
[ -d $ZSH_PLUGINS/zsh-edit ] && source $ZSH_PLUGINS/zsh-edit/zsh-edit.plugin.zsh

# pure prompt
fpath+=($ZSH_PLUGINS/pure)
autoload -U promptinit; promptinit
PURE_CMD_MAX_EXEC_TIME=10 # optionally define some options
zstyle :prompt:pure:path color blue # change the path color
zstyle ':prompt:pure:prompt:success' color green # change the color for both `prompt:success` and `prompt:error`
zstyle ':prompt:pure:prompt:error' color red # change the color for both `prompt:success` and `prompt:error`
zstyle :prompt:pure:git:stash show yes # turn on git stash status
prompt pure

# fzf-tab completion
zstyle ':completion:*' menu no
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'eza -1 --color=always $realpath'
zstyle ':fzf-tab:*' switch-group '<' '>'

# History search
bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down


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
alias ezsh="nvim ~/.zshrc"

alias lvim="NVIM_APPNAME=nvim_lazyvim nvim"
alias cvim="NVIM_APPNAME=nvim_nvchad nvim"

# git stuff
alias  gs="git status"
alias  gc="git commit -am"

function yy() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
	rm -f -- "$tmp"
}

source <(fzf --zsh)
eval "$(zoxide init zsh)"

microfetch
# zprof
