alias c='clear'
alias ':w'='clear'
alias q='exit'
alias ':q'='exit'
alias ebash='$EDITOR ~/.bashrc'
alias ezsh='$EDITOR ~/.zshrc'
alias efish='$EDITOR ~/.config/fish/config.fish'

alias ...="cd ../.."
alias ....="cd ../../.."
alias .....="cd ../../../.."

alias lvim="NVIM_APPNAME=nvim_lazyvim nvim"
alias cvim="NVIM_APPNAME=nvim_nvchad nvim"

alias ls="ls -FG"
alias rm="rm -i"
alias ssh_tunnel_bg="ssh -f -N"
alias sha256sum="shasum -a 256"
alias who8080="lsof -i tcp:8080"
alias getPID="ps -p"
alias unset="set --erase"
alias pya="pyenv activate"
alias pyd="pyenv deactivate"
alias getSize="stat -f%z"
alias cleanAllNodeModules="find . -name 'node_modules' -type d -prune -exec rm -rf '{}' +"
alias be="bundle exec"
alias bi="bundle install"
alias pi="pnpm install"

alias ga="git add"
alias gai="git add -p"
alias gl="git log"
alias gl1="git log -n 1"
alias gs="git status"
alias gc="git checkout"
alias gci="git checkout -p"
alias gf="git fetch --all"
alias gb="git bisect"
alias gpull="git pull"
alias gpush="git push"
alias gpf="git push --force-with-lease"
alias gprune="git fetch -a --prune"
alias gr="git rebase --rebase-merges"
alias gri="git rebase --rebase-merges -i"
alias grc="git rebase --continue"
alias gra="git rebase --abort"
alias grs="git restore"
alias gpick="git cherry-pick"
alias gm="git commit -m"
alias gma="git commit -m -a"
alias gw="git switch"
alias gtree="git log --graph --abbrev-commit --decorate --format=format:'%C(bold blue)%h%C(reset) -%C(bold yellow)%d%C(reset) %C(white)%s%C(reset) %C(bold green)(%ar)%C(reset) %C(dim white)- %an%C(reset)' --all"
alias gclean="git branch --merged | egrep -v \"(^\*|main|master|dev|build|next)\" | xargs git branch -d"
alias gcleanremote="git branch --merged | egrep -v \"(^\*|main|master|dev|build|next)\" | xargs git push --delete"
