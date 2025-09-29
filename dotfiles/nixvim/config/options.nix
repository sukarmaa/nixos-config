{
  opts = {
    number = true;
    relativenumber = true;
    termguicolors = true;
    completeopt = [
      "menuone"
      "noselect"
      "noinsert"
    ];
    # signcolumn = "yes:3";
    signcolumn = "yes";
    mouse = "a";
    ignorecase = true;
    smartcase = true;
    splitright = true;
    splitbelow = true;
    expandtab = true;
    tabstop = 2;
    shiftwidth = 2;
    softtabstop = 2;
    smarttab = true;
    encoding = "utf-8";
    fileencoding = "utf-8";
    undofile = true;
    swapfile = false;
    backup = false;
    autoread = true;
    cursorline = true;
    ruler = true;
    wrap = false;
    linebreak = true; # Wrap lines at convenient points
  };
  globals = {
    mapleader = " ";
    maplocalleader = "\\";
  };
}
