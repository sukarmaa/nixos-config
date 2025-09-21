{pkgs, ...}: {
  home.packages = with pkgs; [
    # nix language
    nil
    alejandra

    # config language
    bash-language-server
    fish-lsp
    yaml-language-server
    tombi
    shfmt

    # lua langauge
    lua-language-server
    stylua

    # markdown langauge
    marksman
  ];
  imports = [
    # ./helix
  ];
}
