if status is-interactive
    # Commands to run in interactive sessions can go here
end

# Colors for ls command
set -gx LSCOLORS Cxbgdxdxbxdgeghegeacad

# Set editor variables.
set -gx PAGER less
set -gx EDITOR nvim
set -gx VISUAL $EDITOR
set -gx GIT_EDITOR "nvim --clean"
set -gx SUDO_EDITOR "nvim --clean"

set -gx LANG "en_US.UTF-8"

# Colorize man pages.
set -q LESS_TERMCAP_mb; or set -Ux LESS_TERMCAP_mb (set_color -o blue)
set -q LESS_TERMCAP_md; or set -Ux LESS_TERMCAP_md (set_color -o cyan)
set -q LESS_TERMCAP_me; or set -Ux LESS_TERMCAP_me (set_color normal)
set -q LESS_TERMCAP_so; or set -Ux LESS_TERMCAP_so (set_color -b white black)
set -q LESS_TERMCAP_se; or set -Ux LESS_TERMCAP_se (set_color normal)
set -q LESS_TERMCAP_us; or set -Ux LESS_TERMCAP_us (set_color -u magenta)
set -q LESS_TERMCAP_ue; or set -Ux LESS_TERMCAP_ue (set_color normal)

contains $HOME/.local/bin $PATH
or set PATH $HOME/.local/bin $PATH

contains $HOME/bin
or set PATH $HOME/bin $PATH

# hydro prompt plugins
set --global hydro_color_git grey
set --global hydro_color_duration yellow
set --global hydro_color_pwd blue
set --global hydro_color_prompt green

fzf --fish | source
zoxide init fish | source
function yy
    set tmp (mktemp -t "yazi-cwd.XXXXXX")
    yazi $argv --cwd-file="$tmp"
    if read -z cwd <"$tmp"; and [ -n "$cwd" ]; and [ "$cwd" != "$PWD" ]
        builtin cd -- "$cwd"
    end
    rm -f -- "$tmp"
end
