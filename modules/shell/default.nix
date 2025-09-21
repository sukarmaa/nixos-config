{pkgs, ...}: {
  home.packages = with pkgs; [
    zsh
    fish
    bash
  ];
  imports = [
    # ./zsh.nix
    # ./fish.nix
    # ./bash.nix
  ];
}
