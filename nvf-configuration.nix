{ pkgs, lib, ...}:

{
	vim = {
		theme = {
			enable = true;
			name = "gruvbox";
			style = "dark";
		};

		statusline.lualine.enable = true;
		telescope.enable = true;
		autocomplete.nvim-cmp.enable = true;

		languages = {
		#	enableLSP = true;
			enableTreesitter = true;

			nix = {
				enable = true;
				lsp.enable = true;
			};
			go = {
				enable = true;
				lsp.enable = true;
			};
			rust = {
				enable = true;
				lsp.enable = true;
			};
		};
	};
}
