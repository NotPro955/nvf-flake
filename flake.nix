{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
    nvf.url = "github:notashelf/nvf";
  };

  outputs =
    {
      self,
      nixpkgs,
      nvf,
      ...
    }:
    {
      # ↓ this is your host output in the flake schema
      nixosModules.default = { lib, config, ... }: {
        imports = [ nvf.nixosModules.default ];
        programs.nvf = {
          enable = true;
          settings = import ./nvf-configuration.nix;
        };
        # Ryoku also installs plain neovim, so make nvf's `nvim` win
        environment.systemPackages = [ (lib.hiPrio config.programs.nvf.finalPackage) ];
      };

      packages.x86_64-linux.default =
        (nvf.lib.neovimConfiguration {
          pkgs = nixpkgs.legacyPackages.x86_64-linux;
          modules = [ ./nvf-configuration.nix ];
        }).neovim;
    };

}
