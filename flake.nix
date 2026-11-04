{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
    nvf.url = "github:notashelf/nvf";
  };

  outputs = {self, nixpkgs, nvf,...}:{
    # ↓ this is your host output in the flake schema
	nixosConfigurations."nixos-btw" = nixpkgs.lib.nixosSystem {
      		modules = [
        		nvf.nixosModules.default # <- this imports the NixOS module that provides the options
        		/etc/nixos/configuration.nix # <- your host entrypoint, `programs.nvf.*` may be defined here
		];
		programs.nvf = {
			enable = true;
		};
    	};

	packages.x86_64-linux.default =
		(nvf.lib.neovimConfiguration {
			pkgs = nixpkgs.legacyPackages.x86_64-linux;
			modules = [ ./nvf-configuration.nix ];
		}).neovim;
   };

}
