{ pkgs, ... }:
{
  home.packages =
    with pkgs;
    [
      zsh
      fish
      bash

      wl-clipboard
      xclip
      clock-rs
      lazygit
      yazi
      bat
      bat-extras.core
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
      gnumake
    ]
    ++ [
      zsh-history-substring-search
      zsh-fzf-tab
      zsh-autosuggestions
      zsh-completions
      zsh-syntax-highlighting
    ];
  imports = [
    # ./zsh.nix
    # ./fish.nix
    # ./bash.nix
  ];
}
