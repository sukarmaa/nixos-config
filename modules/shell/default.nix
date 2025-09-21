{pkgs, ...}: {
  home.packages = with pkgs; [
    zsh
    fish
    bash

    lazygit
    yazi
    bat
    btop
    htop-vim
    eza
    fzf
    zoxide
    starship
    xplr
    lf
    zellij
    tmux
    microfetch
    cava
    cmatrix
    fd
    ripgrep
    tldr
    tty-clock
    aria2
    yt-dlp
    most
    micro
    wget2
    khal
  ];
  imports = [
    # ./zsh.nix
    # ./fish.nix
    # ./bash.nix
  ];
}
