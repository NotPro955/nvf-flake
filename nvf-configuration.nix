{ pkgs, ... }:

{
  vim = {
    startPlugins = [ pkgs.vimPlugins.tokyonight-nvim ];
    luaConfigRC.ryoku-theme = builtins.readFile ./ryoku-theme.lua;

    statusline.lualine.enable = true;
    telescope.enable = true;
    autocomplete.nvim-cmp.enable = true;

    lsp = {
      enable = true;
      formatOnSave = true;
    };

    languages = {
      enableTreesitter = true;

      nix = {
        enable = true;
        lsp.enable = true;
      };
      go = {
        enable = true;
        lsp = {
          enable = true;
          servers = [ "gopls" ];
        };
        dap = {
          enable = true;
          debugger = "delve";
        };
        extensions.gopher-nvim.enable = true;
      };
      rust = {
        enable = true;
        lsp.enable = true;
      };
    };
  };
}
