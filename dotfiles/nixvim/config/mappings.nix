{
  keymaps = [
    {
      mode = [ "n" ];
      key = "<leader>w";
      action = "<cmd>w<CR>";
      options = {
        silent = true;
        desc = "Write buffer";
      };
    }
    {
      mode = [ "n" ];
      key = "<leader>qq";
      action = "<cmd>q<CR>";
      options = {
        silent = true;
        desc = "Quite neovim";
      };
    }
  ];
}
