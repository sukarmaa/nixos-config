{
  plugins.yazi = {
    enable = true;
  };
  plugins.yazi.lazyLoad = {
    enable = true;
    settings = {
      cmd = "Yazi";
      keys = [
        "<leader>e"
      ];
    };
  };

  keymaps = [
    {
      mode = "n";
      key = "<leader>e";
      action = "<cmd>Yazi<CR>";
      options = {
        silent = true;
      };
    }
  ];
}
